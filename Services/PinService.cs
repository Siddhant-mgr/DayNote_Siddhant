using System;
using Microsoft.Maui.Storage;

namespace DayNote.Services
{
    public class PinService
    {
        const string Key = "daynote_pin_v1";
        public bool IsLocked { get; private set; } = false;
        public event Action? PinStateChanged;

        public void Initialize()
        {
            // Lock only if a PIN has been set
            IsLocked = HasPin();
        }

        public bool HasPin()
        {
            try
            {
                return Preferences.ContainsKey(Key) && !string.IsNullOrEmpty(Preferences.Get(Key, string.Empty));
            }
            catch
            {
                return false;
            }
        }

        public void SetPin(string pin)
        {
            if (string.IsNullOrEmpty(pin)) throw new ArgumentException(nameof(pin));
            try
            {
                Preferences.Set(Key, pin);
            }
            catch { }
            IsLocked = false;
            PinStateChanged?.Invoke();
        }

        public bool ValidatePin(string pin)
        {
            try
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
            catch
            {
                return false;
            }
        }

        public void ClearPin()
        {
            try
            {
                if (Preferences.ContainsKey(Key)) Preferences.Remove(Key);
            }
            catch { }
            IsLocked = false;
            PinStateChanged?.Invoke();
        }

        public void Lock()
        {
            if (HasPin())
            {
                IsLocked = true;
                PinStateChanged?.Invoke();
            }
        }

        public void Unlock()
        {
            IsLocked = false;
            PinStateChanged?.Invoke();
        }
    }
}