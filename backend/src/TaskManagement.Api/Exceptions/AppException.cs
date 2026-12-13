namespace TaskManagement.Api.Exceptions;

/// <summary>
/// Base class for "expected" errors (bad input, missing record, etc.).
/// The global exception handler turns these into a clean HTTP response
/// with the given status code instead of a generic 500.
/// </summary>
public abstract class AppException : Exception
{
    protected AppException(string message, int statusCode, string title)
        : base(message)
    {
        StatusCode = statusCode;
        Title = title;
    }

    public int StatusCode { get; }

    public string Title { get; }
}

public sealed class NotFoundException(string message)
    : AppException(message, StatusCodes.Status404NotFound, "Resource not found");

public sealed class BadRequestException(string message)
    : AppException(message, StatusCodes.Status400BadRequest, "Bad request");

public sealed class ConflictException(string message)
    : AppException(message, StatusCodes.Status409Conflict, "Conflict");

public sealed class UnauthorizedException(string message)
    : AppException(message, StatusCodes.Status401Unauthorized, "Unauthorized");

public sealed class ForbiddenException(string message)
    : AppException(message, StatusCodes.Status403Forbidden, "Forbidden");
