namespace TaskManagement.Api.Entities;

public enum UserRole
{
    User = 0,
    Admin = 1,
}

public enum TaskItemStatus
{
    Pending = 0,
    InProgress = 1,
    Completed = 2,
}

public enum TaskPriority
{
    Low = 0,
    Medium = 1,
    High = 2,
    Critical = 3,
}

public enum ActivityAction
{
    Created = 0,
    Updated = 1,
    StatusChanged = 2,
    Assigned = 3,
    Deleted = 4,
}
