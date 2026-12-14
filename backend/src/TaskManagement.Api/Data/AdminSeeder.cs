using Microsoft.EntityFrameworkCore;
using Microsoft.Extensions.Options;
using TaskManagement.Api.Entities;
using TaskManagement.Api.Options;
using TaskManagement.Api.Services;

namespace TaskManagement.Api.Data;

/// <summary>
/// Creates the single default Admin account if no active admin exists yet.
/// Every other account is created through /api/auth/register and always gets the "User" role.
/// </summary>
public sealed class AdminSeeder
{
    private readonly AppDbContext _db;
    private readonly IPasswordHasher _passwordHasher;
    private readonly AdminSeedOptions _options;
    private readonly ILogger<AdminSeeder> _logger;

    public AdminSeeder(
        AppDbContext db,
        IPasswordHasher passwordHasher,
        IOptions<AdminSeedOptions> options,
        ILogger<AdminSeeder> logger)
    {
        ArgumentNullException.ThrowIfNull(options);
        _db = db ?? throw new ArgumentNullException(nameof(db));
        _passwordHasher = passwordHasher ?? throw new ArgumentNullException(nameof(passwordHasher));
        _options = options.Value ?? throw new ArgumentNullException(nameof(options));
        _logger = logger ?? throw new ArgumentNullException(nameof(logger));
    }

    public async Task SeedAsync(CancellationToken cancellationToken = default)
    {
        if (await _db.Users.AnyAsync(u => u.Role == UserRole.Admin, cancellationToken))
        {
            return;
        }

        if (string.IsNullOrWhiteSpace(_options.Email) || string.IsNullOrWhiteSpace(_options.Password))
        {
            _logger.LogWarning(
                "No admin account exists and AdminSeed:Email / AdminSeed:Password are not configured. Skipping admin seeding.");
            return;
        }

        var email = AuthService.NormalizeEmail(_options.Email);

        if (await _db.Users.AnyAsync(u => u.Email == email, cancellationToken))
        {
            _logger.LogWarning("Cannot seed admin: a non-admin user already uses the configured admin email.");
            return;
        }

        _db.Users.Add(new User
        {
            FullName = _options.FullName,
            Email = email,
            PasswordHash = _passwordHasher.Hash(_options.Password),
            Role = UserRole.Admin,
        });

        await _db.SaveChangesAsync(cancellationToken);
        _logger.LogInformation("Default admin account created");
    }
}
