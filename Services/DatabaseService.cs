using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Text.Json;
using System.Threading.Tasks;
using SQLite;
using Microsoft.Maui.Storage;
using DayNote.Models;

namespace DayNote.Services
{
    public class DatabaseService
    {
        readonly SQLiteAsyncConnection db;

        public DatabaseService()
        {
            var dbPath = Path.Combine(FileSystem.AppDataDirectory, "daynote.db3");
            db = new SQLiteAsyncConnection(dbPath);

            // Ensure table exists (wait here is acceptable at startup)
            db.CreateTableAsync<Note>().Wait();
        }

        public Task<List<Note>> GetNotesAsync() =>
            db.Table<Note>().OrderByDescending(n => n.CreatedAt).ToListAsync();

        public async Task<Note?> GetNoteAsync(int id)
        {
            var result = await db.Table<Note>().Where(n => n.Id == id).FirstOrDefaultAsync().ConfigureAwait(false);
            return result;
        }

        public Task<int> SaveNoteAsync(Note note)
        {
            if (note.Id == 0)
            {
                note.CreatedAt = DateTime.UtcNow;
                return db.InsertAsync(note);
            }

            note.ModifiedAt = DateTime.UtcNow;
            return db.UpdateAsync(note);
        }

        public Task<int> DeleteNoteAsync(Note note) =>
            db.DeleteAsync(note);

        // --- Fixed: Daily entry helpers (one entry per calendar day) ---
        // Use dateUtc (date part) consistently and store as UTC midnight for the day.
        public async Task<Note?> GetDailyEntryAsync(DateTime dateUtc)
        {
            var startUtc = DateTime.SpecifyKind(dateUtc.Date, DateTimeKind.Utc);
            var endUtc = startUtc.AddDays(1);
            var result = await db.Table<Note>()
                .Where(n => n.CreatedAt >= startUtc && n.CreatedAt < endUtc)
                .FirstOrDefaultAsync().ConfigureAwait(false);
            return result;
        }

        public async Task<int> SaveDailyEntryAsync(Note entry, DateTime dateUtc)
        {
            // Normalize date to UTC midnight for storage/lookup
            var dayUtc = DateTime.SpecifyKind(dateUtc.Date, DateTimeKind.Utc);

            var existing = await GetDailyEntryAsync(dayUtc).ConfigureAwait(false);
            if (existing is null)
            {
                // ensure the inserted record has the requested day as CreatedAt
                entry.CreatedAt = dayUtc;
                entry.ModifiedAt = null;
                return await db.InsertAsync(entry).ConfigureAwait(false);
            }

            existing.Title = entry.Title;
            existing.Content = entry.Content;
            existing.SecondaryMoods = entry.SecondaryMoods;
            existing.Tags = entry.Tags;
            existing.PrimaryMood = entry.PrimaryMood;
            existing.ModifiedAt = DateTime.UtcNow;
            return await db.UpdateAsync(existing).ConfigureAwait(false);
        }

        public async Task<int> DeleteDailyEntryAsync(DateTime dateUtc)
        {
            var existing = await GetDailyEntryAsync(dateUtc).ConfigureAwait(false);
            if (existing is null) return 0;
            return await db.DeleteAsync(existing).ConfigureAwait(false);
        }

        // Aggregates distinct tags used across all notes (returns ordered list)
        public async Task<List<string>> GetAllTagsAsync()
        {
            var notes = await GetNotesAsync().ConfigureAwait(false);
            var set = new HashSet<string>(StringComparer.OrdinalIgnoreCase);
            foreach (var n in notes)
            {
                if (string.IsNullOrWhiteSpace(n.Tags)) continue;
                foreach (var t in n.Tags.Split(',', StringSplitOptions.RemoveEmptyEntries | StringSplitOptions.TrimEntries))
                    set.Add(t);
            }
            return set.OrderBy(t => t).ToList();
        }

        // Paginated + filtered retrieval (filters applied in-memory; move to SQL if dataset grows)
        public async Task<(List<Note> Items, int TotalCount)> GetNotesPageAsync(int page, int pageSize,
            string? query = null, string? primaryMood = null, string? tag = null, DateTime? from = null, DateTime? to = null)
        {
            if (page < 1) page = 1;
            var all = await GetNotesAsync().ConfigureAwait(false);

            IEnumerable<Note> filtered = all;

            if (!string.IsNullOrWhiteSpace(query))
            {
                var q = query.Trim();
                filtered = filtered.Where(n =>
                    (!string.IsNullOrEmpty(n.Title) && n.Title.Contains(q, StringComparison.OrdinalIgnoreCase)) ||
                    (!string.IsNullOrEmpty(n.Content) && n.Content.Contains(q, StringComparison.OrdinalIgnoreCase)));
            }

            if (!string.IsNullOrWhiteSpace(primaryMood))
            {
                filtered = filtered.Where(n => string.Equals(n.PrimaryMood, primaryMood, StringComparison.OrdinalIgnoreCase));
            }

            if (!string.IsNullOrWhiteSpace(tag))
            {
                filtered = filtered.Where(n => !string.IsNullOrWhiteSpace(n.Tags) &&
                    n.Tags.Split(',', StringSplitOptions.RemoveEmptyEntries | StringSplitOptions.TrimEntries)
                        .Any(t => string.Equals(t, tag, StringComparison.OrdinalIgnoreCase)));
            }

            if (from.HasValue)
            {
                filtered = filtered.Where(n => n.CreatedAt.Date >= from.Value.Date);
            }

            if (to.HasValue)
            {
                filtered = filtered.Where(n => n.CreatedAt.Date <= to.Value.Date);
            }

            var list = filtered.OrderByDescending(n => n.CreatedAt).ToList();
            var total = list.Count;
            var items = list.Skip((page - 1) * pageSize).Take(pageSize).ToList();

            return (items, total);
        }

        // Feature 1: search/filter notes (case-insensitive)
        public async Task<List<Note>> SearchNotesAsync(string? query)
        {
            if (string.IsNullOrWhiteSpace(query))
                return await GetNotesAsync();

            var q = query.Trim();
            var all = await GetNotesAsync();
            return all.Where(n =>
                (!string.IsNullOrEmpty(n.Title) && n.Title.Contains(q, StringComparison.OrdinalIgnoreCase)) ||
                (!string.IsNullOrEmpty(n.Content) && n.Content.Contains(q, StringComparison.OrdinalIgnoreCase))
            ).ToList();
        }

        // Feature 4: export notes to JSON file and return saved path
        public async Task<string> ExportNotesToJsonAsync()
        {
            var notes = await GetNotesAsync();
            var options = new JsonSerializerOptions { WriteIndented = true };
            var json = JsonSerializer.Serialize(notes, options);

            var fileName = $"daynote_export_{DateTime.UtcNow:yyyyMMdd_HHmmss}.json";
            var path = Path.Combine(FileSystem.AppDataDirectory, fileName);

            await File.WriteAllTextAsync(path, json).ConfigureAwait(false);
            return path;
        }
    }
}