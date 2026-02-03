using Microsoft.Maui.Storage;

namespace DayNote.Services
{
    public class ThemeService
    {
        const string Key = "daynote_theme";
        public string Current { get; private set; } = "light";

        // Event raised when theme changes so UI can re-render
        public event Action? ThemeChanged;

        public void Load()
        {
            try
            {
                Current = Preferences.Get(Key, "light");
            }
            catch
            {
                Current = "light"; // Default if Preferences fails
            }
        }

        public void Set(string theme)
        {
            try
            {
                Current = theme; // "light" or "dark"
                Preferences.Set(Key, theme);
                ThemeChanged?.Invoke();
            }
            catch
            {
                Current = theme;
            }
        }
    }
}
