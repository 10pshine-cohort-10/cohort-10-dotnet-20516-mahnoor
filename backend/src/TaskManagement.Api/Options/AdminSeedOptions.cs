namespace TaskManagement.Api.Options;

/// <summary>
/// Credentials for the single default Admin account, created on startup if no admin exists.
/// Values come from user-secrets / environment variables, never from source control.
/// </summary>
public sealed class AdminSeedOptions
{
    public const string SectionName = "AdminSeed";

    public string FullName { get; init; } = "System Administrator";

    public string? Email { get; init; }

    public string? Password { get; init; }
}
