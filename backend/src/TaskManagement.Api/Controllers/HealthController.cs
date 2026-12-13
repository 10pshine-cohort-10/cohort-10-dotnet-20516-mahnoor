using Microsoft.AspNetCore.Mvc;

namespace TaskManagement.Api.Controllers;

/// <summary>Simple endpoint to check that the API is up and running.</summary>
[ApiController]
[Route("api/[controller]")]
public sealed class HealthController : ControllerBase
{
    [HttpGet]
    [ProducesResponseType(StatusCodes.Status200OK)]
    public IActionResult Get() => Ok(new { status = "Healthy", timeUtc = DateTime.UtcNow });
}
