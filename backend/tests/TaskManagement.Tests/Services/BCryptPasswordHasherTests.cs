using TaskManagement.Api.Services;

namespace TaskManagement.Tests.Services;

public class BCryptPasswordHasherTests
{
    private readonly BCryptPasswordHasher _sut = new();

    [Fact]
    public void Hash_ThenVerify_RoundTrips_AndHashIsSalted()
    {
        var hash1 = _sut.Hash("Password123");
        var hash2 = _sut.Hash("Password123");

        Assert.True(_sut.Verify("Password123", hash1));
        Assert.False(_sut.Verify("Password124", hash1));
        Assert.NotEqual(hash1, hash2);
    }

    [Fact]
    public void LongMultiBytePasswordsDifferingOnlyAtTheEnd_AreNotTreatedAsEqual()
    {
        // 60 x 'é' = 120 UTF-8 bytes, well past plain BCrypt's 72-byte limit.
        var basePassword = new string('é', 60);
        var hash = _sut.Hash(basePassword + "A1");

        Assert.False(_sut.Verify(basePassword + "B1", hash));
    }

    [Theory]
    [InlineData("", "hash")]
    [InlineData("Password123", "")]
    public void Verify_WithEmptyInput_ReturnsFalse(string password, string hash)
    {
        Assert.False(_sut.Verify(password, hash));
    }
}
