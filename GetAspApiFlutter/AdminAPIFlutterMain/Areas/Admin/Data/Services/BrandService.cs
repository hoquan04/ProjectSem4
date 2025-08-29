using AdminAPIFlutterMain.Areas.Admin.Models;
using AdminAPIFlutterMain.Helpers;
using Newtonsoft.Json;
using System.Text;

namespace AdminAPIFlutterMain.Areas.Admin.Data.Services
{
    public class BrandService
    {
        private readonly HttpClient _httpClient;

        public BrandService(HttpClient httpClient)
        {
            _httpClient = httpClient;
        }

        private async Task CheckUnauthorizedAsync(HttpResponseMessage response)
        {
            if (response.StatusCode == System.Net.HttpStatusCode.Unauthorized ||
                response.StatusCode == System.Net.HttpStatusCode.Forbidden)
            {
                throw new UnauthorizedAccessException();
                
            }
        }
        public async Task<bool> CheckPermissionForAddBrandAsync()
        {
            var response = await _httpClient.GetAsync($"{ApiConstants.BrandApi}/add");
            await CheckUnauthorizedAsync(response);
            return response.IsSuccessStatusCode;
        }

        public async Task<List<BrandModel>> GetAllAsync()
        {
            var response = await _httpClient.GetAsync($"{ApiConstants.BrandApi}/all");
            await CheckUnauthorizedAsync(response);
            if (!response.IsSuccessStatusCode) return new List<BrandModel>();

            var content = await response.Content.ReadAsStringAsync();
            var apiResponse = JsonConvert.DeserializeObject<ApiResponse<List<BrandModel>>>(content);
            return apiResponse?.Data ?? new List<BrandModel>();
        }

        public async Task<BrandModel?> GetByIdAsync(int id)
        {
            var response = await _httpClient.GetAsync($"{ApiConstants.BrandApi}/{id}");
            await CheckUnauthorizedAsync(response);
            if (!response.IsSuccessStatusCode) return null;

            var content = await response.Content.ReadAsStringAsync();
            var apiResponse = JsonConvert.DeserializeObject<ApiResponse<BrandModel>>(content);
            return apiResponse?.Data;
        }

        public async Task<bool> AddAsync(BrandModel model)
        {
            var json = JsonConvert.SerializeObject(model);
            var content = new StringContent(json, Encoding.UTF8, "application/json");
            var response = await _httpClient.PostAsync($"{ApiConstants.BrandApi}/add", content);
            await CheckUnauthorizedAsync(response);
            return response.IsSuccessStatusCode;
        }

        public async Task<bool> UpdateAsync(int id, BrandModel model)
        {
            var json = JsonConvert.SerializeObject(model);
            var content = new StringContent(json, Encoding.UTF8, "application/json");
            var response = await _httpClient.PutAsync($"{ApiConstants.BrandApi}/update/{id}", content);
            await CheckUnauthorizedAsync(response);
            return response.IsSuccessStatusCode;
        }

        public async Task<bool> DeleteAsync(int id)
        {
            var response = await _httpClient.DeleteAsync($"{ApiConstants.BrandApi}/{id}");
            await CheckUnauthorizedAsync(response);
            return response.IsSuccessStatusCode;
        }

        public async Task<PagedResponse<BrandModel>> GetPagedAsync(int pageNow, int pageSize)
        {
            var url = $"{ApiConstants.BrandApi}/page?pageNow={pageNow}&pageSize={pageSize}";
            var response = await _httpClient.GetAsync(url);
            await CheckUnauthorizedAsync(response);
            if (!response.IsSuccessStatusCode) return new PagedResponse<BrandModel>();

            var content = await response.Content.ReadAsStringAsync();
            var apiResponse = JsonConvert.DeserializeObject<ApiResponse<PagedResponse<BrandModel>>>(content);
            return apiResponse?.Data ?? new PagedResponse<BrandModel>();
        }

        public async Task<PagedResponse<BrandModel>> SearchAsync(string? name, int pageNow, int pageSize)
        {
            var url = $"{ApiConstants.BrandApi}/search?name={name}&pageNow={pageNow}&pageSize={pageSize}";
            var response = await _httpClient.GetAsync(url);
            await CheckUnauthorizedAsync(response);
            if (!response.IsSuccessStatusCode) return new PagedResponse<BrandModel>();

            var content = await response.Content.ReadAsStringAsync();
            var apiResponse = JsonConvert.DeserializeObject<ApiResponse<PagedResponse<BrandModel>>>(content);
            return apiResponse?.Data ?? new PagedResponse<BrandModel>();
        }
    }

}
