using System.ComponentModel.DataAnnotations;

namespace TaskManagement.Api.DTOs.Auth;

public sealed record LoginRequest
{
    /// <summary>Longest password login accepts. The admin seeder refuses longer passwords.</summary>
    public const int MaxPasswordLength = 128;

    [Required]
    [EmailAddress]
    public string Email { get; init; } = string.Empty;

    [Required]
    [StringLength(MaxPasswordLength)] // stops oversized inputs from making password hashing expensive
    public string Password { get; init; } = string.Empty;
}
