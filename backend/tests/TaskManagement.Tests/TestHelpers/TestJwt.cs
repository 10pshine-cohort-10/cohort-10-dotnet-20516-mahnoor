using Microsoft.Extensions.Time.Testing;
using TaskManagement.Api.Options;
using TaskManagement.Api.Services;

namespace TaskManagement.Tests.TestHelpers;

public static class TestJwt
{
    public static readonly JwtOptions Options = new()
    {
        Issuer = "test-issuer",
        Audience = "test-audience",
        Key = "unit-test-signing-key-that-is-long-enough-123",
        ExpiryMinutes = 30,
    };

    public static JwtTokenService CreateTokenService(TimeProvider? timeProvider = null) =>
        new(Microsoft.Extensions.Options.Options.Create(Options), timeProvider ?? new FakeTimeProvider(DateTimeOffset.UtcNow));
}
