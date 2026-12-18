namespace TaskManagement.Api.Logging;

/// <summary>
/// All application log messages in one place, using compile-time generated
/// <see cref="LoggerMessageAttribute"/> methods. This is the high-performance logging
/// pattern recommended by Microsoft: no boxing or string formatting when a level is disabled,
/// and every event has a stable EventId that is easy to search for in log files.
/// </summary>
internal static partial class LogMessages
{
    // 1xxx: startup / database
    [LoggerMessage(EventId = 1000, Level = LogLevel.Information, Message = "Applying database migrations...")]
    public static partial void ApplyingMigrations(this ILogger logger);

    [LoggerMessage(EventId = 1001, Level = LogLevel.Information, Message = "Database is up to date")]
    public static partial void DatabaseUpToDate(this ILogger logger);

    [LoggerMessage(EventId = 1010, Level = LogLevel.Information, Message = "Default admin account created")]
    public static partial void AdminSeeded(this ILogger logger);

    [LoggerMessage(EventId = 1011, Level = LogLevel.Warning,
        Message = "No admin account exists and AdminSeed:Email / AdminSeed:Password are not configured. Skipping admin seeding.")]
    public static partial void AdminSeedNotConfigured(this ILogger logger);

    [LoggerMessage(EventId = 1012, Level = LogLevel.Warning,
        Message = "Cannot seed admin: a non-admin user already uses the configured admin email.")]
    public static partial void AdminSeedEmailTaken(this ILogger logger);

    // 2xxx: authentication
    [LoggerMessage(EventId = 2000, Level = LogLevel.Information, Message = "New user registered with id {UserId}")]
    public static partial void UserRegistered(this ILogger logger, int userId);

    [LoggerMessage(EventId = 2001, Level = LogLevel.Information, Message = "User {UserId} logged in")]
    public static partial void UserLoggedIn(this ILogger logger, int userId);

    [LoggerMessage(EventId = 2002, Level = LogLevel.Warning, Message = "Failed login attempt")]
    public static partial void LoginFailed(this ILogger logger);

    // 9xxx: errors
    [LoggerMessage(EventId = 9000, Level = LogLevel.Warning, Message = "Handled {ExceptionType} on {Method} {Path}: {Detail}")]
    public static partial void HandledException(this ILogger logger, string exceptionType, string method, string path, string detail);

    [LoggerMessage(EventId = 9001, Level = LogLevel.Error, Message = "Unhandled exception on {Method} {Path}")]
    public static partial void UnhandledException(this ILogger logger, Exception exception, string method, string path);
}
