using Microsoft.EntityFrameworkCore;
using TaskManagement.Api.Data;
using TaskManagement.Api.DTOs.Dashboard;
using TaskManagement.Api.Entities;
using TaskManagement.Api.Security;

namespace TaskManagement.Api.Services;

public interface IDashboardService
{
    Task<DashboardStatsDto> GetStatsAsync(CancellationToken cancellationToken = default);
}

/// <summary>
/// Dashboard numbers, computed with aggregate queries in the database (no task rows are loaded).
/// Regular users get stats for their own tasks; an Admin gets stats for all tasks.
/// </summary>
public sealed class DashboardService : IDashboardService
{
    private readonly AppDbContext _db;
    private readonly ICurrentUser _currentUser;
    private readonly TimeProvider _timeProvider;

    public DashboardService(AppDbContext db, ICurrentUser currentUser, TimeProvider timeProvider)
    {
        _db = db ?? throw new ArgumentNullException(nameof(db));
        _currentUser = currentUser ?? throw new ArgumentNullException(nameof(currentUser));
        _timeProvider = timeProvider ?? throw new ArgumentNullException(nameof(timeProvider));
    }

    public async Task<DashboardStatsDto> GetStatsAsync(CancellationToken cancellationToken = default)
    {
        var tasks = _db.Tasks.AsNoTracking();
        if (!_currentUser.IsAdmin)
        {
            var userId = _currentUser.UserId;
            tasks = tasks.Where(t => t.CreatedByUserId == userId || t.AssignedToUserId == userId);
        }

        var today = _timeProvider.GetUtcNow().UtcDateTime.Date;
        var weekEnd = today.AddDays(7);

        // One aggregate query, so every number on the dashboard comes from the same snapshot of the
        // data (separate COUNT queries could each see a different state while tasks are changing).
        // Tasks are grouped by status, priority, category and due-date bucket; the groups are few,
        // and all totals are added up from them in memory.
        var groups = await tasks
            .GroupBy(t => new
            {
                t.Status,
                t.Priority,
                // A soft-deleted category is filtered out of t.Category, so its tasks count as uncategorized.
                CategoryId = t.Category == null ? null : (int?)t.Category.Id,
                CategoryName = t.Category == null ? null : t.Category.Name,
                Due = t.DueDate == null ? DueBucket.None
                    : t.DueDate < today ? DueBucket.Overdue
                    : t.DueDate == today ? DueBucket.Today
                    : t.DueDate < weekEnd ? DueBucket.ThisWeek
                    : DueBucket.Later,
            })
            .Select(g => new { g.Key.Status, g.Key.Priority, g.Key.CategoryId, g.Key.CategoryName, g.Key.Due, Count = g.Count() })
            .ToListAsync(cancellationToken);

        int Sum(Func<TaskItemStatus, TaskPriority, DueBucket, bool> predicate) =>
            groups.Where(g => predicate(g.Status, g.Priority, g.Due)).Sum(g => g.Count);

        var pending = Sum((s, _, _) => s == TaskItemStatus.Pending);
        var inProgress = Sum((s, _, _) => s == TaskItemStatus.InProgress);
        var completed = Sum((s, _, _) => s == TaskItemStatus.Completed);
        var total = pending + inProgress + completed;

        var overdue = Sum((s, _, d) => s != TaskItemStatus.Completed && d == DueBucket.Overdue);
        var dueToday = Sum((s, _, d) => s != TaskItemStatus.Completed && d == DueBucket.Today);
        var dueThisWeek = Sum((s, _, d) => s != TaskItemStatus.Completed && d is DueBucket.Today or DueBucket.ThisWeek);

        var byCategory = groups
            .GroupBy(g => (g.CategoryId, g.CategoryName))
            .Select(c => new CategoryCountDto(c.Key.CategoryId, c.Key.CategoryName ?? "Uncategorized", c.Sum(g => g.Count)))
            .ToList();

        // Always return every priority (with 0s) so charts have a stable shape.
        var byPriority = Enum.GetValues<TaskPriority>()
            .ToDictionary(p => p.ToString(), p => Sum((_, priority, _) => priority == p));

        return new DashboardStatsDto(
            Scope: _currentUser.IsAdmin ? "All" : "Mine",
            Total: total,
            Pending: pending,
            InProgress: inProgress,
            Completed: completed,
            Overdue: overdue,
            DueToday: dueToday,
            DueThisWeek: dueThisWeek,
            CompletionRate: total == 0 ? 0 : Math.Round(completed * 100.0 / total, 1),
            ByPriority: byPriority,
            ByCategory: byCategory.OrderByDescending(c => c.Count).ThenBy(c => c.Name, StringComparer.Ordinal).ToList());
    }

    private enum DueBucket
    {
        None,
        Overdue,
        Today,
        ThisWeek,
        Later,
    }
}
