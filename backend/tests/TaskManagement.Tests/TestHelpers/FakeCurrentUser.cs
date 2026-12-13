using TaskManagement.Api.Security;

namespace TaskManagement.Tests.TestHelpers;

/// <summary>Lets a test act as any user without an HTTP request.</summary>
public sealed class FakeCurrentUser : ICurrentUser
{
    public FakeCurrentUser(int userId, bool isAdmin = false)
    {
        UserId = userId;
        IsAdmin = isAdmin;
    }

    public int UserId { get; set; }

    public bool IsAdmin { get; set; }
}
