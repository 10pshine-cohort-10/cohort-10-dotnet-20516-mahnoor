using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.Metadata.Builders;
using TaskManagement.Api.Entities;

namespace TaskManagement.Api.Data.Configurations;

public sealed class CategoryConfiguration : IEntityTypeConfiguration<Category>
{
    private static readonly DateTime SeedDate = new(2026, 1, 1, 0, 0, 0, DateTimeKind.Utc);

    public void Configure(EntityTypeBuilder<Category> builder)
    {
        ArgumentNullException.ThrowIfNull(builder);

        builder.ToTable("Categories");

        builder.Property(c => c.Name).HasMaxLength(100).IsRequired();
        builder.Property(c => c.Description).HasMaxLength(500);

        builder.HasIndex(c => c.Name).IsUnique().HasFilter("[IsDeleted] = 0");

        // Default categories, inserted by the migration.
        builder.HasData(
            new Category { Id = 1, Name = "Work", Description = "Work related tasks", CreatedAt = SeedDate },
            new Category { Id = 2, Name = "Personal", Description = "Personal tasks", CreatedAt = SeedDate },
            new Category { Id = 3, Name = "Study", Description = "Learning and study tasks", CreatedAt = SeedDate });
    }
}
