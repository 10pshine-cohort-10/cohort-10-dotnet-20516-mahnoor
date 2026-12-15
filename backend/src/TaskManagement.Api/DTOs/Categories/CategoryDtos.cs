using System.ComponentModel.DataAnnotations;

namespace TaskManagement.Api.DTOs.Categories;

public sealed record CategoryDto(int Id, string Name, string? Description);

public sealed record SaveCategoryRequest
{
    public const int NameMinLength = 2;
    public const int NameMaxLength = 100;

    [Required]
    [StringLength(NameMaxLength, MinimumLength = NameMinLength)]
    public string Name { get; init; } = string.Empty;

    [StringLength(500)]
    public string? Description { get; init; }
}
