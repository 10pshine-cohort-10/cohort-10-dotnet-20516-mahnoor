using Microsoft.EntityFrameworkCore;
using TaskManagement.Api.Data.Configurations;
using TaskManagement.Api.Entities;

namespace TaskManagement.Tests.Data;

public class EntityConfigurationTests
{
    [Fact]
    public void Configurations_ThrowOnNullBuilder()
    {
        Assert.Throws<ArgumentNullException>(() => new UserConfiguration().Configure(null!));
        Assert.Throws<ArgumentNullException>(() => new TaskItemConfiguration().Configure(null!));
        Assert.Throws<ArgumentNullException>(() => new CategoryConfiguration().Configure(null!));
    }

    [Fact]
    public void TaskCreatorRelationship_IsOptional_SoSoftDeletedCreatorsDoNotHideTasks()
    {
        using var db = TestHelpers.TestDbContextFactory.Create();
        var foreignKey = db.Model.FindEntityType(typeof(TaskItem))!
            .GetForeignKeys()
            .Single(fk => fk.Properties.Single().Name == nameof(TaskItem.CreatedByUserId));

        Assert.False(foreignKey.IsRequired);
        Assert.Equal(DeleteBehavior.ClientNoAction, foreignKey.DeleteBehavior);
    }
}
