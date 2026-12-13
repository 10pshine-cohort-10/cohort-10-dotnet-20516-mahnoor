using System.ComponentModel.DataAnnotations;

namespace TaskManagement.Api.DTOs.Auth;

public sealed record LoginRequest
{
    [Required]
    [EmailAddress]
    public string Email { get; init; } = string.Empty;

    [Required]
    [StringLength(128)] // stops oversized inputs from making password hashing expensive
    public string Password { get; init; } = string.Empty;
}
