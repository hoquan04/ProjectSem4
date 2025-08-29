using AdminAPIFlutterMain.Areas.Admin.Models;
using AdminAPIFlutterMain.Helpers;
using Newtonsoft.Json;
using System.Net;
using System.Text;

namespace AdminAPIFlutterMain.Areas.Admin.Data.Services
{
    public class OrderService
    {
        private readonly HttpClient _httpClient;

        public OrderService(HttpClient httpClient)
        {
            _httpClient = httpClient;
        }

        private async Task CheckUnauthorizedAsync(HttpResponseMessage response)
        {
            if (response.StatusCode == HttpStatusCode.Unauthorized ||
                response.StatusCode == HttpStatusCode.Forbidden)
            {
                throw new UnauthorizedAccessException();
            }
        }


        public async Task<bool> AddAsync(OrderDto model)
        {
            var json = JsonConvert.SerializeObject(model);
            var content = new StringContent(json, Encoding.UTF8, "application/json");
            var response = await _httpClient.PostAsync($"{ApiConstants.OrderApi}", content);
            await CheckUnauthorizedAsync(response);
            return response.IsSuccessStatusCode;
        }

        public async Task<PagedResponse<OrderDto>> GetPagedAsync(int pageNow = 1, int pageSize = 10)
        {
            var response = await _httpClient.GetAsync($"{ApiConstants.OrderApi}/page?pageNow={pageNow}&pageSize={pageSize}");
            await CheckUnauthorizedAsync(response);

            if (!response.IsSuccessStatusCode)
                return new PagedResponse<OrderDto>();

            var content = await response.Content.ReadAsStringAsync();
            var apiResponse = JsonConvert.DeserializeObject<ApiResponse<PagedResponse<OrderDto>>>(content);
            return apiResponse?.Data ?? new PagedResponse<OrderDto>();
        }

        public async Task<PagedResponse<OrderDto>> SearchAsync(string keyword, int pageNow = 1, int pageSize = 10)
        {
            var response = await _httpClient.GetAsync($"{ApiConstants.OrderApi}/search?keyword={keyword}&pageNow={pageNow}&pageSize={pageSize}");
            await CheckUnauthorizedAsync(response);

            if (!response.IsSuccessStatusCode)
                return new PagedResponse<OrderDto>();

            var content = await response.Content.ReadAsStringAsync();
            var apiResponse = JsonConvert.DeserializeObject<ApiResponse<PagedResponse<OrderDto>>>(content);
            return apiResponse?.Data ?? new PagedResponse<OrderDto>();
        }

        public async Task<OrderDto?> GetByIdAsync(int id)
        {
            var httpResponse = await _httpClient.GetAsync($"{ApiConstants.OrderApi}/{id}");
            await CheckUnauthorizedAsync(httpResponse); // ✅ Giờ mới bắt được 401 Unauthorized

            if (!httpResponse.IsSuccessStatusCode) return null;

            var content = await httpResponse.Content.ReadAsStringAsync();
            var apiResponse = JsonConvert.DeserializeObject<ApiResponse<OrderDto>>(content);

            var order = apiResponse?.Data;
            if (order == null) return null;

            return new OrderDto
            {
                Id = order.Id,
                OrderCode = order.OrderCode,
                Email = order.Email,
                FirstName = order.FirstName,
                LastName = order.LastName,
                CreatedDate = order.CreatedDate,
                Status = order.Status,
                UserName = order.UserName,
                OrderDetails = order.OrderDetails.Select(od => new OrderDetailDto
                {
                    ProductId = od.ProductId,
                    Quantity = od.Quantity,
                    UnitPrice = od.Product?.Price ?? 0, // kiểm tra null
                    ProductName = od.Product?.Name ?? "Không xác định",
                    ImageUrl = od.Product?.Image ?? "/images/default.png"
                }).ToList()
            };
        }



        public async Task<bool> UpdateAsync(int id, OrderDto model)
        {
            var json = JsonConvert.SerializeObject(model);
            var content = new StringContent(json, Encoding.UTF8, "application/json");
            var response = await _httpClient.PutAsync($"{ApiConstants.OrderApi}/{id}", content);
            await CheckUnauthorizedAsync(response);
            return response.IsSuccessStatusCode;
        }

        public async Task<bool> DeleteAsync(int id)
        {
            var response = await _httpClient.DeleteAsync($"{ApiConstants.OrderApi}/{id}");
            await CheckUnauthorizedAsync(response);
            return response.IsSuccessStatusCode;
        }
    }
}
