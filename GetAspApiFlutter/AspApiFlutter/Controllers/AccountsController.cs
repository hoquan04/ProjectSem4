using AspApiFlutter.Helpers;
using AspApiFlutter.Models;
using AspApiFlutter.Repositories.IRepository;
using AspApiFlutter.Repositories.RestAPI;
using Microsoft.AspNetCore.Identity;
using Microsoft.AspNetCore.Mvc;

namespace AspApiFlutter.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    public class AccountsController : ControllerBase
    {
        private readonly IAccountRepository _accountRepo;

        public AccountsController(IAccountRepository repo)
        {
            _accountRepo = repo;
        }

        [HttpPost("SignUp")]
        public async Task<ActionResult<ApiResponse<IdentityResult>>> SignUp(SignUpModel signUpModel)
        {
            var response = await _accountRepo.SignUpAsync(signUpModel);

            if (response.Success)
            {
                return Ok(response);
            }

   

            return BadRequest(response);
        }

        [HttpPost("SignIn")]
        public async Task<ActionResult<ApiResponse<string>>> SignIn(SigninModel signinModel)
        {
            try
            {
                var token = await _accountRepo.SignInAsync(signinModel);

                if (string.IsNullOrEmpty(token))
                {
                    return Unauthorized(new ApiResponse<string>
                    {
                        Success = false,
                        Message = "Email hoặc mật khẩu không chính xác"
                    });
                }

                return Ok(new ApiResponse<string>
                {
                    Success = true,
                    Message = "Đăng nhập thành công",
                    Data = token
                });
            }
            catch (Exception ex)
            {
                return StatusCode(500, new ApiResponse<string>
                {
                    Success = false,
                    Message = "Lỗi hệ thống",
                   
                });
            }
        }
    }
}