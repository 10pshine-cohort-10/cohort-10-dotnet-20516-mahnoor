using Microsoft.EntityFrameworkCore;

namespace TaskManagement.Api.Data;

/// <summary>Applies pending EF Core migrations and seeds the default admin when the application starts.</summary>
public static class DatabaseInitializer
{
    public static async Task InitializeDatabaseAsync(this WebApplication app, CancellationToken cancellationToken = default)
    {
        ArgumentNullException.ThrowIfNull(app);

        await using var scope = app.Services.CreateAsyncScope();
        var logger = scope.ServiceProvider.GetRequiredService<ILoggerFactory>().CreateLogger(nameof(DatabaseInitializer));
        var db = scope.ServiceProvider.GetRequiredService<AppDbContext>();

        if (db.Database.IsRelational() && app.Configuration.GetValue("Database:ApplyMigrationsOnStartup", true))
        {
            logger.LogInformation("Applying database migrations...");
            await db.Database.MigrateAsync(cancellationToken);
            logger.LogInformation("Database is up to date");
        }

        var seeder = scope.ServiceProvider.GetRequiredService<AdminSeeder>();
        await seeder.SeedAsync(cancellationToken);
    }
}
