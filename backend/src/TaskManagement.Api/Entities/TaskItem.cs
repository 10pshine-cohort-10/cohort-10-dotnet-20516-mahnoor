namespace TaskManagement.Api.Entities;

/// <summary>A single task. Named TaskItem to avoid clashing with System.Threading.Tasks.Task.</summary>
public class TaskItem : BaseEntity
{
    public string Title { get; set; } = string.Empty;

    public string? Description { get; set; }

    public TaskItemStatus Status { get; set; } = TaskItemStatus.Pending;

    public TaskPriority Priority { get; set; } = TaskPriority.Medium;

    public DateTime? DueDate { get; set; }

    public int? CategoryId { get; set; }

    public Category? Category { get; set; }

    /// <summary>User the task is assigned to (null = unassigned).</summary>
    public int? AssignedToUserId { get; set; }

    public User? AssignedToUser { get; set; }

    public int CreatedByUserId { get; set; }

    /// <summary>
    /// Nullable navigation on purpose: if the creator is soft-deleted the query filter hides them,
    /// but the task itself must stay visible.
    /// </summary>
    public User? CreatedByUser { get; set; }
}
