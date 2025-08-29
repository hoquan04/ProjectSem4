using AspApiFlutter.Models;
using Microsoft.AspNetCore.Identity.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore;

namespace AspApiFlutter.Data
{
    public class FlutterDataContext : IdentityDbContext<ApplicationUser>
    {
        public FlutterDataContext(DbContextOptions<FlutterDataContext> options) : base(options)
        {
        }

        #region DbSets
        public DbSet<ProductModel> Products { get; set; }
        public DbSet<CategoryModel> Categories { get; set; }
        public DbSet<BrandModel> Brands { get; set; }
        public DbSet<OrderModel> Orders { get; set; }
        public DbSet<OrderDetailModel> OrderDetails { get; set; }
        #endregion

        protected override void OnModelCreating(ModelBuilder modelBuilder)
        {
            base.OnModelCreating(modelBuilder);

            modelBuilder.Entity<OrderModel>()
                .HasKey(o => o.Id);

            modelBuilder.Entity<OrderDetailModel>()
                .HasKey(od => od.Id);

            modelBuilder.Entity<OrderDetailModel>()
                .HasOne(od => od.Product)
                .WithMany()
                .HasForeignKey(od => od.ProductId)
                .OnDelete(DeleteBehavior.Restrict);

            // Đổi tên bảng nếu cần
            modelBuilder.Entity<OrderModel>().ToTable("Orders");
            modelBuilder.Entity<OrderDetailModel>().ToTable("OrderDetails");
        }

    }
}
