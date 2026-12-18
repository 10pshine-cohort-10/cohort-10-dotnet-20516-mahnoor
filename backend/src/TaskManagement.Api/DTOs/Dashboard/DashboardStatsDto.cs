namespace TaskManagement.Api.DTOs.Dashboard;

/// <summary>
/// Task counts for the dashboard. A regular user sees their own tasks (created or assigned);
/// an Admin sees every task in the system (<see cref="Scope"/> = "All").
/// </summary>
public sealed record DashboardStatsDto(
    string Scope,
    int Total,
    int Pending,
    int InProgress,
    int Completed,
    int Overdue,
    int DueToday,
    int DueThisWeek,
    double CompletionRate,
    IReadOnlyDictionary<string, int> ByPriority,
    IReadOnlyList<CategoryCountDto> ByCategory);

public sealed record CategoryCountDto(int? CategoryId, string Name, int Count);
