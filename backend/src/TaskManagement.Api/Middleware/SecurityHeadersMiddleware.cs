namespace TaskManagement.Api.Middleware;

/// <summary>
/// Adds defensive HTTP response headers (OWASP Secure Headers recommendations) to every API response.
/// The interactive API explorer (/scalar, Development only) is excluded from the strict CSP because it
/// needs to load its own scripts and styles.
/// </summary>
public sealed class SecurityHeadersMiddleware
{
    private readonly RequestDelegate _next;

    public SecurityHeadersMiddleware(RequestDelegate next)
    {
        _next = next ?? throw new ArgumentNullException(nameof(next));
    }

    public Task InvokeAsync(HttpContext context)
    {
        ArgumentNullException.ThrowIfNull(context);

        context.Response.OnStarting(() =>
        {
            var headers = context.Response.Headers;
            headers.XContentTypeOptions = "nosniff";
            headers.XFrameOptions = "DENY";
            headers["Referrer-Policy"] = "no-referrer";
            headers["Permissions-Policy"] = "camera=(), microphone=(), geolocation=()";
            headers["Cross-Origin-Opener-Policy"] = "same-origin";

            if (!IsApiExplorer(context.Request.Path))
            {
                // The API only returns JSON: nothing may be loaded, framed or executed from its responses.
                headers.ContentSecurityPolicy = "default-src 'none'; frame-ancestors 'none'";
                headers.CacheControl = "no-store";
            }

            headers.Remove("X-Powered-By");
            return Task.CompletedTask;
        });

        return _next(context);
    }

    private static bool IsApiExplorer(PathString path) =>
        path.StartsWithSegments("/scalar", StringComparison.OrdinalIgnoreCase)
        || path.StartsWithSegments("/openapi", StringComparison.OrdinalIgnoreCase);
}
