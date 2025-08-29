using AspApiFlutter.Helpers;
using AspApiFlutter.Models;
using AspApiFlutter.Repositories.IRepository;
using AspApiFlutter.Repositories.RestAPI;
using Microsoft.AspNetCore.Identity;
using Microsoft.IdentityModel.Tokens;
using Microsoft.OpenApi.Models;
using System.IdentityModel.Tokens.Jwt;
using System.Security.Claims;
using System.Text;

namespace AspApiFlutter.Repositories
{
    public class AccountRepository : IAccountRepository
    {
        private readonly UserManager<ApplicationUser> userManager;
        private readonly SignInManager<ApplicationUser> signInManager;
        private readonly IConfiguration configuration;
        private readonly RoleManager<IdentityRole> roleManager;

        public AccountRepository(UserManager<ApplicationUser> userManager,
            SignInManager<ApplicationUser> signInManager, IConfiguration configuration,
            RoleManager<IdentityRole> roleManager) { 
            this.userManager = userManager;
            this.signInManager = signInManager;
            this.configuration = configuration;
            this.roleManager = roleManager;
        }

        public async Task<string> SignInAsync(SigninModel model)
        {
            var user = await userManager.FindByEmailAsync(model.Email);
            var passwordValid = await userManager.CheckPasswordAsync(user, model.Password);

            if (user == null || !passwordValid)
            {
                return string.Empty;
            }

           
        

             var authClaims = new List<Claim> { 
                new Claim(ClaimTypes.Email, model.Email),
                new Claim(JwtRegisteredClaimNames.Jti, Guid.NewGuid().ToString())
              
             };

            var userRoles = await userManager.GetRolesAsync(user);
            foreach (var role in userRoles)
            {
                authClaims.Add(new Claim(ClaimTypes.Role, role.ToString()));
            }
            var authenKey = new SymmetricSecurityKey( Encoding.UTF8.GetBytes(configuration["JWT:Secret"]));
            var token = new JwtSecurityToken(
                issuer: configuration["JWT:ValidIssuer"],
                audience: configuration["JWT:ValidAudience"],
                expires: DateTime.Now.AddDays(1),
                claims: authClaims,
                signingCredentials: new SigningCredentials(authenKey, SecurityAlgorithms.HmacSha256Signature)
             );


            return new JwtSecurityTokenHandler().WriteToken(token);
        }
        public async Task<ApiResponse<IdentityResult>> SignUpAsync(SignUpModel model)
        {
            try
            {
                // Validate email existence
                if (await userManager.FindByEmailAsync(model.Email) != null)
                {
                    return new ApiResponse<IdentityResult>
                    {
                        Success = false,
                        Message = "Email đã được đăng ký",
                      
                    };
                }

                // Validate password match
                if (model.Password != model.ConfirmPassword)
                {
                    return new ApiResponse<IdentityResult>
                    {
                        Success = false,
                        Message = "Mật khẩu không khớp",
                       
                    };
                }

                var user = new ApplicationUser
                {
                    FirstName = model.FirstName,
                    LastName = model.LastName,
                    Email = model.Email,
                    UserName = model.Email,
                    CodePasswordEmail = Guid.NewGuid().ToString()
                };

                var result = await userManager.CreateAsync(user, model.Password);

                if (!result.Succeeded)
                {
                    return new ApiResponse<IdentityResult>
                    {
                        Success = false,
                        Message = "Đăng ký thất bại",
                      
                    };
                }

                // Handle role assignment
                if (!await roleManager.RoleExistsAsync(AppRole.Customer))
                {
                    await roleManager.CreateAsync(new IdentityRole(AppRole.Customer));
                }
                await userManager.AddToRoleAsync(user, AppRole.Customer);

                return new ApiResponse<IdentityResult>
                {
                    Success = true,
                    Message = "Đăng ký thành công",
                    Data = result
                };
            }
            catch (Exception ex)
            {
                return new ApiResponse<IdentityResult>
                {
                    Success = false,
                    Message = "Lỗi hệ thống",
                  
                };
            }
        }

      
    }
}
