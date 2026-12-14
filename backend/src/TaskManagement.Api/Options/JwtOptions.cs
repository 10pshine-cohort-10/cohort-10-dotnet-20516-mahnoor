using System.ComponentModel.DataAnnotations;

namespace TaskManagement.Api.Options;

/// <summary>
/// JWT settings bound from the "Jwt" configuration section.
/// The signing key is NEVER stored in source control: set it with user-secrets
/// or the Jwt__Key environment variable. The app refuses to start without it.
/// </summary>
public sealed class JwtOptions
{
    public const string SectionName = "Jwt";

    [Required]
    public string Issuer { get; init; } = string.Empty;

    [Required]
    public string Audience { get; init; } = string.Empty;

    [Required(ErrorMessage = "Jwt:Key is not configured. Set it with 'dotnet user-secrets set \"Jwt:Key\" \"<at least 32 characters>\"'.")]
    [MinLength(32, ErrorMessage = "Jwt:Key must be at least 32 characters long.")]
    public string Key { get; init; } = string.Empty;

    [Range(5, 1440)]
    public int ExpiryMinutes { get; init; } = 60;
}
