using System.Text.Json;
using Microsoft.AspNetCore.Http;
using Microsoft.Extensions.DependencyInjection;
using Microsoft.Extensions.Logging.Abstractions;
using TaskManagement.Api.Exceptions;
using TaskManagement.Api.Middleware;

namespace TaskManagement.Tests.Middleware;

public class GlobalExceptionHandlerTests
{
    private static (GlobalExceptionHandler Handler, DefaultHttpContext Context) CreateSut()
    {
        var services = new ServiceCollection();
        services.AddLogging();
        services.AddProblemDetails();
        var provider = services.BuildServiceProvider();

        var context = new DefaultHttpContext { RequestServices = provider };
        context.Request.Path = "/api/test";
        context.Response.Body = new MemoryStream();

        var handler = new GlobalExceptionHandler(
            NullLogger<GlobalExceptionHandler>.Instance,
            provider.GetRequiredService<IProblemDetailsService>());

        return (handler, context);
    }

    private static async Task<JsonElement> ReadBodyAsync(HttpContext context)
    {
        context.Response.Body.Position = 0;
        return await JsonSerializer.DeserializeAsync<JsonElement>(context.Response.Body);
    }

    [Fact]
    public async Task AppException_IsMappedToItsStatusCode_WithMessageInDetail()
    {
        var (handler, context) = CreateSut();

        var handled = await handler.TryHandleAsync(context, new NotFoundException("Task 5 was not found."), CancellationToken.None);

        Assert.True(handled);
        Assert.Equal(StatusCodes.Status404NotFound, context.Response.StatusCode);
        var body = await ReadBodyAsync(context);
        Assert.Equal("Task 5 was not found.", body.GetProperty("detail").GetString());
    }

    [Fact]
    public async Task UnknownException_Returns500_WithoutLeakingInternalMessage()
    {
        var (handler, context) = CreateSut();

        var handled = await handler.TryHandleAsync(context, new InvalidOperationException("db password is xyz"), CancellationToken.None);

        Assert.True(handled);
        Assert.Equal(StatusCodes.Status500InternalServerError, context.Response.StatusCode);
        var body = await ReadBodyAsync(context);
        Assert.DoesNotContain("xyz", body.GetRawText());
        Assert.True(body.TryGetProperty("traceId", out _));
    }

    [Fact]
    public async Task ClientNotAcceptingJson_StillGetsMappedStatusCode_AndHandlerReturnsTrue()
    {
        var (handler, context) = CreateSut();
        context.Request.Headers.Accept = "text/plain";

        var handled = await handler.TryHandleAsync(context, new NotFoundException("missing"), CancellationToken.None);

        Assert.True(handled);
        Assert.Equal(StatusCodes.Status404NotFound, context.Response.StatusCode);
        var body = await ReadBodyAsync(context);
        Assert.Equal("missing", body.GetProperty("detail").GetString());
    }

    [Fact]
    public void Constructor_NullLogger_Throws()
    {
        var services = new ServiceCollection().AddLogging().AddProblemDetails().BuildServiceProvider();
        Assert.Throws<ArgumentNullException>(() => new GlobalExceptionHandler(
            null!,
            services.GetRequiredService<IProblemDetailsService>()));
    }
}
