using Microsoft.EntityFrameworkCore;
using Microsoft.Extensions.Logging.Abstractions;
using TaskManagement.Api.Data;
using TaskManagement.Api.DTOs.Categories;
using TaskManagement.Api.Entities;
using TaskManagement.Api.Exceptions;
using TaskManagement.Api.Services;
using TaskManagement.Tests.TestHelpers;

namespace TaskManagement.Tests.Services;

public sealed class CategoryServiceTests : IDisposable
{
    private readonly AppDbContext _db = TestDbContextFactory.Create();
    private readonly CategoryService _service;

    public CategoryServiceTests()
    {
        _service = new CategoryService(_db, NullLogger<CategoryService>.Instance);
    }

    public void Dispose() => _db.Dispose();

    [Fact]
    public void Constructor_NullDependency_Throws()
    {
        Assert.Throws<ArgumentNullException>(() => new CategoryService(null!, NullLogger<CategoryService>.Instance));
        Assert.Throws<ArgumentNullException>(() => new CategoryService(_db, null!));
    }

    [Fact]
    public async Task Create_TrimsValues_AndGetAllReturnsSortedByName()
    {
        await _service.CreateAsync(new SaveCategoryRequest { Name = "  Work ", Description = "  " });
        await _service.CreateAsync(new SaveCategoryRequest { Name = "Home", Description = " Chores " });

        var all = await _service.GetAllAsync();

        Assert.Equal(["Home", "Work"], all.Select(c => c.Name));
        Assert.Equal("Chores", all[0].Description);
        Assert.Null(all[1].Description);
    }

    [Theory]
    [InlineData(" a ")]
    [InlineData("      ")]
    public async Task CreateAndUpdate_NameTooShortAfterTrimming_IsBadRequest(string name)
    {
        var work = await _service.CreateAsync(new SaveCategoryRequest { Name = "Work" });

        await Assert.ThrowsAsync<BadRequestException>(() => _service.CreateAsync(new SaveCategoryRequest { Name = name }));
        await Assert.ThrowsAsync<BadRequestException>(() => _service.UpdateAsync(work.Id, new SaveCategoryRequest { Name = name }));
    }

    [Fact]
    public async Task Create_DuplicateNameIgnoringCase_IsConflict()
    {
        await _service.CreateAsync(new SaveCategoryRequest { Name = "Work" });

        await Assert.ThrowsAsync<ConflictException>(() => _service.CreateAsync(new SaveCategoryRequest { Name = "WORK" }));
    }

    [Fact]
    public async Task Create_NameOfSoftDeletedCategory_CanBeReused()
    {
        var old = await _service.CreateAsync(new SaveCategoryRequest { Name = "Work" });
        await _service.DeleteAsync(old.Id);

        var reused = await _service.CreateAsync(new SaveCategoryRequest { Name = "Work" });

        Assert.NotEqual(old.Id, reused.Id);
    }

    [Fact]
    public async Task Update_ChangesValues_AndAllowsKeepingItsOwnName()
    {
        var created = await _service.CreateAsync(new SaveCategoryRequest { Name = "Work" });

        var updated = await _service.UpdateAsync(created.Id, new SaveCategoryRequest { Name = "Work", Description = "Office" });

        Assert.Equal("Office", updated.Description);
    }

    [Fact]
    public async Task Update_ToNameOfAnotherCategory_IsConflict()
    {
        await _service.CreateAsync(new SaveCategoryRequest { Name = "Work" });
        var home = await _service.CreateAsync(new SaveCategoryRequest { Name = "Home" });

        await Assert.ThrowsAsync<ConflictException>(() => _service.UpdateAsync(home.Id, new SaveCategoryRequest { Name = "work" }));
    }

    [Fact]
    public async Task Update_Missing_IsNotFound()
    {
        await Assert.ThrowsAsync<NotFoundException>(() => _service.UpdateAsync(42, new SaveCategoryRequest { Name = "X" }));
    }

    [Fact]
    public async Task Delete_SoftDeletes()
    {
        var created = await _service.CreateAsync(new SaveCategoryRequest { Name = "Work" });

        await _service.DeleteAsync(created.Id);

        Assert.Empty(await _service.GetAllAsync());
        var row = await _db.Categories.IgnoreQueryFilters().SingleAsync(c => c.Id == created.Id);
        Assert.True(row.IsDeleted);
    }

    [Fact]
    public async Task Delete_Missing_IsNotFound()
    {
        await Assert.ThrowsAsync<NotFoundException>(() => _service.DeleteAsync(42));
    }

    [Fact]
    public async Task NullRequests_Throw()
    {
        await Assert.ThrowsAsync<ArgumentNullException>(() => _service.CreateAsync(null!));
        await Assert.ThrowsAsync<ArgumentNullException>(() => _service.UpdateAsync(1, null!));
    }

    [Fact]
    public async Task Category_IsNotRemovedFromTasks_WhenSoftDeleted()
    {
        var created = await _service.CreateAsync(new SaveCategoryRequest { Name = "Work" });
        _db.Tasks.Add(new TaskItem { Title = "Task", CategoryId = created.Id, CreatedByUserId = 1 });
        await _db.SaveChangesAsync();

        await _service.DeleteAsync(created.Id);

        Assert.Equal(created.Id, (await _db.Tasks.AsNoTracking().SingleAsync()).CategoryId);
    }
}
