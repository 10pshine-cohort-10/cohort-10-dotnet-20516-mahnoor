using TaskManagement.Api.DTOs.Users;

namespace TaskManagement.Api.DTOs.Auth;

public sealed record AuthResponse(string Token, DateTime ExpiresAtUtc, UserDto User);
