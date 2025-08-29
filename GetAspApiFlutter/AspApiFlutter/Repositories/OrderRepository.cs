using AspApiFlutter.Data;
using AspApiFlutter.Models;
using AspApiFlutter.Models.DTOModel;
using AspApiFlutter.Repositories.IRepository;
using Microsoft.EntityFrameworkCore;
using AspApiFlutter.Repositories.RestAPI;
namespace AspApiFlutter.Repositories
{
    public class OrderRepository : IOrderRepository
    {
        private readonly FlutterDataContext _context;

        public OrderRepository(FlutterDataContext context)
        {
            _context = context;
        }

        public async Task<ApiResponse<OrderModel>> AddAsync(OrderModel entity)
        {
            try
            {
                // Kiểm tra sản phẩm trong đơn hàng
                foreach (var detail in entity.OrderDetails)
                {
                    var product = await _context.Products.FindAsync(detail.ProductId);
                    if (product == null)
                    {
                        return new ApiResponse<OrderModel>
                        {
                            Success = false,
                            Message = $"Sản phẩm ID {detail.ProductId} không tồn tại"
                        };
                    }
                }

                // Tạo mã đơn hàng và ngày tạo
                entity.OrderCode = Guid.NewGuid().ToString();
                entity.CreatedDate = DateTime.UtcNow;

                _context.Orders.Add(entity);
                await _context.SaveChangesAsync();

                return new ApiResponse<OrderModel>
                {
                    Success = true,
                    Data = entity,
                    Message = "Đã thêm đơn hàng thành công"
                };
            }
            catch (Exception ex)
            {
                return new ApiResponse<OrderModel>
                {
                    Success = false,
                    Message = $"Lỗi: {ex.Message}"
                };
            }
        }

        public async Task<ApiResponse<bool>> DeleteAsync(int id)
        {
            var order = await _context.Orders.FindAsync(id);
            if (order == null)
                return new ApiResponse<bool> { Success = false, Message = "Không tìm thấy đơn hàng" };

            _context.Orders.Remove(order);
            await _context.SaveChangesAsync();
            return new ApiResponse<bool> { Success = true, Message = "Xóa thành công", Data = true };
        }

        public async Task<ApiResponse<IEnumerable<OrderModel>>> GetAllAsync()
        {
            var orders = await _context.Orders
                .Include(o => o.OrderDetails)
                .ThenInclude(od => od.Product)
                .ToListAsync();

            return new ApiResponse<IEnumerable<OrderModel>> { Success = true, Data = orders };
        }

        public async Task<ApiResponse<OrderModel>> GetByIdAsync(int id)
        {
            var order = await _context.Orders
                .Include(o => o.OrderDetails)
                .ThenInclude(od => od.Product)
                .FirstOrDefaultAsync(o => o.Id == id);

            if (order == null)
                return new ApiResponse<OrderModel> { Success = false, Message = "Không tìm thấy đơn hàng" };

            return new ApiResponse<OrderModel> { Success = true, Data = order };
        }

        public async Task<ApiResponse<PagedResponse<OrderModel>>> GetPageAsync(int pageNow, int pageSize)
        {
            var totalCount = await _context.Orders.CountAsync();
            var totalPage = (int)Math.Ceiling((double)totalCount / pageSize);

            var orders = await _context.Orders
                .Include(o => o.OrderDetails)
                .ThenInclude(od => od.Product)
                .OrderByDescending(o => o.CreatedDate)
                .Skip((pageNow - 1) * pageSize)
                .Take(pageSize)
                .ToListAsync();

            return new ApiResponse<PagedResponse<OrderModel>>
            {
                Success = true,
                Data = new PagedResponse<OrderModel>
                {
                    Data = orders,
                    PageNow = pageNow,
                    PageSize = pageSize,
                    TotalPage = totalPage,
                    TotalCount = totalCount
                }
            };
        }

        public async Task<ApiResponse<PagedResponse<OrderModel>>> SearchAsync(string keyword, int pageNow, int pageSize)
        {
            var query = _context.Orders
                .Include(o => o.OrderDetails)
                .Where(o =>
                    o.UserName.Contains(keyword) ||
                    o.FirstName.Contains(keyword) ||
                    o.LastName.Contains(keyword)
                );

            var totalCount = await query.CountAsync();
            var totalPage = (int)Math.Ceiling((double)totalCount / pageSize);

            var orders = await query
                .OrderByDescending(o => o.CreatedDate)
                .Skip((pageNow - 1) * pageSize)
                .Take(pageSize)
                .ToListAsync();

            return new ApiResponse<PagedResponse<OrderModel>>
            {
                Success = true,
                Data = new PagedResponse<OrderModel>
                {
                    Data = orders,
                    PageNow = pageNow,
                    PageSize = pageSize,
                    TotalPage = totalPage,
                    TotalCount = totalCount
                }
            };
        }

        public async Task<ApiResponse<OrderModel>> UpdateAsync(int id, OrderModel entity)
        {
            var order = await _context.Orders.FindAsync(id);
            if (order == null)
                return new ApiResponse<OrderModel> { Success = false, Message = "Không tìm thấy đơn hàng" };

            order.Status = entity.Status;
            order.FirstName = entity.FirstName;
            order.LastName = entity.LastName;
            order.UserName = entity.UserName;

            await _context.SaveChangesAsync();

            return new ApiResponse<OrderModel> { Success = true, Message = "Đã cập nhật đơn hàng", Data = order };
        }
    }
}
