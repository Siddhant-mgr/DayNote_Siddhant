namespace DayNote.Services
{
    public class ThemeService
    {
        const string Key = "daynote_theme";
        public string Current { get; private set; } = "light";

        // Event raised when theme changes so UI can re-render
        public event Action? ThemeChanged;

        public void Load() => Current = Preferences.Get(Key, "light");

        public void Set(string theme)
        {
            Current = theme; // "light" or "dark"
            Preferences.Set(Key, theme);
            ThemeChanged?.Invoke();
        }
    }
}
