using AspApiFlutter.Data;
using AspApiFlutter.Models;
using AspApiFlutter.Repositories.IRepository;
using AspApiFlutter.Repositories.RestAPI;
using Microsoft.EntityFrameworkCore;

namespace AspApiFlutter.Repositories
{
    public class BrandRepository : IBrandRepository
    {
        private readonly FlutterDataContext _context;

        public BrandRepository(FlutterDataContext context)
        {
            _context = context;
        }

        public async Task<ApiResponse<IEnumerable<BrandModel>>> GetAllAsync()
        {
            var brands = await _context.Brands.ToListAsync();
            return new ApiResponse<IEnumerable<BrandModel>> { Success = true, Data = brands };
        }

        public async Task<ApiResponse<BrandModel>> GetByIdAsync(int id)
        {
            var brand = await _context.Brands.FindAsync(id);
            return brand == null
                ? new ApiResponse<BrandModel> { Success = false, Message = "Không tìm thấy thương hiệu" }
                : new ApiResponse<BrandModel> { Success = true, Data = brand };
        }

        public async Task<ApiResponse<BrandModel>> AddAsync(BrandModel entity)
        {
            _context.Brands.Add(entity);
            await _context.SaveChangesAsync();
            return new ApiResponse<BrandModel> { Success = true, Message = "Thêm thành công", Data = entity };
        }

        public async Task<ApiResponse<BrandModel>> UpdateAsync(int id, BrandModel entity)
        {
            var brand = await _context.Brands.FindAsync(id);
            if (brand == null)
                return new ApiResponse<BrandModel> { Success = false, Message = "Không tìm thấy thương hiệu" };

            brand.Name = entity.Name;
            brand.Description = entity.Description;
            brand.image = entity.image;
            brand.status = entity.status;

            await _context.SaveChangesAsync();
            return new ApiResponse<BrandModel> { Success = true, Message = "Cập nhật thành công", Data = brand };
        }

        public async Task<ApiResponse<bool>> DeleteAsync(int id)
        {
            var brand = await _context.Brands.FindAsync(id);
            if (brand == null)
                return new ApiResponse<bool> { Success = false, Message = "Không tìm thấy thương hiệu" };

            _context.Brands.Remove(brand);
            await _context.SaveChangesAsync();
            return new ApiResponse<bool> { Success = true, Message = "Xóa thành công", Data = true };
        }
        public async Task<ApiResponse<PagedResponse<BrandModel>>> SearchByNameAsync(string name)
        {
            var query = _context.Brands
                .Where(b => b.Name.ToLower().Contains(name.ToLower()));

            var totalCount = await query.CountAsync();
            var pageNow = 1; // nếu cần hỗ trợ phân trang sau thì nhận từ controller
            var pageSize = totalCount; // trả hết nếu không truyền

            var brands = await query
                .Skip((pageNow - 1) * pageSize)
                .Take(pageSize)
                .ToListAsync();

            return new ApiResponse<PagedResponse<BrandModel>>
            {
                Success = true,
                Data = new PagedResponse<BrandModel>
                {
                    Data = brands,
                    PageNow = pageNow,
                    PageSize = pageSize,
                    TotalCount = totalCount,
                    TotalPage = 1
                }
            };
        }


        public async Task<ApiResponse<PagedResponse<BrandModel>>> GetPageAsync(int pageNow, int pageSize)
        {
            var totalCount = await _context.Brands.CountAsync();
            var totalPage = (int)Math.Ceiling((double)totalCount / pageSize);
            var brands = await _context.Brands
                .Skip((pageNow - 1) * pageSize)
                .Take(pageSize)
                .ToListAsync();

            return new ApiResponse<PagedResponse<BrandModel>>
            {
                Success = true,
                Data = new PagedResponse<BrandModel>
                {
                    Data = brands,
                    PageNow = pageNow,
                    PageSize = pageSize,
                    TotalPage = totalPage,
                    TotalCount = totalCount
                }
            };
        }
    }
}
