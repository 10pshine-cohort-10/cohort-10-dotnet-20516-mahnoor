using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.Metadata.Builders;
using TaskManagement.Api.Entities;

namespace TaskManagement.Api.Data.Configurations;

public sealed class ActivityLogConfiguration : IEntityTypeConfiguration<ActivityLog>
{
    public void Configure(EntityTypeBuilder<ActivityLog> builder)
    {
        ArgumentNullException.ThrowIfNull(builder);

        builder.ToTable("ActivityLogs");

        builder.Property(a => a.Action).HasConversion<string>().HasMaxLength(30).IsRequired();
        builder.Property(a => a.Details).HasMaxLength(1000).IsRequired();

        // Audit rows must never lose their links, so no cascading and no client-side FK fix-up.
        builder.HasOne(a => a.TaskItem)
            .WithMany(t => t.Activities)
            .HasForeignKey(a => a.TaskItemId)
            .OnDelete(DeleteBehavior.ClientNoAction);

        builder.HasOne(a => a.User)
            .WithMany()
            .HasForeignKey(a => a.UserId)
            .OnDelete(DeleteBehavior.ClientNoAction);

        // Hide the history of soft-deleted tasks, matching TaskItem's own soft-delete filter
        // (EF Core warns about a required relationship to a filtered entity otherwise).
        builder.HasQueryFilter(a => a.TaskItem != null && !a.TaskItem.IsDeleted);

        // The activity timeline is always read per task, newest first.
        builder.HasIndex(a => new { a.TaskItemId, a.CreatedAt });
    }
}
