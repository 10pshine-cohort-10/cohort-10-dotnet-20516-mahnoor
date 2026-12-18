using Microsoft.EntityFrameworkCore;
using Microsoft.Extensions.Logging.Abstractions;
using TaskManagement.Api.Data;
using TaskManagement.Api.DTOs.Auth;
using TaskManagement.Api.Entities;
using TaskManagement.Api.Options;
using TaskManagement.Tests.TestHelpers;

namespace TaskManagement.Tests.Services;

public class AdminSeederTests
{
    private static AdminSeeder CreateSut(
        AppDbContext db,
        string? email = "Admin@Example.com",
        string? password = "AdminPass123",
        bool resetPassword = false) =>
        new(
            db,
            new FakePasswordHasher(),
            Microsoft.Extensions.Options.Options.Create(new AdminSeedOptions
            {
                Email = email,
                Password = password,
                ResetPassword = resetPassword,
            }),
            NullLogger<AdminSeeder>.Instance);

    [Fact]
    public async Task Seed_CreatesSingleAdmin_WhenNoneExists()
    {
        await using var db = TestDbContextFactory.Create();

        await CreateSut(db).SeedAsync();
        await CreateSut(db).SeedAsync(); // running twice must not create a second admin

        var admin = await db.Users.SingleAsync();
        Assert.Equal(UserRole.Admin, admin.Role);
        Assert.Equal("admin@example.com", admin.Email);
    }

    [Fact]
    public async Task Seed_ExistingAdmin_KeepsPassword_UnlessResetIsRequested()
    {
        await using var db = TestDbContextFactory.Create();
        await CreateSut(db).SeedAsync();

        await CreateSut(db, password: "ChangedPass456").SeedAsync();
        var admin = await db.Users.AsNoTracking().SingleAsync();
        Assert.Equal(new FakePasswordHasher().Hash("AdminPass123"), admin.PasswordHash);
        Assert.Equal(0, admin.TokenVersion);
    }

    [Fact]
    public async Task Seed_ResetPassword_SetsNewPassword_AndRevokesTokens()
    {
        await using var db = TestDbContextFactory.Create();
        await CreateSut(db).SeedAsync();

        await CreateSut(db, password: "RecoveredPass789", resetPassword: true).SeedAsync();

        var admin = await db.Users.AsNoTracking().SingleAsync();
        Assert.Equal(new FakePasswordHasher().Hash("RecoveredPass789"), admin.PasswordHash);
        Assert.Equal(1, admin.TokenVersion);
    }

    [Fact]
    public async Task Seed_ResetPassword_WithAnotherEmail_ChangesNothing()
    {
        await using var db = TestDbContextFactory.Create();
        await CreateSut(db).SeedAsync();

        await CreateSut(db, email: "someone@example.com", password: "RecoveredPass789", resetPassword: true).SeedAsync();

        var admin = await db.Users.AsNoTracking().SingleAsync();
        Assert.Equal(new FakePasswordHasher().Hash("AdminPass123"), admin.PasswordHash);
        Assert.Equal(0, admin.TokenVersion);
    }

    [Fact]
    public async Task Seed_ResetPassword_TooLong_ChangesNothing()
    {
        await using var db = TestDbContextFactory.Create();
        await CreateSut(db).SeedAsync();

        var tooLong = "Aa1" + new string('x', LoginRequest.MaxPasswordLength);
        await CreateSut(db, password: tooLong, resetPassword: true).SeedAsync();

        Assert.Equal(new FakePasswordHasher().Hash("AdminPass123"), (await db.Users.AsNoTracking().SingleAsync()).PasswordHash);
    }

    [Fact]
    public async Task Seed_SkipsPasswordThatLoginWouldReject()
    {
        await using var db = TestDbContextFactory.Create();
        var tooLong = "Aa1" + new string('x', LoginRequest.MaxPasswordLength);

        await CreateSut(db, password: tooLong).SeedAsync();

        Assert.False(await db.Users.AnyAsync());
    }

    [Theory]
    [InlineData(null, "AdminPass123")]
    [InlineData("admin@example.com", null)]
    [InlineData("", "")]
    public async Task Seed_SkipsWhenCredentialsAreNotConfigured(string? email, string? password)
    {
        await using var db = TestDbContextFactory.Create();

        await CreateSut(db, email, password).SeedAsync();

        Assert.Empty(await db.Users.ToListAsync());
    }

    [Fact]
    public async Task Seed_DoesNotPromoteExistingRegularUser()
    {
        await using var db = TestDbContextFactory.Create();
        db.Users.Add(new User { FullName = "Normal", Email = "admin@example.com", PasswordHash = "x", Role = UserRole.User });
        await db.SaveChangesAsync();

        await CreateSut(db).SeedAsync();

        var user = await db.Users.SingleAsync();
        Assert.Equal(UserRole.User, user.Role);
    }
}
