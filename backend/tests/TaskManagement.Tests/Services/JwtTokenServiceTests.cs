using System.IdentityModel.Tokens.Jwt;
using Microsoft.Extensions.Time.Testing;
using TaskManagement.Api.Entities;
using TaskManagement.Api.Services;
using TaskManagement.Tests.TestHelpers;

namespace TaskManagement.Tests.Services;

public class JwtTokenServiceTests
{
    [Fact]
    public void CreateToken_ContainsUserClaims_AndConfiguredExpiry()
    {
        var now = new DateTimeOffset(2026, 12, 1, 10, 0, 0, TimeSpan.Zero);
        var sut = TestJwt.CreateTokenService(new FakeTimeProvider(now));
        var user = new User { Id = 7, FullName = "Admin Person", Email = "admin@example.com", Role = UserRole.Admin };

        var (token, expiresAt) = sut.CreateToken(user);

        var jwt = new JwtSecurityTokenHandler().ReadJwtToken(token);
        Assert.Equal("7", jwt.Subject);
        Assert.Equal("Admin", jwt.Claims.Single(c => c.Type == AuthClaimTypes.Role).Value);
        Assert.Equal("admin@example.com", jwt.Claims.Single(c => c.Type == JwtRegisteredClaimNames.Email).Value);
        Assert.Equal(TestJwt.Options.Issuer, jwt.Issuer);
        Assert.Equal(now.UtcDateTime.AddMinutes(TestJwt.Options.ExpiryMinutes), expiresAt);
    }

    [Fact]
    public void CreateToken_NullUser_Throws()
    {
        Assert.Throws<ArgumentNullException>(() => TestJwt.CreateTokenService().CreateToken(null!));
    }
}
