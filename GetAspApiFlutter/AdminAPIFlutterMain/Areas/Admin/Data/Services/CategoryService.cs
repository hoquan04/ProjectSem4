using AdminAPIFlutterMain.Areas.Admin.Models;
using AdminAPIFlutterMain.Helpers;
using Newtonsoft.Json;
using System.Net;
using System.Text;

namespace AdminAPIFlutterMain.Areas.Admin.Data.Services
{
    public class CategoryService
    {
        private readonly HttpClient _httpClient;

        public CategoryService(HttpClient httpClient)
        {
            _httpClient = httpClient;
        }

        // ✅ Hàm dùng để check nếu chưa đăng nhập hoặc không có quyền
        private async Task CheckUnauthorizedAsync(HttpResponseMessage response)
        {
            if (response.StatusCode == HttpStatusCode.Unauthorized ||
                response.StatusCode == HttpStatusCode.Forbidden)
            {
                throw new UnauthorizedAccessException();
            }
        }

        // ✅ Kiểm tra quyền trước khi cho tạo mới (nếu cần show/hide giao diện)
        public async Task<bool> CheckPermissionForAddCategoryAsync()
        {
            var response = await _httpClient.GetAsync($"{ApiConstants.CategoryApi}/add");
            await CheckUnauthorizedAsync(response);
            return response.IsSuccessStatusCode;
        }

        public async Task<List<CategoryModel>> GetAllAsync()
        {
            var response = await _httpClient.GetAsync($"{ApiConstants.CategoryApi}/all");
            await CheckUnauthorizedAsync(response);
            if (!response.IsSuccessStatusCode) return new List<CategoryModel>();

            var content = await response.Content.ReadAsStringAsync();
            var apiResponse = JsonConvert.DeserializeObject<ApiResponse<List<CategoryModel>>>(content);
            return apiResponse?.Data ?? new List<CategoryModel>();
        }

        public async Task<CategoryModel?> GetByIdAsync(int id)
        {
            var response = await _httpClient.GetAsync($"{ApiConstants.CategoryApi}/{id}");
            await CheckUnauthorizedAsync(response);
            if (!response.IsSuccessStatusCode) return null;

            var content = await response.Content.ReadAsStringAsync();
            var apiResponse = JsonConvert.DeserializeObject<ApiResponse<CategoryModel>>(content);
            return apiResponse?.Data;
        }

        public async Task<bool> AddAsync(CategoryModel model)
        {
            var json = JsonConvert.SerializeObject(model);
            var content = new StringContent(json, Encoding.UTF8, "application/json");
            var response = await _httpClient.PostAsync($"{ApiConstants.CategoryApi}/add", content);
            await CheckUnauthorizedAsync(response);
            return response.IsSuccessStatusCode;
        }

        public async Task<bool> UpdateAsync(int id, CategoryModel model)
        {
            var json = JsonConvert.SerializeObject(model);
            var content = new StringContent(json, Encoding.UTF8, "application/json");
            var response = await _httpClient.PutAsync($"{ApiConstants.CategoryApi}/update/{id}", content);
            await CheckUnauthorizedAsync(response);
            return response.IsSuccessStatusCode;
        }

        public async Task<bool> DeleteAsync(int id)
        {
            var response = await _httpClient.DeleteAsync($"{ApiConstants.CategoryApi}/{id}");
            await CheckUnauthorizedAsync(response);
            return response.IsSuccessStatusCode;
        }

        public async Task<PagedResponse<CategoryModel>> GetPagedAsync(int pageNow, int pageSize)
        {
            var url = $"{ApiConstants.CategoryApi}/page?pageNow={pageNow}&pageSize={pageSize}";
            var response = await _httpClient.GetAsync(url);
            await CheckUnauthorizedAsync(response);

            if (!response.IsSuccessStatusCode)
                return new PagedResponse<CategoryModel>();

            var content = await response.Content.ReadAsStringAsync();
            var apiResponse = JsonConvert.DeserializeObject<ApiResponse<PagedResponse<CategoryModel>>>(content);
            return apiResponse?.Data ?? new PagedResponse<CategoryModel>();
        }

        public async Task<PagedResponse<CategoryModel>> SearchAsync(string? keyword, int pageNow, int pageSize)
        {
            var url = $"{ApiConstants.CategoryApi}/search?keyword={keyword}&pageNow={pageNow}&pageSize={pageSize}";
            var response = await _httpClient.GetAsync(url);
            await CheckUnauthorizedAsync(response);

            if (!response.IsSuccessStatusCode)
                return new PagedResponse<CategoryModel>();

            var content = await response.Content.ReadAsStringAsync();
            var apiResponse = JsonConvert.DeserializeObject<ApiResponse<PagedResponse<CategoryModel>>>(content);
            return apiResponse?.Data ?? new PagedResponse<CategoryModel>();
        }
    }
}
