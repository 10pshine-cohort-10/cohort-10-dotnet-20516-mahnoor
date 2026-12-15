using System.Net.Http.Headers;
using System.Net.Http.Json;
using System.Text.Json;
using System.Text.Json.Serialization;
using TaskManagement.Api.DTOs.Auth;

namespace TaskManagement.Tests.Integration;

/// <summary>Helpers for signing in as a fresh user or as the seeded admin.</summary>
internal static class ApiClient
{
    public static readonly JsonSerializerOptions Json = new(JsonSerializerDefaults.Web)
    {
        Converters = { new JsonStringEnumConverter() },
    };

    public static async Task<(HttpClient Client, AuthResponse Auth)> NewUserAsync(ApiFactory factory, string password = "Password123")
    {
        ArgumentNullException.ThrowIfNull(factory);
        var client = factory.CreateClient();
        var email = $"user-{Guid.NewGuid():N}@example.com";

        var register = await client.PostAsJsonAsync("/api/auth/register", new RegisterRequest
        {
            FullName = "Integration User",
            Email = email,
            Password = password,
        });
        register.EnsureSuccessStatusCode();

        return await LogInAsync(client, email, password);
    }

    public static Task<(HttpClient Client, AuthResponse Auth)> AdminAsync(ApiFactory factory)
    {
        ArgumentNullException.ThrowIfNull(factory);
        return LogInAsync(factory.CreateClient(), ApiFactory.AdminEmail, ApiFactory.AdminPassword);
    }

    private static async Task<(HttpClient Client, AuthResponse Auth)> LogInAsync(HttpClient client, string email, string password)
    {
        var login = await client.PostAsJsonAsync("/api/auth/login", new LoginRequest { Email = email, Password = password });
        login.EnsureSuccessStatusCode();
        var auth = await login.Content.ReadFromJsonAsync<AuthResponse>(Json)
            ?? throw new InvalidOperationException("Login returned no body.");

        client.DefaultRequestHeaders.Authorization = new AuthenticationHeaderValue("Bearer", auth.Token);
        return (client, auth);
    }
}
