using Microsoft.Extensions.Logging;

namespace DayNote
{
    public static class MauiProgram
    {
        public static MauiApp CreateMauiApp()
        {
            var builder = MauiApp.CreateBuilder();
            builder
                .UseMauiApp<App>()
                .ConfigureFonts(fonts =>
                {
                    fonts.AddFont("OpenSans-Regular.ttf", "OpenSansRegular");
                });

            builder.Services.AddMauiBlazorWebView();
            builder.Services.AddSingleton<DayNote.Services.DatabaseService>();
            builder.Services.AddSingleton<DayNote.Services.StreakService>();
            builder.Services.AddSingleton<DayNote.Services.PdfService>();
            builder.Services.AddSingleton<DayNote.Services.PinService>();
            builder.Services.AddHttpClient(); // required for PdfService IHttpClientFactory

            // Theme service existing
            builder.Services.AddSingleton<DayNote.Services.ThemeService>();

#if DEBUG
            builder.Services.AddBlazorWebViewDeveloperTools();
            builder.Logging.AddDebug();
#endif

            return builder.Build();
        }
    }
}