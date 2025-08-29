using AdminAPIFlutterMain.Areas.Admin.Data;
using AdminAPIFlutterMain.Areas.Admin.Models;
using Microsoft.AspNetCore.Mvc;
using Newtonsoft.Json;
using System.Text;
using AdminAPIFlutterMain.Helpers;
namespace AdminAPIFlutterMain.Areas.Admin.Controllers
{
    [Area("Admin")]
    public class AccountController : Controller
    {
        private readonly HttpClient _httpClient;

        public AccountController(HttpClient httpClient)
        {
            _httpClient = httpClient;
        }

        [HttpGet]
        public IActionResult Login() => View();

        [HttpPost]
        public async Task<IActionResult> Login(SigninModel model)
        {
            var json = JsonConvert.SerializeObject(model);
            var content = new StringContent(json, Encoding.UTF8, "application/json");

            var response = await _httpClient.PostAsync($"{ApiConstants.AccountApi}/SignIn", content);
            if (!response.IsSuccessStatusCode)
            {
                ViewBag.Error = "Email hoặc mật khẩu không đúng";
                return View(model);
            }

            // ✅ Deserialize JSON trả về từ API
            var jsonResponse = await response.Content.ReadAsStringAsync();
            var apiResponse = JsonConvert.DeserializeObject<ApiResponse<string>>(jsonResponse);

            if (apiResponse == null || string.IsNullOrWhiteSpace(apiResponse.Data))
            {
                ViewBag.Error = "Token không hợp lệ";
                return View(model);
            }

            
            HttpContext.Session.SetString("JWToken", apiResponse.Data);

            return RedirectToAction("Index", "Product");
        }


        public IActionResult Logout()
        {
            HttpContext.Session.Remove("JWToken");
            return RedirectToAction("Login");
        }


        [HttpGet]
        public IActionResult AccessDenied()
        {
            return View(); // Trả về View "AccessDenied.cshtml"
        }
    }

}
