using Microsoft.EntityFrameworkCore;
using TaskManagement.Api.Data;
using TaskManagement.Api.DTOs.Categories;
using TaskManagement.Api.Entities;
using TaskManagement.Api.Exceptions;
using TaskManagement.Api.Logging;

namespace TaskManagement.Api.Services;

public interface ICategoryService
{
    Task<IReadOnlyList<CategoryDto>> GetAllAsync(CancellationToken cancellationToken = default);

    Task<CategoryDto> CreateAsync(SaveCategoryRequest request, CancellationToken cancellationToken = default);

    Task<CategoryDto> UpdateAsync(int id, SaveCategoryRequest request, CancellationToken cancellationToken = default);

    Task DeleteAsync(int id, CancellationToken cancellationToken = default);
}

/// <summary>Category management. Reading is open to every signed-in user; changes are Admin-only (enforced in the controller).</summary>
public sealed class CategoryService : ICategoryService
{
    private readonly AppDbContext _db;
    private readonly ILogger<CategoryService> _logger;

    public CategoryService(AppDbContext db, ILogger<CategoryService> logger)
    {
        _db = db ?? throw new ArgumentNullException(nameof(db));
        _logger = logger ?? throw new ArgumentNullException(nameof(logger));
    }

    public async Task<IReadOnlyList<CategoryDto>> GetAllAsync(CancellationToken cancellationToken = default) =>
        await _db.Categories
            .AsNoTracking()
            .OrderBy(c => c.Name)
            .Select(c => new CategoryDto(c.Id, c.Name, c.Description))
            .ToListAsync(cancellationToken);

    public async Task<CategoryDto> CreateAsync(SaveCategoryRequest request, CancellationToken cancellationToken = default)
    {
        ArgumentNullException.ThrowIfNull(request);

        var name = ValidName(request.Name);
        await EnsureNameIsFreeAsync(name, exceptId: null, cancellationToken);

        var category = new Category { Name = name, Description = Normalize(request.Description) };
        _db.Categories.Add(category);
        await SaveAsync(cancellationToken);

        _logger.CategoryChanged(category.Id, "created");
        return ToDto(category);
    }

    public async Task<CategoryDto> UpdateAsync(int id, SaveCategoryRequest request, CancellationToken cancellationToken = default)
    {
        ArgumentNullException.ThrowIfNull(request);

        var category = await FindAsync(id, cancellationToken);
        var name = ValidName(request.Name);
        await EnsureNameIsFreeAsync(name, exceptId: id, cancellationToken);

        category.Name = name;
        category.Description = Normalize(request.Description);
        await SaveAsync(cancellationToken);

        _logger.CategoryChanged(category.Id, "updated");
        return ToDto(category);
    }

    public async Task DeleteAsync(int id, CancellationToken cancellationToken = default)
    {
        var category = await FindAsync(id, cancellationToken);
        _db.Categories.Remove(category); // soft delete; tasks keep their CategoryId
        await _db.SaveChangesAsync(cancellationToken);

        _logger.CategoryChanged(category.Id, "deleted");
    }

    private async Task<Category> FindAsync(int id, CancellationToken cancellationToken) =>
        await _db.Categories.SingleOrDefaultAsync(c => c.Id == id, cancellationToken)
        ?? throw new NotFoundException($"Category {id} was not found.");

    private async Task EnsureNameIsFreeAsync(string name, int? exceptId, CancellationToken cancellationToken)
    {
        var lowered = name.ToLowerInvariant();
#pragma warning disable CA1304, CA1311, CA1862 // Translated to SQL LOWER(); culture/StringComparison overloads cannot be translated.
        if (await _db.Categories.AnyAsync(c => c.Id != exceptId && c.Name.ToLower() == lowered, cancellationToken))
#pragma warning restore CA1304, CA1311, CA1862
        {
            throw new ConflictException($"A category named '{name}' already exists.");
        }
    }

    private async Task SaveAsync(CancellationToken cancellationToken)
    {
        try
        {
            await _db.SaveChangesAsync(cancellationToken);
        }
        catch (DbUpdateException ex) when (AuthService.IsUniqueConstraintViolation(ex))
        {
            throw new ConflictException("A category with this name already exists.");
        }
    }

    /// <summary>Trims the name, then checks the length the trimmed value will be stored with.</summary>
    private static string ValidName(string? value)
    {
        var name = value?.Trim() ?? string.Empty;
        if (name.Length is < SaveCategoryRequest.NameMinLength or > SaveCategoryRequest.NameMaxLength)
        {
            throw new BadRequestException(
                $"Category name must be between {SaveCategoryRequest.NameMinLength} and {SaveCategoryRequest.NameMaxLength} characters.");
        }

        return name;
    }

    private static string? Normalize(string? value) => string.IsNullOrWhiteSpace(value) ? null : value.Trim();

    private static CategoryDto ToDto(Category c) => new(c.Id, c.Name, c.Description);
}
