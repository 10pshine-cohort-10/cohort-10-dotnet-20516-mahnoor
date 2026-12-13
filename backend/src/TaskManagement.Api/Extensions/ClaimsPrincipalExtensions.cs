using System.Globalization;
using System.Security.Claims;
using TaskManagement.Api.Exceptions;
using TaskManagement.Api.Services;

namespace TaskManagement.Api.Extensions;

public static class ClaimsPrincipalExtensions
{
    /// <summary>Reads the logged-in user's id from the JWT "sub" claim.</summary>
    public static int GetUserId(this ClaimsPrincipal principal)
    {
        ArgumentNullException.ThrowIfNull(principal);

        var value = principal.FindFirstValue(AuthClaimTypes.UserId);
        if (!int.TryParse(value, NumberStyles.Integer, CultureInfo.InvariantCulture, out var userId))
        {
            throw new UnauthorizedException("The access token does not contain a valid user id.");
        }

        return userId;
    }
}
