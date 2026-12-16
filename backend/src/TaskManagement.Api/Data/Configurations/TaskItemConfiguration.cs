using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.Metadata.Builders;
using TaskManagement.Api.Entities;

namespace TaskManagement.Api.Data.Configurations;

public sealed class TaskItemConfiguration : IEntityTypeConfiguration<TaskItem>
{
    public void Configure(EntityTypeBuilder<TaskItem> builder)
    {
        ArgumentNullException.ThrowIfNull(builder);

        builder.ToTable("Tasks");

        builder.Property(t => t.Title).HasMaxLength(200).IsRequired();
        builder.Property(t => t.Description).HasMaxLength(2000);
        builder.Property(t => t.Status).HasConversion<string>().HasMaxLength(20).IsRequired();
        builder.Property(t => t.Priority).HasConversion<string>().HasMaxLength(20).IsRequired();

        // Permission checks and the activity timeline depend on these values. As concurrency tokens,
        // a save only succeeds if they still hold the values that were checked: a status change that
        // races a reassignment, or two status changes at once, give a conflict instead of a write
        // based on stale state.
        builder.Property(t => t.Status).IsConcurrencyToken();
        builder.Property(t => t.AssignedToUserId).IsConcurrencyToken();
        builder.Property(t => t.CreatedByUserId).IsConcurrencyToken();

        // ClientNoAction: rows are only ever soft-deleted, so neither the database (NO ACTION) nor
        // EF Core's change tracker may touch a task's foreign keys when a related user/category is
        // "deleted". (With Restrict/ClientSetNull, EF nulls the FKs of tracked tasks before our
        // soft-delete conversion runs, silently losing who created / was assigned the task.)
        builder.HasOne(t => t.Category)
            .WithMany(c => c.Tasks)
            .HasForeignKey(t => t.CategoryId)
            .OnDelete(DeleteBehavior.ClientNoAction);

        builder.HasOne(t => t.AssignedToUser)
            .WithMany(u => u.AssignedTasks)
            .HasForeignKey(t => t.AssignedToUserId)
            .OnDelete(DeleteBehavior.ClientNoAction);

        builder.HasOne(t => t.CreatedByUser)
            .WithMany(u => u.CreatedTasks)
            .HasForeignKey(t => t.CreatedByUserId)
            .OnDelete(DeleteBehavior.ClientNoAction);

        builder.HasIndex(t => t.AssignedToUserId);
        builder.HasIndex(t => t.CreatedByUserId);
        builder.HasIndex(t => t.Status);
        builder.HasIndex(t => t.DueDate);
    }
}
