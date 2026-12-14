using System.ComponentModel.DataAnnotations;

namespace TaskManagement.Api.Options;

/// <summary>Limits how often one client (IP address) may call the register/login endpoints.</summary>
public sealed class AuthRateLimitOptions
{
    public const string SectionName = "RateLimiting:Auth";

    /// <summary>Maximum requests per client within <see cref="WindowSeconds"/>.</summary>
    [Range(1, 10_000)]
    public int PermitLimit { get; init; } = 10;

    [Range(1, 3600)]
    public int WindowSeconds { get; init; } = 60;
}
