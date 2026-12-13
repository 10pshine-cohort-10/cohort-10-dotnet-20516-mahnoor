using System.ComponentModel.DataAnnotations;

namespace TaskManagement.Api.DTOs.Categories;

public sealed record CategoryDto(int Id, string Name, string? Description);

public sealed record SaveCategoryRequest
{
    [Required]
    [StringLength(100, MinimumLength = 2)]
    public string Name { get; init; } = string.Empty;

    [StringLength(500)]
    public string? Description { get; init; }
}
