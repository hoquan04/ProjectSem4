using AspApiFlutter.Models;
using AspApiFlutter.Repositories.RestAPI;
using Microsoft.AspNetCore.Identity;

namespace AspApiFlutter.Repositories.IRepository
{
    public interface IAccountRepository
    {
        public Task<ApiResponse<IdentityResult>> SignUpAsync(SignUpModel model);
        public Task<string> SignInAsync(SigninModel model);
    }
}
