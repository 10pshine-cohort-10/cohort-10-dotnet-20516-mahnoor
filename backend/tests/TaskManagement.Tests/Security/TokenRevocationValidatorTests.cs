using System.Security.Claims;
using TaskManagement.Api.Data;
using TaskManagement.Api.Entities;
using TaskManagement.Api.Security;
using TaskManagement.Api.Services;
using TaskManagement.Tests.TestHelpers;

namespace TaskManagement.Tests.Security;

public sealed class TokenRevocationValidatorTests : IDisposable
{
    private readonly AppDbContext _db = TestDbContextFactory.Create();

    public TokenRevocationValidatorTests()
    {
        _db.Users.Add(new User { Id = 7, FullName = "Sara", Email = "sara@test.com", PasswordHash = "x", TokenVersion = 2 });
        _db.SaveChanges();
    }

    public void Dispose() => _db.Dispose();

    private static ClaimsPrincipal Principal(string? userId = "7", string? tokenVersion = "2", string role = "User")
    {
        var claims = new List<Claim> { new(AuthClaimTypes.Role, role) };
        if (userId is not null)
        {
            claims.Add(new Claim(AuthClaimTypes.UserId, userId));
        }

        if (tokenVersion is not null)
        {
            claims.Add(new Claim(AuthClaimTypes.TokenVersion, tokenVersion));
        }

        return new ClaimsPrincipal(new ClaimsIdentity(claims, "Test"));
    }

    [Fact]
    public async Task CurrentToken_IsValid()
    {
        Assert.True(await TokenRevocationValidator.IsTokenStillValidAsync(Principal(), _db));
    }

    [Theory]
    [InlineData("7", "1", "User")] // revoked: password changed since the token was issued
    [InlineData("7", "2", "Admin")] // role in token no longer matches the database
    [InlineData("99", "2", "User")] // user does not exist
    [InlineData("7", null, "User")] // token issued before token versions existed
    [InlineData(null, "2", "User")] // no subject
    [InlineData("abc", "2", "User")] // malformed subject
    public async Task InvalidTokens_AreRejected(string? userId, string? tokenVersion, string role)
    {
        Assert.False(await TokenRevocationValidator.IsTokenStillValidAsync(Principal(userId, tokenVersion, role), _db));
    }

    [Fact]
    public async Task SoftDeletedUser_IsRejected()
    {
        _db.Users.Remove(_db.Users.Single());
        await _db.SaveChangesAsync();

        Assert.False(await TokenRevocationValidator.IsTokenStillValidAsync(Principal(), _db));
    }

    [Fact]
    public async Task NullArguments_Throw()
    {
        await Assert.ThrowsAsync<ArgumentNullException>(() => TokenRevocationValidator.IsTokenStillValidAsync(null!, _db));
        await Assert.ThrowsAsync<ArgumentNullException>(() => TokenRevocationValidator.IsTokenStillValidAsync(Principal(), null!));
    }
}
