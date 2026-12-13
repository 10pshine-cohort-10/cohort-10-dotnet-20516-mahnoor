using Microsoft.EntityFrameworkCore;
using TaskManagement.Api.Entities;
using TaskManagement.Tests.TestHelpers;

namespace TaskManagement.Tests.Data;

public class AppDbContextTests
{
    private static User NewUser(string email = "ali@example.com") => new()
    {
        FullName = "Ali Khan",
        Email = email,
        PasswordHash = "hash",
    };

    [Fact]
    public async Task Remove_PerformsSoftDelete_RowStillExistsButIsHidden()
    {
        var dbName = Guid.NewGuid().ToString();
        await using (var db = TestDbContextFactory.Create(dbName))
        {
            db.Users.Add(NewUser());
            await db.SaveChangesAsync();

            var user = await db.Users.SingleAsync();
            db.Users.Remove(user);
            await db.SaveChangesAsync();
        }

        await using (var db = TestDbContextFactory.Create(dbName))
        {
            Assert.Empty(await db.Users.ToListAsync());

            var deleted = await db.Users.IgnoreQueryFilters().SingleAsync();
            Assert.True(deleted.IsDeleted);
            Assert.NotNull(deleted.DeletedAt);
        }
    }

    [Fact]
    public async Task SaveChanges_SetsCreatedAt_OnInsert_AndUpdatedAt_OnModify()
    {
        await using var db = TestDbContextFactory.Create();
        var user = NewUser();
        db.Users.Add(user);
        await db.SaveChangesAsync();

        Assert.NotEqual(default, user.CreatedAt);
        Assert.Null(user.UpdatedAt);

        user.FullName = "Ali Raza";
        await db.SaveChangesAsync();

        Assert.NotNull(user.UpdatedAt);
    }

    [Fact]
    public async Task SoftDeletedTask_IsExcludedFromQueries()
    {
        await using var db = TestDbContextFactory.Create();
        var user = NewUser();
        db.Users.Add(user);
        await db.SaveChangesAsync();

        db.Tasks.AddRange(
            new TaskItem { Title = "Keep me", CreatedByUserId = user.Id },
            new TaskItem { Title = "Delete me", CreatedByUserId = user.Id });
        await db.SaveChangesAsync();

        db.Tasks.Remove(await db.Tasks.SingleAsync(t => t.Title == "Delete me"));
        await db.SaveChangesAsync();

        var titles = await db.Tasks.Select(t => t.Title).ToListAsync();
        Assert.Equal(["Keep me"], titles);
        Assert.Equal(2, await db.Tasks.IgnoreQueryFilters().CountAsync());
    }

    [Fact]
    public async Task TaskWithSoftDeletedCreator_StaysVisible_WhenCreatorIsIncluded()
    {
        await using var db = TestDbContextFactory.Create();
        var creator = NewUser();
        db.Users.Add(creator);
        await db.SaveChangesAsync();
        db.Tasks.Add(new TaskItem { Title = "Orphaned task", CreatedByUserId = creator.Id });
        await db.SaveChangesAsync();

        db.Users.Remove(creator);
        await db.SaveChangesAsync();
        db.ChangeTracker.Clear();

        var task = await db.Tasks.Include(t => t.CreatedByUser).SingleAsync();

        Assert.Equal("Orphaned task", task.Title);
        Assert.Null(task.CreatedByUser);
    }
}
