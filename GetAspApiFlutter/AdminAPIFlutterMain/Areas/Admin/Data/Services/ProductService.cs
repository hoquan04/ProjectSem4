using AdminAPIFlutterMain.Areas.Admin.Models;
using AdminAPIFlutterMain.Helpers;
using Newtonsoft.Json;
using System.Net;
using System.Text;

namespace AdminAPIFlutterMain.Areas.Admin.Data.Services
{
    public class ProductService
    {
        private readonly HttpClient _httpClient;

        public ProductService(HttpClient httpClient)
        {
            _httpClient = httpClient;
        }

        private async Task CheckUnauthorizedAsync(HttpResponseMessage response)
        {
            if (response.StatusCode == HttpStatusCode.Unauthorized ||
                response.StatusCode == HttpStatusCode.Forbidden)
            {
                var content = await response.Content.ReadAsStringAsync();
                Console.WriteLine($"🚫 Unauthorized: {content}");
                throw new UnauthorizedAccessException();
            }
        }


        public async Task<PagedResponse<ProductModel>> GetPagedAsync(int pageNow, int pageSize)
        {
            var response = await _httpClient.GetAsync($"{ApiConstants.ProductApi}/page?pageNow={pageNow}&pageSize={pageSize}");
            await CheckUnauthorizedAsync(response);

            if (!response.IsSuccessStatusCode) return new PagedResponse<ProductModel>();

            var content = await response.Content.ReadAsStringAsync();
            var result = JsonConvert.DeserializeObject<ApiResponse<PagedResponse<ProductModel>>>(content);
            return result?.Data ?? new PagedResponse<ProductModel>();
        }

        public async Task<PagedResponse<ProductModel>> SearchAsync(string? keyword, int pageNow, int pageSize)
        {
            var response = await _httpClient.GetAsync($"{ApiConstants.ProductApi}/search?keyword={keyword}&pageNow={pageNow}&pageSize={pageSize}");
            await CheckUnauthorizedAsync(response);

            if (!response.IsSuccessStatusCode) return new PagedResponse<ProductModel>();

            var content = await response.Content.ReadAsStringAsync();
            var result = JsonConvert.DeserializeObject<ApiResponse<PagedResponse<ProductModel>>>(content);
            return result?.Data ?? new PagedResponse<ProductModel>();
        }

        public async Task<ProductModel?> GetByIdAsync(int id)
        {
            var response = await _httpClient.GetAsync($"{ApiConstants.ProductApi}/{id}");
            await CheckUnauthorizedAsync(response);

            if (!response.IsSuccessStatusCode) return null;

            var content = await response.Content.ReadAsStringAsync();
            var result = JsonConvert.DeserializeObject<ApiResponse<ProductModel>>(content);
            return result?.Data;
        }

        public async Task<bool> AddAsync(ProductModel model)
        {
            var json = JsonConvert.SerializeObject(model);
            var content = new StringContent(json, Encoding.UTF8, "application/json");
            var response = await _httpClient.PostAsync($"{ApiConstants.ProductApi}/add", content);
            await CheckUnauthorizedAsync(response);

            return response.IsSuccessStatusCode;
        }

        public async Task<bool> UpdateAsync(int id, ProductModel model)
        {
            var json = JsonConvert.SerializeObject(model);
            var content = new StringContent(json, Encoding.UTF8, "application/json");
            var response = await _httpClient.PutAsync($"{ApiConstants.ProductApi}/update/{id}", content);
            await CheckUnauthorizedAsync(response);

            return response.IsSuccessStatusCode;
        }

        public async Task<bool> DeleteAsync(int id)
        {
            var response = await _httpClient.DeleteAsync($"{ApiConstants.ProductApi}/{id}");
            await CheckUnauthorizedAsync(response);

            return response.IsSuccessStatusCode;
        }

  
        public async Task<bool> CheckPermissionForAddProductAsync()
        {
            var response = await _httpClient.GetAsync($"{ApiConstants.ProductApi}/add");
            await CheckUnauthorizedAsync(response);
            return response.IsSuccessStatusCode;
        }
    }
}
