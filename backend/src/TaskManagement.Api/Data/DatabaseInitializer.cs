using Microsoft.EntityFrameworkCore;

namespace TaskManagement.Api.Data;

/// <summary>Applies pending EF Core migrations when the application starts.</summary>
public static class DatabaseInitializer
{
    public static async Task InitializeDatabaseAsync(this WebApplication app, CancellationToken cancellationToken = default)
    {
        ArgumentNullException.ThrowIfNull(app);

        if (!app.Configuration.GetValue("Database:ApplyMigrationsOnStartup", true))
        {
            return;
        }

        await using var scope = app.Services.CreateAsyncScope();
        var logger = scope.ServiceProvider.GetRequiredService<ILoggerFactory>().CreateLogger(nameof(DatabaseInitializer));
        var db = scope.ServiceProvider.GetRequiredService<AppDbContext>();

        if (!db.Database.IsRelational())
        {
            return;
        }

        logger.LogInformation("Applying database migrations...");
        await db.Database.MigrateAsync(cancellationToken);
        logger.LogInformation("Database is up to date");
    }
}
