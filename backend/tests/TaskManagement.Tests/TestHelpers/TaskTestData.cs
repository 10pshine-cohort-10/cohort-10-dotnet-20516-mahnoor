using TaskManagement.Api.Data;
using TaskManagement.Api.Entities;

namespace TaskManagement.Tests.TestHelpers;

/// <summary>Three users and one category shared by the task, dashboard and user service tests.</summary>
public static class TaskTestData
{
    public const int AdminId = 1;
    public const int AliceId = 2;
    public const int BobId = 3;
    public const int WorkCategoryId = 10;

    /// <summary>"Today" for every time-dependent test.</summary>
    public static readonly DateTimeOffset Now = new(2027, 1, 5, 9, 0, 0, TimeSpan.Zero);

    public static DateTime Today => Now.UtcDateTime.Date;

    public static void SeedUsersAndCategory(AppDbContext db)
    {
        ArgumentNullException.ThrowIfNull(db);

        db.Users.AddRange(
            new User { Id = AdminId, FullName = "Admin", Email = "admin@test.com", PasswordHash = "x", Role = UserRole.Admin },
            new User { Id = AliceId, FullName = "Alice", Email = "alice@test.com", PasswordHash = "x" },
            new User { Id = BobId, FullName = "Bob", Email = "bob@test.com", PasswordHash = "x" });
        db.Categories.Add(new Category { Id = WorkCategoryId, Name = "Work" });
        db.SaveChanges();
    }

    public static TaskItem AddTask(
        AppDbContext db,
        string title,
        int createdBy,
        int? assignedTo = null,
        TaskItemStatus status = TaskItemStatus.Pending,
        TaskPriority priority = TaskPriority.Medium,
        DateTime? dueDate = null,
        int? categoryId = null)
    {
        ArgumentNullException.ThrowIfNull(db);

        var task = new TaskItem
        {
            Title = title,
            CreatedByUserId = createdBy,
            AssignedToUserId = assignedTo,
            Status = status,
            Priority = priority,
            DueDate = dueDate,
            CategoryId = categoryId,
        };
        db.Tasks.Add(task);
        db.SaveChanges();
        db.ChangeTracker.Clear();
        return task;
    }
}
