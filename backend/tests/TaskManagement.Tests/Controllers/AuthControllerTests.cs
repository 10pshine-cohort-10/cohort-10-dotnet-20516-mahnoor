using Microsoft.AspNetCore.Http;
using Microsoft.AspNetCore.Mvc;
using Moq;
using TaskManagement.Api.Controllers;
using TaskManagement.Api.DTOs.Auth;
using TaskManagement.Api.DTOs.Users;
using TaskManagement.Api.Services;

namespace TaskManagement.Tests.Controllers;

public class AuthControllerTests
{
    private static readonly AuthResponse SampleResponse =
        new("token", DateTime.UtcNow.AddHours(1), new UserDto(1, "Sara", "sara@example.com", "User", DateTime.UtcNow));

    [Fact]
    public async Task Register_Returns201_WithAuthResponse()
    {
        var service = new Mock<IAuthService>();
        service.Setup(s => s.RegisterAsync(It.IsAny<RegisterRequest>(), It.IsAny<CancellationToken>()))
            .ReturnsAsync(SampleResponse);
        var controller = new AuthController(service.Object);

        var result = await controller.Register(new RegisterRequest(), CancellationToken.None);

        var objectResult = Assert.IsType<ObjectResult>(result.Result);
        Assert.Equal(StatusCodes.Status201Created, objectResult.StatusCode);
        Assert.Same(SampleResponse, objectResult.Value);
    }

    [Fact]
    public async Task Login_Returns200_WithAuthResponse()
    {
        var service = new Mock<IAuthService>();
        service.Setup(s => s.LoginAsync(It.IsAny<LoginRequest>(), It.IsAny<CancellationToken>()))
            .ReturnsAsync(SampleResponse);
        var controller = new AuthController(service.Object);

        var result = await controller.Login(new LoginRequest(), CancellationToken.None);

        var ok = Assert.IsType<OkObjectResult>(result.Result);
        Assert.Same(SampleResponse, ok.Value);
    }

    [Fact]
    public void Constructor_NullService_Throws()
    {
        Assert.Throws<ArgumentNullException>(() => new AuthController(null!));
    }
}
