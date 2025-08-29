using AspApiFlutter.Models;
using AspApiFlutter.Repositories.RestAPI;
namespace AspApiFlutter.Repositories.IRepository
{
    public interface IOrderRepository : IType<OrderModel>
    {
        Task<ApiResponse<PagedResponse<OrderModel>>> SearchAsync(string keyword, int pageNow, int pageSize);
    }
}
