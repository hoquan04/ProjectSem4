using AspApiFlutter.Repositories.RestAPI;

namespace AspApiFlutter.Repositories.IRepository
{
    public interface IType<T>
    {
        Task<ApiResponse<IEnumerable<T>>> GetAllAsync();
        Task<ApiResponse<T>> GetByIdAsync(int id); // ← sửa thành int
        Task<ApiResponse<T>> AddAsync(T entity);
        Task<ApiResponse<T>> UpdateAsync(int id, T entity); // ← sửa thành int
        Task<ApiResponse<bool>> DeleteAsync(int id); // ← sửa thành int
        Task<ApiResponse<PagedResponse<T>>> GetPageAsync(int pageNow, int pageSize);

    }
}
