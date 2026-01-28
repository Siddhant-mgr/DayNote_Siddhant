using System;
using Microsoft.Maui.Storage;

namespace DayNote.Services
{
    // Simple PIN storage for milestone: Preferences only (plain text). Not production secure.
    public class PinService
    {
        const string Key = "daynote_pin_v1";
        public bool IsLocked { get; private set; } = true;
        public event Action? PinStateChanged;

        public void Initialize()
        {
            IsLocked = HasPin();
            PinStateChanged?.Invoke();
        }

        public bool HasPin()
        {
            return Preferences.ContainsKey(Key) && !string.IsNullOrEmpty(Preferences.Get(Key, string.Empty));
        }

        public void SetPin(string pin)
        {
            if (string.IsNullOrEmpty(pin)) throw new ArgumentException(nameof(pin));
            Preferences.Set(Key, pin);
            IsLocked = false;
            PinStateChanged?.Invoke();
        }

        public bool ValidatePin(string pin)
        {
            var stored = Preferences.ContainsKey(Key) ? Preferences.Get(Key, string.Empty) : null;
            if (string.IsNullOrEmpty(stored))
            {
                IsLocked = false;
                PinStateChanged?.Invoke();
                return true;
            }

            var ok = stored == pin;
            if (ok)
            {
                IsLocked = false;
                PinStateChanged?.Invoke();
            }
            return ok;
        }

        public void ClearPin()
        {
            if (Preferences.ContainsKey(Key)) Preferences.Remove(Key);
            IsLocked = true;
            PinStateChanged?.Invoke();
        }

        public void Lock()
        {
            IsLocked = true;
            PinStateChanged?.Invoke();
        }

        public void Unlock()
        {
            IsLocked = false;
            PinStateChanged?.Invoke();
        }
    }
}