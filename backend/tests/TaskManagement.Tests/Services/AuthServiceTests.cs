using Microsoft.EntityFrameworkCore;
using Microsoft.Extensions.Logging.Abstractions;
using TaskManagement.Api.Data;
using TaskManagement.Api.DTOs.Auth;
using TaskManagement.Api.Entities;
using TaskManagement.Api.Exceptions;
using TaskManagement.Api.Services;
using TaskManagement.Tests.TestHelpers;

namespace TaskManagement.Tests.Services;

public class AuthServiceTests
{
    private static AuthService CreateSut(AppDbContext db) => new(
        db,
        new FakePasswordHasher(),
        TestJwt.CreateTokenService(),
        NullLogger<AuthService>.Instance);

    private static RegisterRequest ValidRegistration(string email = "Sara@Example.com") => new()
    {
        FullName = "  Sara Ahmed ",
        Email = email,
        Password = "Password123",
    };

    [Fact]
    public async Task Register_CreatesUserWithUserRole_HashedPassword_AndReturnsToken()
    {
        await using var db = TestDbContextFactory.Create();
        var sut = CreateSut(db);

        var response = await sut.RegisterAsync(ValidRegistration());

        var user = await db.Users.SingleAsync();
        Assert.Equal(UserRole.User, user.Role);
        Assert.Equal("sara@example.com", user.Email);
        Assert.Equal("Sara Ahmed", user.FullName);
        Assert.NotEqual("Password123", user.PasswordHash);
        Assert.False(string.IsNullOrWhiteSpace(response.Token));
        Assert.Equal("User", response.User.Role);
    }

    [Fact]
    public async Task Register_DuplicateEmail_IgnoringCase_ThrowsConflict()
    {
        await using var db = TestDbContextFactory.Create();
        var sut = CreateSut(db);
        await sut.RegisterAsync(ValidRegistration("sara@example.com"));

        await Assert.ThrowsAsync<ConflictException>(() => sut.RegisterAsync(ValidRegistration("SARA@example.com")));
    }

    [Fact]
    public async Task Login_WithCorrectCredentials_ReturnsToken()
    {
        await using var db = TestDbContextFactory.Create();
        var sut = CreateSut(db);
        await sut.RegisterAsync(ValidRegistration());

        var response = await sut.LoginAsync(new LoginRequest { Email = "sara@example.com", Password = "Password123" });

        Assert.False(string.IsNullOrWhiteSpace(response.Token));
        Assert.Equal("sara@example.com", response.User.Email);
    }

    [Theory]
    [InlineData("sara@example.com", "WrongPassword1")]
    [InlineData("nobody@example.com", "Password123")]
    public async Task Login_WithInvalidCredentials_ThrowsUnauthorized_WithSameMessage(string email, string password)
    {
        await using var db = TestDbContextFactory.Create();
        var sut = CreateSut(db);
        await sut.RegisterAsync(ValidRegistration());

        var ex = await Assert.ThrowsAsync<UnauthorizedException>(
            () => sut.LoginAsync(new LoginRequest { Email = email, Password = password }));

        Assert.Equal("Invalid email or password.", ex.Message);
    }

    [Fact]
    public async Task Login_SoftDeletedUser_ThrowsUnauthorized()
    {
        await using var db = TestDbContextFactory.Create();
        var sut = CreateSut(db);
        await sut.RegisterAsync(ValidRegistration());
        db.Users.Remove(await db.Users.SingleAsync());
        await db.SaveChangesAsync();

        await Assert.ThrowsAsync<UnauthorizedException>(
            () => sut.LoginAsync(new LoginRequest { Email = "sara@example.com", Password = "Password123" }));
    }

    [Fact]
    public void IsUniqueConstraintViolation_ReturnsFalse_ForNonSqlErrors()
    {
        var ex = new DbUpdateException("failed", new InvalidOperationException("other"));

        Assert.False(AuthService.IsUniqueConstraintViolation(ex));
    }

    [Fact]
    public async Task Register_NullRequest_ThrowsArgumentNull()
    {
        await using var db = TestDbContextFactory.Create();
        await Assert.ThrowsAsync<ArgumentNullException>(() => CreateSut(db).RegisterAsync(null!));
    }
}
