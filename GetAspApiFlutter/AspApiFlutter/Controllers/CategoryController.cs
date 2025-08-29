using AspApiFlutter.Helpers;
using AspApiFlutter.Models;
using AspApiFlutter.Repositories.IRepository;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;

namespace AspApiFlutter.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    public class CategoryController : ControllerBase
    {
        private readonly ICategoryRepository _repo;

        public CategoryController(ICategoryRepository repo)
        {
            _repo = repo;
        }

        [HttpGet("add")]
        [Authorize(Roles = AppRole.Admin)]
        public IActionResult CheckPermissionForAddCategory()
        {
            // Nếu đến được đây nghĩa là đã có quyền Admin (do [Authorize])
            return Ok();
        }
        [HttpPost("add")]
        [Authorize(Roles = AppRole.Admin)]
        public async Task<IActionResult> AddCategory([FromBody] CategoryModel model)
        {
            // Nếu image không được gửi thì gán giá trị mặc định
            if (string.IsNullOrEmpty(model.image))
            {
                model.image = "/images/default.png";
            }

            var result = await _repo.AddAsync(model);
            return Ok(result);
        }


        [HttpPut("update/{id}")]
        [Authorize(Roles = AppRole.Admin)]
        public async Task<IActionResult> UpdateCategory(int id, [FromBody] CategoryModel model)
        {
            // Nếu image không được gửi thì gán giá trị mặc định
            if (string.IsNullOrEmpty(model.image))
            {
                model.image = "/images/default.png";
            }

            var result = await _repo.UpdateAsync(id, model);
            return Ok(result);
        }


        [HttpGet("all")]
        public async Task<IActionResult> GetAll()
        {
            var result = await _repo.GetAllAsync();
            return Ok(result);
        }

        [HttpGet("{id}")]
        [Authorize]
        public async Task<IActionResult> GetById(int id)
        {
            var result = await _repo.GetByIdAsync(id);
            return Ok(result);
        }

        [HttpDelete("{id}")]
        [Authorize(Roles = AppRole.Admin)]
        public async Task<IActionResult> Delete(int id)
        {
            var result = await _repo.DeleteAsync(id);
            return Ok(result);
        }

        [HttpGet("page")]
        [Authorize(Roles = AppRole.Admin)]

        public async Task<IActionResult> GetPage(int pageNow = 1, int pageSize = 10)
        {
            var result = await _repo.GetPageAsync(pageNow, pageSize);
            return Ok(result);
        }


        [HttpGet("search")]
        public async Task<IActionResult> Search(string? keyword, int pageNow = 1, int pageSize = 10)
        {
            var result = await _repo.SearchAsync(keyword, pageNow, pageSize);
            return Ok(result);
        }

    }
}
