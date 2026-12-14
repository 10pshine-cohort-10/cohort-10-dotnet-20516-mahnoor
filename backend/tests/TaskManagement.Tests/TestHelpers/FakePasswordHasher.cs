using TaskManagement.Api.Services;

namespace TaskManagement.Tests.TestHelpers;

/// <summary>Fast, predictable hasher so tests don't pay BCrypt's cost.</summary>
public sealed class FakePasswordHasher : IPasswordHasher
{
    public string Hash(string password) => $"hashed::{password}";

    public bool Verify(string password, string passwordHash) => passwordHash == Hash(password);
}
