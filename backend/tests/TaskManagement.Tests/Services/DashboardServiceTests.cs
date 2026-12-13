using Microsoft.Extensions.Time.Testing;
using TaskManagement.Api.Data;
using TaskManagement.Api.Entities;
using TaskManagement.Api.Services;
using TaskManagement.Tests.TestHelpers;
using static TaskManagement.Tests.TestHelpers.TaskTestData;

namespace TaskManagement.Tests.Services;

public sealed class DashboardServiceTests : IDisposable
{
    private readonly AppDbContext _db = TestDbContextFactory.Create();
    private readonly FakeCurrentUser _currentUser = new(AliceId);
    private readonly DashboardService _service;

    public DashboardServiceTests()
    {
        SeedUsersAndCategory(_db);
        _service = new DashboardService(_db, _currentUser, new FakeTimeProvider(Now));
    }

    public void Dispose() => _db.Dispose();

    [Fact]
    public void Constructor_NullDependency_Throws()
    {
        var time = new FakeTimeProvider(Now);
        Assert.Throws<ArgumentNullException>(() => new DashboardService(null!, _currentUser, time));
        Assert.Throws<ArgumentNullException>(() => new DashboardService(_db, null!, time));
        Assert.Throws<ArgumentNullException>(() => new DashboardService(_db, _currentUser, null!));
    }

    [Fact]
    public async Task GetStats_NoTasks_ReturnsZerosWithEveryPriority()
    {
        var stats = await _service.GetStatsAsync();

        Assert.Equal(0, stats.Total);
        Assert.Equal(0, stats.CompletionRate);
        Assert.Equal(["Low", "Medium", "High", "Critical"], stats.ByPriority.Keys);
        Assert.All(stats.ByPriority.Values, count => Assert.Equal(0, count));
        Assert.Empty(stats.ByCategory);
    }

    [Fact]
    public async Task GetStats_RegularUser_CountsOnlyTheirTasks()
    {
        AddTask(_db, "Mine", AliceId, status: TaskItemStatus.Completed, priority: TaskPriority.High, categoryId: WorkCategoryId);
        AddTask(_db, "Assigned to me", BobId, assignedTo: AliceId, status: TaskItemStatus.InProgress);
        AddTask(_db, "Overdue", AliceId, dueDate: Today.AddDays(-2));
        AddTask(_db, "Due today", AliceId, dueDate: Today);
        AddTask(_db, "Due in 3 days", AliceId, dueDate: Today.AddDays(3));
        AddTask(_db, "Due in 10 days", AliceId, dueDate: Today.AddDays(10));
        AddTask(_db, "Done but past due", AliceId, status: TaskItemStatus.Completed, dueDate: Today.AddDays(-1));
        AddTask(_db, "Bob only", BobId, status: TaskItemStatus.Completed);

        var stats = await _service.GetStatsAsync();

        Assert.Equal("Mine", stats.Scope);
        Assert.Equal(7, stats.Total);
        Assert.Equal(4, stats.Pending);
        Assert.Equal(1, stats.InProgress);
        Assert.Equal(2, stats.Completed);
        Assert.Equal(1, stats.Overdue); // completed tasks are never overdue
        Assert.Equal(1, stats.DueToday);
        Assert.Equal(2, stats.DueThisWeek); // today and +3 days
        Assert.Equal(28.6, stats.CompletionRate);
        Assert.Equal(1, stats.ByPriority["High"]);
        Assert.Equal(6, stats.ByPriority["Medium"]);
        Assert.Contains(stats.ByCategory, c => c.CategoryId == WorkCategoryId && c.Name == "Work" && c.Count == 1);
        Assert.Contains(stats.ByCategory, c => c.CategoryId == null && c.Name == "Uncategorized" && c.Count == 6);
    }

    [Fact]
    public async Task GetStats_Admin_CountsEveryTask()
    {
        AddTask(_db, "Alice", AliceId);
        AddTask(_db, "Bob", BobId, status: TaskItemStatus.Completed);
        _currentUser.UserId = AdminId;
        _currentUser.IsAdmin = true;

        var stats = await _service.GetStatsAsync();

        Assert.Equal("All", stats.Scope);
        Assert.Equal(2, stats.Total);
        Assert.Equal(50, stats.CompletionRate);
    }

    [Fact]
    public async Task GetStats_TasksOfSoftDeletedCategory_CountAsUncategorized()
    {
        AddTask(_db, "In Work", AliceId, categoryId: WorkCategoryId);
        AddTask(_db, "No category", AliceId);
        var work = _db.Categories.Single(c => c.Id == WorkCategoryId);
        _db.Categories.Remove(work);
        await _db.SaveChangesAsync();

        var stats = await _service.GetStatsAsync();

        var only = Assert.Single(stats.ByCategory);
        Assert.Equal("Uncategorized", only.Name);
        Assert.Equal(2, only.Count);
    }
}
