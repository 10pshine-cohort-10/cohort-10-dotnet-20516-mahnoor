using System.Globalization;
using System.Security.Claims;
using Microsoft.EntityFrameworkCore;
using TaskManagement.Api.Data;
using TaskManagement.Api.Services;

namespace TaskManagement.Api.Security;

/// <summary>
/// Runs after a JWT's signature and lifetime have been validated and checks it against the database:
/// the user must still exist (not soft-deleted), the token version must be current (not revoked by a
/// password change), and the role must still match. Stateless JWTs alone cannot do this.
/// </summary>
public static class TokenRevocationValidator
{
    public static async Task<bool> IsTokenStillValidAsync(
        ClaimsPrincipal principal,
        AppDbContext db,
        CancellationToken cancellationToken = default)
    {
        ArgumentNullException.ThrowIfNull(principal);
        ArgumentNullException.ThrowIfNull(db);

        if (!int.TryParse(principal.FindFirstValue(AuthClaimTypes.UserId), NumberStyles.Integer, CultureInfo.InvariantCulture, out var userId)
            || !int.TryParse(principal.FindFirstValue(AuthClaimTypes.TokenVersion), NumberStyles.Integer, CultureInfo.InvariantCulture, out var tokenVersion))
        {
            return false;
        }

        var user = await db.Users
            .AsNoTracking()
            .Where(u => u.Id == userId)
            .Select(u => new { u.TokenVersion, u.Role })
            .SingleOrDefaultAsync(cancellationToken);

        return user is not null
            && user.TokenVersion == tokenVersion
            && string.Equals(user.Role.ToString(), principal.FindFirstValue(AuthClaimTypes.Role), StringComparison.Ordinal);
    }
}
