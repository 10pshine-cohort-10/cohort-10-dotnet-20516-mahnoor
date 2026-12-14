namespace TaskManagement.Api.Entities;

public class User : BaseEntity
{
    public string FullName { get; set; } = string.Empty;

    public string Email { get; set; } = string.Empty;

    /// <summary>BCrypt hash. The plain-text password is never stored.</summary>
    public string PasswordHash { get; set; } = string.Empty;

    public UserRole Role { get; set; } = UserRole.User;

    /// <summary>Tasks that have been assigned to this user.</summary>
    public ICollection<TaskItem> AssignedTasks { get; set; } = new List<TaskItem>();

    /// <summary>Tasks this user created.</summary>
    public ICollection<TaskItem> CreatedTasks { get; set; } = new List<TaskItem>();
}
