using AspApiFlutter.Helpers;
using AspApiFlutter.Models;
using AspApiFlutter.Repositories.IRepository;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;

namespace AspApiFlutter.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    public class ProductController : ControllerBase
    {
        private readonly IProductRepository _repo;

        public ProductController(IProductRepository repo)
        {
            _repo = repo;
        }

        [HttpGet("add")]
        [Authorize(Roles = AppRole.Admin)]
        public IActionResult CheckPermissionForAddProduct()
        {
            // Nếu đến được đây nghĩa là đã có quyền Admin (do [Authorize])
            return Ok();
        }

        [HttpPost("add")]
        [Authorize(Roles = AppRole.Admin)]
        public async Task<IActionResult> AddProduct([FromBody] ProductModel model)
        {
            // Nếu không có ảnh thì gán ảnh mặc định
            if (string.IsNullOrEmpty(model.Image))
            {
                model.Image = "/images/default.png";
            }

            var result = await _repo.AddAsync(model);
            return Ok(result);
        }

        [HttpPut("update/{id}")]
        [Authorize(Roles = AppRole.Admin)]
        public async Task<IActionResult> UpdateProduct(int id, [FromBody] ProductModel model)
        {
            // Nếu không có ảnh mới thì giữ nguyên hoặc gán ảnh mặc định
            if (string.IsNullOrEmpty(model.Image))
            {
                model.Image = "/images/default.png";
            }

            var result = await _repo.UpdateAsync(id, model);
            return Ok(result);
        }

        [HttpGet("page")]
        [Authorize(Roles = AppRole.Admin)]

        public async Task<IActionResult> GetPage(int pageNow = 1, int pageSize = 10)
        {
            var result = await _repo.GetPageAsync(pageNow, pageSize);
            return Ok(result);
        }

        [HttpGet("all")]
        public async Task<IActionResult> GetAll()
        {
            var result = await _repo.GetAllAsync();
            return Ok(result);
        }

        [HttpGet("{id}")]      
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

        [HttpGet("search")]
        public async Task<IActionResult> Search(string keyword, int pageNow = 1, int pageSize = 10)
        {
            if (string.IsNullOrWhiteSpace(keyword))
            {
                return BadRequest(new { Success = false, Message = "Từ khóa tìm kiếm không hợp lệ." });
            }

            var result = await _repo.SearchAsync(keyword, pageNow, pageSize);
            return Ok(result);
        }


        [HttpGet("by-brand/{brandId}")]
        public async Task<IActionResult> GetByBrandId(int brandId)
        {
            var result = await _repo.GetByBrandIdAsync(brandId);
            return Ok(result);
        }

        [HttpGet("by-category/{categoryId}")]
        public async Task<IActionResult> GetByCategoryId(int categoryId)
        {
            var result = await _repo.GetByCategoryIdAsync(categoryId);
            return Ok(result);
        }




    }
}
