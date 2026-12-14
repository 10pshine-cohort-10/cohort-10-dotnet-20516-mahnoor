namespace TaskManagement.Api.Entities;

/// <summary>
/// Common columns for every table. <see cref="IsDeleted"/> implements SOFT delete:
/// rows are never physically removed, they are only flagged and hidden by a global query filter.
/// </summary>
public abstract class BaseEntity
{
    public int Id { get; set; }

    public DateTime CreatedAt { get; set; }

    public DateTime? UpdatedAt { get; set; }

    public bool IsDeleted { get; set; }

    public DateTime? DeletedAt { get; set; }
}
