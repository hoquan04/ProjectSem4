using AspApiFlutter.Helpers;
using AspApiFlutter.Models;
using AspApiFlutter.Repositories.IRepository;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;

namespace AspApiFlutter.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    public class BrandController : ControllerBase
    {
        private readonly IBrandRepository _repo;

        public BrandController(IBrandRepository repo)
        {
            _repo = repo;
        }

        [HttpGet("add")]
        [Authorize(Roles = AppRole.Admin)]
        public IActionResult CheckPermissionForAddBrand()
        {
            // Nếu đến được đây nghĩa là đã có quyền Admin (do [Authorize])
            return Ok();
        }

        [HttpPost("add")]
        [Authorize(Roles = AppRole.Admin)]
        public async Task<IActionResult> AddBrand([FromBody] BrandModel model)
        {
            if (string.IsNullOrEmpty(model.image))
            {
                model.image = "/images/default.png";
            }

            var result = await _repo.AddAsync(model);
            return Ok(result);
        }

        [HttpPut("update/{id}")]
        [Authorize(Roles = AppRole.Admin)]

        public async Task<IActionResult> UpdateBrand(int id, [FromBody] BrandModel model)
        {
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

        [HttpGet("page")]
        [Authorize(Roles = AppRole.Admin)]

        public async Task<IActionResult> GetPage(int pageNow = 1, int pageSize = 10)
        {
            var result = await _repo.GetPageAsync(pageNow, pageSize);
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
        [HttpGet("search")]
        public async Task<IActionResult> SearchByName([FromQuery] string name)
        {
            var result = await _repo.SearchByNameAsync(name);
            return Ok(result);
        }

    }
}
