using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;
using DayNote.Models;

namespace DayNote.Services
{
    public class StreakInfo
    {
        public int CurrentStreak { get; set; }
        public int LongestStreak { get; set; }
        public List<DateTime> MissedDays { get; set; } = new();

        // New: last N days status for UI (date + whether a note exists that day)
        public List<DayStatus> Last30Days { get; set; } = new();
    }

    public class DayStatus
    {
        public DateTime Date { get; set; }
        public bool HasEntry { get; set; }
    }

    public class StreakService
    {
        readonly DatabaseService db;

        public StreakService(DatabaseService db)
        {
            this.db = db;
        }

        // Compute current streak, longest streak and recent-day flags using note CreatedAt dates (UTC dates)
        public async Task<StreakInfo> GetStreakInfoAsync()
        {
            var notes = await db.GetNotesAsync().ConfigureAwait(false);

            // Normalize to UTC date-only set for fast lookup
            var dateSet = new HashSet<DateTime>(notes
                .Select(n => n.CreatedAt.Date)
                .Distinct());

            var info = new StreakInfo();

            if (!dateSet.Any())
            {
                // still provide last 30 days structure
                var emptyStart = DateTime.UtcNow.Date.AddDays(-29);
                for (var d = emptyStart; d <= DateTime.UtcNow.Date; d = d.AddDays(1))
                    info.Last30Days.Add(new DayStatus { Date = d, HasEntry = false });
                info.CurrentStreak = 0;
                info.LongestStreak = 0;
                info.MissedDays = info.Last30Days.Where(x => !x.HasEntry).Select(x => x.Date).ToList();
                return info;
            }

            // Longest streak calculation
            var ordered = dateSet.OrderBy(d => d).ToList();
            int longest = 0;
            int running = 0;
            DateTime? prev = null;
            foreach (var d in ordered)
            {
                if (prev.HasValue && (d - prev.Value).Days == 1)
                    running++;
                else
                    running = 1;
                prev = d;
                if (running > longest) longest = running;
            }

            // Current streak: count continuous days backward from today (UTC)
            DateTime cursor = DateTime.UtcNow.Date;
            int curStreak = 0;
            while (dateSet.Contains(cursor))
            {
                curStreak++;
                cursor = cursor.AddDays(-1);
            }

            // Missed days in last 30 days + Last30Days flags for UI
            var start = DateTime.UtcNow.Date.AddDays(-29);
            var missed = new List<DateTime>();
            for (var d = start; d <= DateTime.UtcNow.Date; d = d.AddDays(1))
            {
                var has = dateSet.Contains(d);
                info.Last30Days.Add(new DayStatus { Date = d, HasEntry = has });
                if (!has) missed.Add(d);
            }

            info.CurrentStreak = curStreak;
            info.LongestStreak = longest;
            info.MissedDays = missed;
            return info;
        }
    }
}