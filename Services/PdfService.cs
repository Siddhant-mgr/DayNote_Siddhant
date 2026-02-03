using QuestPDF.Infrastructure;
using System;
using System.IO;
using System.Text.RegularExpressions;
using System.Threading.Tasks;
using System.Collections.Generic;
using System.Linq;
using Microsoft.Maui.Storage;
using DayNote.Models;
using QuestPDF.Fluent;
using QuestPDF.Helpers;

// Alias to avoid conflicts with Microsoft.Maui
using QColors = QuestPDF.Helpers.Colors;
using QContainer = QuestPDF.Infrastructure.IContainer;

namespace DayNote.Services
{
    public class PdfService
    {
        private readonly DatabaseService _db;

        public PdfService(DatabaseService db)
        {
            _db = db ?? throw new ArgumentNullException(nameof(db));
            QuestPDF.Settings.License = LicenseType.Community;
        }

        public async Task<string> ExportNotesRangeToPdfAsync(DateTime fromDate, DateTime toDate)
        {
            var notes = await _db.GetNotesAsync();
            var filtered = notes
                .Where(n => n.CreatedAt.Date >= fromDate.Date && n.CreatedAt.Date <= toDate.Date)
                .OrderByDescending(n => n.CreatedAt)
                .ToList();

            if (filtered.Count == 0)
            {
                throw new InvalidOperationException("No journal entries found in the selected date range.");
            }

            var fileName = $"DayNote_Export_{fromDate:yyyyMMdd}_to_{toDate:yyyyMMdd}.pdf";
            var downloadsPath = GetDownloadsPath();
            var filePath = Path.Combine(downloadsPath, fileName);

            Directory.CreateDirectory(downloadsPath);
            await Task.Run(() => GeneratePdf(filtered, fromDate, toDate, filePath));

            return filePath;
        }

        private static string GetDownloadsPath()
        {
#if ANDROID
            var downloadsPath = Android.OS.Environment.GetExternalStoragePublicDirectory(
                Android.OS.Environment.DirectoryDownloads)?.AbsolutePath;
            
            if (!string.IsNullOrEmpty(downloadsPath))
                return downloadsPath;
            
            var context = Android.App.Application.Context;
            var externalDir = context.GetExternalFilesDir(Android.OS.Environment.DirectoryDownloads);
            if (externalDir != null)
                return externalDir.AbsolutePath;
#elif IOS || MACCATALYST
            var documentsPath = Environment.GetFolderPath(Environment.SpecialFolder.MyDocuments);
            if (!string.IsNullOrEmpty(documentsPath))
                return documentsPath;
#elif WINDOWS
            var winDownloadsPath = Path.Combine(
                Environment.GetFolderPath(Environment.SpecialFolder.UserProfile), 
                "Downloads");
            if (Directory.Exists(winDownloadsPath))
                return winDownloadsPath;
#endif
            return FileSystem.AppDataDirectory;
        }

        private static void GeneratePdf(List<Note> notes, DateTime fromDate, DateTime toDate, string filePath)
        {
            var totalEntries = notes.Count;
            var totalWords = notes.Sum(n => CountWords(n.Content));
            var topMood = notes
                .Where(n => !string.IsNullOrEmpty(n.PrimaryMood))
                .GroupBy(n => n.PrimaryMood)
                .OrderByDescending(g => g.Count())
                .FirstOrDefault()?.Key ?? "N/A";

            Document.Create(container =>
            {
                container.Page(page =>
                {
                    page.Size(PageSizes.A4);
                    page.Margin(40);
                    page.DefaultTextStyle(x => x.FontSize(11).FontColor(QColors.Grey.Darken3));

                    page.Header().Element(c => ComposeHeader(c, fromDate, toDate));
                    page.Content().Element(c => ComposeContent(c, notes, totalEntries, totalWords, topMood));
                    page.Footer().Element(ComposeFooter);
                });
            }).GeneratePdf(filePath);
        }

        private static void ComposeHeader(QContainer container, DateTime fromDate, DateTime toDate)
        {
            container.Column(column =>
            {
                column.Item().Background(QColors.Orange.Medium).Padding(20).Column(headerCol =>
                {
                    headerCol.Item().Text("DayNote Journal")
                        .FontSize(24)
                        .Bold()
                        .FontColor(QColors.White);

                    headerCol.Item().Text($"{fromDate:MMMM d, yyyy} - {toDate:MMMM d, yyyy}")
                        .FontSize(12)
                        .FontColor(QColors.White);
                });

                column.Item().Height(20);
            });
        }

        private static void ComposeContent(QContainer container, List<Note> notes, int totalEntries, int totalWords, string topMood)
        {
            container.Column(column =>
            {
                column.Item().Element(c => ComposeSummary(c, totalEntries, totalWords, topMood));
                column.Item().Height(20);

                column.Item().Text("Journal Entries")
                    .FontSize(16)
                    .Bold()
                    .FontColor(QColors.Grey.Darken3);

                column.Item().Height(10);

                foreach (var note in notes)
                {
                    column.Item().Element(c => ComposeEntry(c, note));
                    column.Item().Height(15);
                }
            });
        }

        private static void ComposeSummary(QContainer container, int totalEntries, int totalWords, string topMood)
        {
            container.Background(QColors.Grey.Lighten4).Padding(15).Column(column =>
            {
                column.Item().Text("Summary")
                    .FontSize(14)
                    .Bold()
                    .FontColor(QColors.Grey.Darken3);

                column.Item().Height(10);

                column.Item().Row(row =>
                {
                    row.RelativeItem().Column(c =>
                    {
                        c.Item().Text("Total Entries").FontSize(10).FontColor(QColors.Grey.Darken1);
                        c.Item().Text(totalEntries.ToString()).FontSize(18).Bold().FontColor(QColors.Orange.Medium);
                    });

                    row.RelativeItem().Column(c =>
                    {
                        c.Item().Text("Total Words").FontSize(10).FontColor(QColors.Grey.Darken1);
                        c.Item().Text(totalWords.ToString("N0")).FontSize(18).Bold().FontColor(QColors.Orange.Medium);
                    });

                    row.RelativeItem().Column(c =>
                    {
                        c.Item().Text("Top Mood").FontSize(10).FontColor(QColors.Grey.Darken1);
                        c.Item().Text(topMood).FontSize(14).Bold().FontColor(QColors.Orange.Medium);
                    });
                });
            });
        }

        private static void ComposeEntry(QContainer container, Note note)
        {
            container.Border(1).BorderColor(QColors.Grey.Lighten2).Column(column =>
            {
                column.Item().Row(row =>
                {
                    row.ConstantItem(4).Background(QColors.Orange.Medium).ExtendVertical();

                    row.RelativeItem().Padding(12).Column(entryCol =>
                    {
                        // Title
                        entryCol.Item().Text(note.Title ?? "Untitled")
                            .FontSize(14)
                            .Bold()
                            .FontColor(QColors.Grey.Darken4);

                        // Date
                        entryCol.Item().Text(note.CreatedAt.ToLocalTime().ToString("dddd, MMMM d, yyyy 'at' h:mm tt"))
                            .FontSize(9)
                            .FontColor(QColors.Grey.Darken1);

                        // Mood
                        if (!string.IsNullOrEmpty(note.PrimaryMood))
                        {
                            entryCol.Item().Height(8);
                            entryCol.Item().Row(moodRow =>
                            {
                                moodRow.AutoItem()
                                    .Background(QColors.Orange.Medium)
                                    .PaddingVertical(4)
                                    .PaddingHorizontal(8)
                                    .Text(note.PrimaryMood)
                                    .FontSize(9)
                                    .FontColor(QColors.White);
                            });
                        }

                        // Content - Parse and render formatted text
                        entryCol.Item().Height(10);
                        ComposeFormattedContent(entryCol, note.Content);

                        // Tags
                        if (!string.IsNullOrWhiteSpace(note.Tags))
                        {
                            entryCol.Item().Height(10);
                            entryCol.Item().Row(tagRow =>
                            {
                                var tags = note.Tags.Split(',', StringSplitOptions.RemoveEmptyEntries | StringSplitOptions.TrimEntries);
                                foreach (var tag in tags.Take(5))
                                {
                                    tagRow.AutoItem()
                                        .Background(QColors.Orange.Lighten4)
                                        .PaddingVertical(3)
                                        .PaddingHorizontal(6)
                                        .Text($"#{tag}")
                                        .FontSize(8)
                                        .FontColor(QColors.Orange.Darken3);
                                    tagRow.ConstantItem(5);
                                }
                            });
                        }
                    });
                });
            });
        }

        private static void ComposeFormattedContent(ColumnDescriptor entryCol, string? content)
        {
            if (string.IsNullOrWhiteSpace(content))
            {
                entryCol.Item().Text("No content")
                    .FontSize(11)
                    .FontColor(QColors.Grey.Darken2)
                    .Italic();
                return;
            }

            // Parse markdown into segments
            var segments = ParseMarkdownToSegments(content);

            foreach (var segment in segments)
            {
                switch (segment.Type)
                {
                    case SegmentType.Header1:
                        entryCol.Item().PaddingTop(8).Text(segment.Text)
                            .FontSize(16)
                            .Bold()
                            .FontColor(QColors.Grey.Darken4);
                        break;

                    case SegmentType.Header2:
                        entryCol.Item().PaddingTop(6).Text(segment.Text)
                            .FontSize(14)
                            .Bold()
                            .FontColor(QColors.Grey.Darken3);
                        break;

                    case SegmentType.Header3:
                        entryCol.Item().PaddingTop(4).Text(segment.Text)
                            .FontSize(12)
                            .Bold()
                            .FontColor(QColors.Grey.Darken3);
                        break;

                    case SegmentType.ListItem:
                        entryCol.Item().Row(row =>
                        {
                            row.ConstantItem(15).Text("•").FontSize(11).FontColor(QColors.Orange.Medium);
                            row.RelativeItem().Text(segment.Text)
                                .FontSize(11)
                                .FontColor(QColors.Grey.Darken2)
                                .LineHeight(1.4f);
                        });
                        break;

                    case SegmentType.NumberedItem:
                        entryCol.Item().Row(row =>
                        {
                            row.ConstantItem(20).Text($"{segment.Number}.").FontSize(11).FontColor(QColors.Orange.Medium);
                            row.RelativeItem().Text(segment.Text)
                                .FontSize(11)
                                .FontColor(QColors.Grey.Darken2)
                                .LineHeight(1.4f);
                        });
                        break;

                    case SegmentType.Quote:
                        entryCol.Item().PaddingVertical(4).Row(row =>
                        {
                            row.ConstantItem(3).Background(QColors.Orange.Medium).ExtendVertical();
                            row.ConstantItem(8);
                            row.RelativeItem().Text(segment.Text)
                                .FontSize(11)
                                .FontColor(QColors.Grey.Darken1)
                                .Italic()
                                .LineHeight(1.4f);
                        });
                        break;

                    case SegmentType.Paragraph:
                    default:
                        // Render inline formatting (bold, italic)
                        entryCol.Item().Text(text =>
                        {
                            RenderInlineFormatting(text, segment.Text);
                        });
                        break;
                }
            }
        }

        private static void RenderInlineFormatting(TextDescriptor text, string content)
        {
            // Pattern to match **bold**, *italic*, _italic_, __bold__
            var pattern = @"(\*\*|__)(.+?)\1|(\*|_)(.+?)\3";
            var lastIndex = 0;

            foreach (Match match in Regex.Matches(content, pattern))
            {
                // Add text before the match
                if (match.Index > lastIndex)
                {
                    var beforeText = content.Substring(lastIndex, match.Index - lastIndex);
                    text.Span(beforeText).FontSize(11).FontColor(QColors.Grey.Darken2);
                }

                // Check which pattern matched
                if (!string.IsNullOrEmpty(match.Groups[2].Value))
                {
                    // Bold (**text** or __text__)
                    text.Span(match.Groups[2].Value).FontSize(11).Bold().FontColor(QColors.Grey.Darken3);
                }
                else if (!string.IsNullOrEmpty(match.Groups[4].Value))
                {
                    // Italic (*text* or _text_)
                    text.Span(match.Groups[4].Value).FontSize(11).Italic().FontColor(QColors.Grey.Darken2);
                }

                lastIndex = match.Index + match.Length;
            }

            // Add remaining text
            if (lastIndex < content.Length)
            {
                var remainingText = content.Substring(lastIndex);
                text.Span(remainingText).FontSize(11).FontColor(QColors.Grey.Darken2);
            }

            // If no matches, just add the content as-is
            if (lastIndex == 0)
            {
                text.Span(content).FontSize(11).FontColor(QColors.Grey.Darken2).LineHeight(1.5f);
            }
        }

        private static List<ContentSegment> ParseMarkdownToSegments(string content)
        {
            var segments = new List<ContentSegment>();
            var lines = content.Split('\n');
            var numberCounter = 0;

            foreach (var line in lines)
            {
                var trimmed = line.Trim();

                if (string.IsNullOrWhiteSpace(trimmed))
                {
                    continue; // Skip empty lines
                }

                // Headers
                if (trimmed.StartsWith("### "))
                {
                    segments.Add(new ContentSegment(SegmentType.Header3, trimmed[4..]));
                }
                else if (trimmed.StartsWith("## "))
                {
                    segments.Add(new ContentSegment(SegmentType.Header2, trimmed[3..]));
                }
                else if (trimmed.StartsWith("# "))
                {
                    segments.Add(new ContentSegment(SegmentType.Header1, trimmed[2..]));
                }
                // Unordered list
                else if (trimmed.StartsWith("- ") || trimmed.StartsWith("* "))
                {
                    segments.Add(new ContentSegment(SegmentType.ListItem, trimmed[2..]));
                    numberCounter = 0;
                }
                // Ordered list
                else if (Regex.IsMatch(trimmed, @"^\d+\.\s"))
                {
                    var match = Regex.Match(trimmed, @"^\d+\.\s(.*)");
                    if (match.Success)
                    {
                        numberCounter++;
                        segments.Add(new ContentSegment(SegmentType.NumberedItem, match.Groups[1].Value, numberCounter));
                    }
                }
                // Blockquote
                else if (trimmed.StartsWith("> "))
                {
                    segments.Add(new ContentSegment(SegmentType.Quote, trimmed[2..]));
                }
                // Regular paragraph
                else
                {
                    segments.Add(new ContentSegment(SegmentType.Paragraph, trimmed));
                    numberCounter = 0;
                }
            }

            return segments;
        }

        private static void ComposeFooter(QContainer container)
        {
            container.AlignCenter().Text(text =>
            {
                text.Span("Exported from DayNote on ").FontSize(9).FontColor(QColors.Grey.Medium);
                text.Span(DateTime.Now.ToString("MMMM d, yyyy")).FontSize(9).FontColor(QColors.Grey.Medium);
                text.Span(" | Page ").FontSize(9).FontColor(QColors.Grey.Medium);
                text.CurrentPageNumber().FontSize(9).FontColor(QColors.Grey.Medium);
                text.Span(" of ").FontSize(9).FontColor(QColors.Grey.Medium);
                text.TotalPages().FontSize(9).FontColor(QColors.Grey.Medium);
            });
        }

        private static int CountWords(string? content)
        {
            if (string.IsNullOrWhiteSpace(content))
                return 0;

            // Strip markdown syntax before counting
            var cleaned = StripMarkdown(content);
            var separators = new[] { ' ', '\n', '\r', '\t' };
            return cleaned.Split(separators, StringSplitOptions.RemoveEmptyEntries).Length;
        }

        private static string StripMarkdown(string markdown)
        {
            var result = markdown;
            
            // Remove headers
            result = Regex.Replace(result, @"^#{1,6}\s+", "", RegexOptions.Multiline);
            
            // Remove bold/italic
            result = Regex.Replace(result, @"\*\*(.+?)\*\*", "$1");
            result = Regex.Replace(result, @"__(.+?)__", "$1");
            result = Regex.Replace(result, @"\*(.+?)\*", "$1");
            result = Regex.Replace(result, @"_(.+?)_", "$1");
            
            // Remove list markers
            result = Regex.Replace(result, @"^[-*]\s+", "", RegexOptions.Multiline);
            result = Regex.Replace(result, @"^\d+\.\s+", "", RegexOptions.Multiline);
            
            // Remove blockquotes
            result = Regex.Replace(result, @"^>\s+", "", RegexOptions.Multiline);
            
            // Remove links [text](url)
            result = Regex.Replace(result, @"\[(.+?)\]\(.+?\)", "$1");
            
            return result;
        }

        private enum SegmentType
        {
            Paragraph,
            Header1,
            Header2,
            Header3,
            ListItem,
            NumberedItem,
            Quote
        }

        private class ContentSegment
        {
            public SegmentType Type { get; }
            public string Text { get; }
            public int Number { get; }

            public ContentSegment(SegmentType type, string text, int number = 0)
            {
                Type = type;
                Text = text;
                Number = number;
            }
        }
    }
}