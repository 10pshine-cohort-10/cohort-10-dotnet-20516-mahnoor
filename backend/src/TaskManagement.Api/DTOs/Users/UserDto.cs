using TaskManagement.Api.Entities;

namespace TaskManagement.Api.DTOs.Users;

/// <summary>Public view of a user. Never exposes the password hash.</summary>
public sealed record UserDto(int Id, string FullName, string Email, string Role, DateTime CreatedAt)
{
    public static UserDto FromEntity(User user)
    {
        ArgumentNullException.ThrowIfNull(user);
        return new UserDto(user.Id, user.FullName, user.Email, user.Role.ToString(), user.CreatedAt);
    }
}
