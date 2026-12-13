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

        var byStatus = await tasks
            .GroupBy(t => t.Status)
            .Select(g => new { Status = g.Key, Count = g.Count() })
            .ToDictionaryAsync(x => x.Status, x => x.Count, cancellationToken);

        var byPriorityRaw = await tasks
            .GroupBy(t => t.Priority)
            .Select(g => new { Priority = g.Key, Count = g.Count() })
            .ToDictionaryAsync(x => x.Priority, x => x.Count, cancellationToken);

        var byCategory = await tasks
            // A soft-deleted category is filtered out of t.Category, so its tasks count as uncategorized.
            .GroupBy(t => new
            {
                CategoryId = t.Category == null ? null : (int?)t.Category.Id,
                Name = t.Category == null ? null : t.Category.Name,
            })
            .Select(g => new CategoryCountDto(g.Key.CategoryId, g.Key.Name ?? "Uncategorized", g.Count()))
            .ToListAsync(cancellationToken);

        var open = tasks.Where(t => t.Status != TaskItemStatus.Completed && t.DueDate != null);
        var overdue = await open.CountAsync(t => t.DueDate < today, cancellationToken);
        var dueToday = await open.CountAsync(t => t.DueDate == today, cancellationToken);
        var dueThisWeek = await open.CountAsync(t => t.DueDate >= today && t.DueDate < weekEnd, cancellationToken);

        var pending = byStatus.GetValueOrDefault(TaskItemStatus.Pending);
        var inProgress = byStatus.GetValueOrDefault(TaskItemStatus.InProgress);
        var completed = byStatus.GetValueOrDefault(TaskItemStatus.Completed);
        var total = pending + inProgress + completed;

        // Always return every priority (with 0s) so charts have a stable shape.
        var byPriority = Enum.GetValues<TaskPriority>()
            .ToDictionary(p => p.ToString(), p => byPriorityRaw.GetValueOrDefault(p));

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
}
