using AspApiFlutter.Helpers;
using AspApiFlutter.Models;
using AspApiFlutter.Repositories.IRepository;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;

namespace AspApiFlutter.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    public class OrderController : ControllerBase
    {
        private readonly IOrderRepository _orderRepo;

        public OrderController(IOrderRepository orderRepo)
        {
            _orderRepo = orderRepo;
        }

        // GET: api/order
        [HttpGet]
        [Authorize]
        public async Task<IActionResult> GetAll()
        {
            var response = await _orderRepo.GetAllAsync();
            if (!response.Success) return BadRequest(response);
            return Ok(response);
        }

        // GET: api/order/page?pageNow=1&pageSize=10
        [HttpGet("page")]
        [Authorize(Roles = AppRole.Admin)]
        public async Task<IActionResult> GetPage([FromQuery] int pageNow = 1, [FromQuery] int pageSize = 10)
        {
            var response = await _orderRepo.GetPageAsync(pageNow, pageSize);
            return Ok(response);
        }

        // GET: api/order/search?keyword=abc&pageNow=1&pageSize=10
        [HttpGet("search")]
        public async Task<IActionResult> Search([FromQuery] string keyword, [FromQuery] int pageNow = 1, [FromQuery] int pageSize = 10)
        {
            if (string.IsNullOrEmpty(keyword))
                return BadRequest(new { Success = false, Message = "Từ khóa tìm kiếm không được để trống" });

            var response = await _orderRepo.SearchAsync(keyword, pageNow, pageSize);
            return Ok(response);
        }

        // GET: api/order/{id}
        [HttpGet("{id:int}")]
        [Authorize]
        public async Task<IActionResult> GetById(int id)
        {
            var response = await _orderRepo.GetByIdAsync(id);
            if (!response.Success) return NotFound(response);
            return Ok(response);
        }

        // POST: api/order
        [HttpPost]
        [Authorize]
        public async Task<IActionResult> Create([FromBody] OrderModel model)
        {
            if (!ModelState.IsValid)
                return BadRequest(ModelState);

            var response = await _orderRepo.AddAsync(model);
            return Ok(response);
        }

        // PUT: api/order/{id}
        [HttpPut("{id:int}")]
        [Authorize(Roles = AppRole.Admin)]
        public async Task<IActionResult> Update(int id, [FromBody] OrderModel model)
        {
            if (!ModelState.IsValid)
                return BadRequest(ModelState);

            var response = await _orderRepo.UpdateAsync(id, model);
            if (!response.Success) return NotFound(response);
            return Ok(response);
        }

        // DELETE: api/order/{id}
        [HttpDelete("{id:int}")]
        public async Task<IActionResult> Delete(int id)
        {
            var response = await _orderRepo.DeleteAsync(id);
            if (!response.Success) return NotFound(response);
            return Ok(response);
        }
    }
}
