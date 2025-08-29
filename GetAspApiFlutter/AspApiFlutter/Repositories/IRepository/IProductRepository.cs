using AspApiFlutter.Models;
using AspApiFlutter.Models.DTOModel;
using AspApiFlutter.Repositories.RestAPI;

namespace AspApiFlutter.Repositories.IRepository
{
    public interface IProductRepository
    {
        Task<ApiResponse<IEnumerable<ProductDto>>> GetAllAsync();
        Task<ApiResponse<ProductDto>> GetByIdAsync(int id);
        Task<ApiResponse<ProductModel>> AddAsync(ProductModel entity);
        Task<ApiResponse<ProductModel>> UpdateAsync(int id, ProductModel entity);
        Task<ApiResponse<bool>> DeleteAsync(int id);
        Task<ApiResponse<PagedResponse<ProductDto>>> GetPageAsync(int pageNow, int pageSize);
        Task<ApiResponse<PagedResponse<ProductDto>>> SearchAsync(string keyword, int pageNow, int pageSize);
        Task<ApiResponse<IEnumerable<ProductDto>>> GetByCategoryIdAsync(int categoryId);
        Task<ApiResponse<IEnumerable<ProductDto>>> GetByBrandIdAsync(int brandId);

    }
}
