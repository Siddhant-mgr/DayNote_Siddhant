using System;
using SQLite;

namespace DayNote.Models
{
    public class Note
    {
        [PrimaryKey, AutoIncrement]
        public int Id { get; set; }

        public string Title { get; set; } = string.Empty;

        // Markdown content
        public string Content { get; set; } = string.Empty;

        // Mood fields
        public string PrimaryMood { get; set; } = string.Empty;
        public string SecondaryMoods { get; set; } = string.Empty;

        // Tags stored as comma-separated values (e.g. "Work,Idea")
        public string Tags { get; set; } = string.Empty;

        // CreatedAt used to determine the day (stored in UTC)
        public DateTime CreatedAt { get; set; } = DateTime.UtcNow;
        public DateTime? ModifiedAt { get; set; }
    }
}