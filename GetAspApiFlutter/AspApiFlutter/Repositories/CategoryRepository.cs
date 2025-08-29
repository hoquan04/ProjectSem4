using AspApiFlutter.Data;
using AspApiFlutter.Models;
using AspApiFlutter.Repositories.IRepository;
using AspApiFlutter.Repositories.RestAPI;
using Microsoft.EntityFrameworkCore;

namespace AspApiFlutter.Repositories
{
    public class CategoryRepository : ICategoryRepository
    {
        private readonly FlutterDataContext _context;

        public CategoryRepository(FlutterDataContext context)
        {
            _context = context;
        }

        public async Task<ApiResponse<IEnumerable<CategoryModel>>> GetAllAsync()
        {
            var categories = await _context.Categories.ToListAsync();
            return new ApiResponse<IEnumerable<CategoryModel>> { Success = true, Data = categories };
        }

        public async Task<ApiResponse<CategoryModel>> GetByIdAsync(int id)
        {
            var category = await _context.Categories.FindAsync(id);
            return category == null
                ? new ApiResponse<CategoryModel> { Success = false, Message = "Không tìm thấy danh mục" }
                : new ApiResponse<CategoryModel> { Success = true, Data = category };
        }

        public async Task<ApiResponse<CategoryModel>> AddAsync(CategoryModel entity)
        {
            _context.Categories.Add(entity);
            await _context.SaveChangesAsync();
            return new ApiResponse<CategoryModel> { Success = true, Message = "Thêm thành công", Data = entity };
        }

        public async Task<ApiResponse<CategoryModel>> UpdateAsync(int id, CategoryModel entity)
        {
            var category = await _context.Categories.FindAsync(id);
            if (category == null)
                return new ApiResponse<CategoryModel> { Success = false, Message = "Không tìm thấy danh mục" };

            category.Title = entity.Title;
            category.image = entity.image;
            category.Status = entity.Status;

            await _context.SaveChangesAsync();
            return new ApiResponse<CategoryModel> { Success = true, Message = "Cập nhật thành công", Data = category };
        }

        public async Task<ApiResponse<bool>> DeleteAsync(int id)
        {
            var category = await _context.Categories.FindAsync(id);
            if (category == null)
                return new ApiResponse<bool> { Success = false, Message = "Không tìm thấy danh mục" };

            _context.Categories.Remove(category);
            await _context.SaveChangesAsync();
            return new ApiResponse<bool> { Success = true, Message = "Xóa thành công", Data = true };
        }
        public async Task<ApiResponse<PagedResponse<CategoryModel>>> SearchAsync(string? keyword, int pageNow, int pageSize)
        {
            var query = _context.Categories.AsQueryable();

            if (!string.IsNullOrWhiteSpace(keyword))
            {
                query = query.Where(c => c.Title.Contains(keyword));
            }

            var totalCount = await query.CountAsync();
            var totalPage = (int)Math.Ceiling((double)totalCount / pageSize);

            var items = await query
                .Skip((pageNow - 1) * pageSize)
                .Take(pageSize)
                .ToListAsync();

            return new ApiResponse<PagedResponse<CategoryModel>>
            {
                Success = true,
                Data = new PagedResponse<CategoryModel>
                {
                    Data = items,
                    PageNow = pageNow,
                    PageSize = pageSize,
                    TotalCount = totalCount,
                    TotalPage = totalPage
                }
            };
        }

        public async Task<ApiResponse<PagedResponse<CategoryModel>>> GetPageAsync(int pageNow, int pageSize)
        {
            var totalCount = await _context.Categories.CountAsync();
            var totalPage = (int)Math.Ceiling((double)totalCount / pageSize);
            var categories = await _context.Categories
                .Skip((pageNow - 1) * pageSize)
                .Take(pageSize)
                .ToListAsync();

            return new ApiResponse<PagedResponse<CategoryModel>>
            {
                Success = true,
                Data = new PagedResponse<CategoryModel>
                {
                    Data = categories,
                    PageNow = pageNow,
                    PageSize = pageSize,
                    TotalPage = totalPage,
                    TotalCount = totalCount
                }
            };
        }
    }
}
