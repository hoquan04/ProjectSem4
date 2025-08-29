using AspApiFlutter.Models;
using AspApiFlutter.Repositories.RestAPI;
namespace AspApiFlutter.Repositories.IRepository
{
    public interface IBrandRepository : IType<BrandModel>
    {
        Task<ApiResponse<PagedResponse<BrandModel>>> SearchByNameAsync(string name);

    }
}
