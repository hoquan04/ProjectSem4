using AspApiFlutter.Models;
using AspApiFlutter.Repositories.RestAPI;

namespace AspApiFlutter.Repositories.IRepository
{
    public interface ICategoryRepository : IType<CategoryModel>
    {
        Task<ApiResponse<PagedResponse<CategoryModel>>> SearchAsync(string? keyword, int pageNow, int pageSize);

    }
}
