using Microsoft.AspNetCore.Hosting;
using Microsoft.AspNetCore.Mvc.Testing;
using Microsoft.AspNetCore.TestHost;
using Microsoft.EntityFrameworkCore;
using Microsoft.Extensions.DependencyInjection;
using TaskManagement.Api.Data;

namespace TaskManagement.Tests.Integration;

/// <summary>
/// Boots the real API in memory (full middleware pipeline, auth, validation, exception handling)
/// and swaps SQL Server for an isolated in-memory database.
/// </summary>
public sealed class ApiFactory : WebApplicationFactory<Program>
{
    public const string AdminEmail = "admin@integration.test";
    public const string AdminPassword = "AdminPass123";

    private readonly string _databaseName = $"integration-{Guid.NewGuid()}";

    protected override void ConfigureWebHost(IWebHostBuilder builder)
    {
        ArgumentNullException.ThrowIfNull(builder);

        builder.UseEnvironment("Testing");
        builder.UseSetting("Jwt:Key", "integration-test-signing-key-0123456789abcdef");
        builder.UseSetting("AdminSeed:Email", AdminEmail);
        builder.UseSetting("AdminSeed:Password", AdminPassword);
        builder.UseSetting("UseHttpsRedirection", "false");
        // All test requests share one client address; raise the limit so the suite is not throttled.
        builder.UseSetting("RateLimiting:Auth:PermitLimit", "1000");

        builder.ConfigureTestServices(services =>
        {
            // Remove every EF Core registration for AppDbContext (SQL Server) ...
            var efDescriptors = services
                .Where(d => d.ServiceType == typeof(AppDbContext)
                         || (d.ServiceType.IsGenericType && d.ServiceType.GenericTypeArguments.Contains(typeof(AppDbContext))))
                .ToList();
            foreach (var descriptor in efDescriptors)
            {
                services.Remove(descriptor);
            }

            // ... and register an in-memory database instead.
            services.AddDbContext<AppDbContext>(options => options.UseInMemoryDatabase(_databaseName));
        });
    }
}

/// <summary>One shared API instance for all integration tests (Serilog's static logger allows only one host).</summary>
[CollectionDefinition(Name)]
public sealed class ApiTestGroup : ICollectionFixture<ApiFactory>
{
    public const string Name = "Api";
}
