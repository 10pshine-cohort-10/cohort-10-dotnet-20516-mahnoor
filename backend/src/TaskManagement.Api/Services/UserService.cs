using Microsoft.EntityFrameworkCore;
using TaskManagement.Api.Data;
using TaskManagement.Api.DTOs.Users;
using TaskManagement.Api.Exceptions;

namespace TaskManagement.Api.Services;

public interface IUserService
{
    Task<UserDto> GetByIdAsync(int userId, CancellationToken cancellationToken = default);
}

public sealed class UserService : IUserService
{
    private readonly AppDbContext _db;

    public UserService(AppDbContext db)
    {
        _db = db ?? throw new ArgumentNullException(nameof(db));
    }

    public async Task<UserDto> GetByIdAsync(int userId, CancellationToken cancellationToken = default)
    {
        var user = await _db.Users.AsNoTracking().SingleOrDefaultAsync(u => u.Id == userId, cancellationToken)
            ?? throw new NotFoundException($"User {userId} was not found.");

        return UserDto.FromEntity(user);
    }
}
