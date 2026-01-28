using System;
using System.IO;
using System.Net.Http;
using System.Net.Http.Json;
using System.Threading.Tasks;
using System.Collections.Generic;
using Microsoft.Maui.Storage;
using DayNote.Models;

namespace DayNote.Services
{
    public class PdfService
    {
        readonly DatabaseService db;
        readonly HttpClient http;

        // microserviceUrl e.g. "http://localhost:3000/export"
        readonly string microserviceUrl;

        public PdfService(DatabaseService db, IHttpClientFactory httpFactory)
        {
            this.db = db ?? throw new ArgumentNullException(nameof(db));
            this.http = httpFactory.CreateClient();
            microserviceUrl = Environment.GetEnvironmentVariable("DAYNOTE_PDF_SERVICE_URL") ?? "http://localhost:3000/export";
        }

        public async Task<string> ExportNotesRangeToPdfAsync(DateTime fromUtc, DateTime toUtc)
        {
            var notes = await db.GetNotesAsync();
            var filtered = notes.FindAll(n => n.CreatedAt.Date >= fromUtc.Date && n.CreatedAt.Date <= toUtc.Date);
            var payload = new
            {
                title = $"DayNote {fromUtc:yyyy-MM-dd} — {toUtc:yyyy-MM-dd}",
                from = fromUtc.ToString("o"),
                to = toUtc.ToString("o"),
                notes = filtered
            };

            using var req = new HttpRequestMessage(HttpMethod.Post, microserviceUrl)
            {
                Content = JsonContent.Create(payload)
            };

            using var resp = await http.SendAsync(req, HttpCompletionOption.ResponseHeadersRead).ConfigureAwait(false);
            resp.EnsureSuccessStatusCode();

            var bytes = await resp.Content.ReadAsByteArrayAsync().ConfigureAwait(false);
            var fileName = $"daynote_{fromUtc:yyyyMMdd}_{toUtc:yyyyMMdd}.pdf";
            var path = Path.Combine(FileSystem.AppDataDirectory, fileName);
            await File.WriteAllBytesAsync(path, bytes).ConfigureAwait(false);
            return path;
        }
    }
}