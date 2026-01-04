using System;
using System.Collections.Generic;
using System.IO;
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

        public Task<Note?> GetNoteAsync(int id) =>
            db.Table<Note>().Where(n => n.Id == id).FirstOrDefaultAsync();

        public Task<int> SaveNoteAsync(Note note)
        {
            if (note.Id == 0)
                return db.InsertAsync(note);

            note.ModifiedAt = DateTime.UtcNow;
            return db.UpdateAsync(note);
        }

        public Task<int> DeleteNoteAsync(Note note) =>
            db.DeleteAsync(note);
    }
}