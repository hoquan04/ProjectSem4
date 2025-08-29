using AdminAPIFlutterMain.Areas.Admin.Data.Services;
using AdminAPIFlutterMain.Areas.Admin.Models;
using Microsoft.AspNetCore.Mvc;

namespace AdminAPIFlutterMain.Areas.Admin.Controllers
{
    [Area("Admin")]
    public class OrderController : Controller
    {
        private readonly OrderService _service;

        public OrderController(OrderService service)
        {
            _service = service;
        }

        // GET: /Admin/Order
        public async Task<IActionResult> Index(string? searchString, int page = 1)
        {
            ViewBag.SearchString = searchString;

            var result = string.IsNullOrWhiteSpace(searchString)
                ? await _service.GetPagedAsync(page, 10)
                : await _service.SearchAsync(searchString, page, 10);

            return View(result);
        }


        //GET: /Admin/Order/Details/5
        public async Task<IActionResult> Details(int id)
        {
            var order = await _service.GetByIdAsync(id);
            if (order == null) return NotFound();
            return View(order);
        }

        //public async Task<OrderDto?> GetByIdAsync(int id)
        //{
        //    var order = await _context.Orders.FindAsync(id);
        //    if (order == null) return null;

        //    var orderDetails = await _context.OrderDetails
        //        .Where(x => x.OrderModelId == id)
        //        .ToListAsync();

        //    var orderDto = new OrderDto
        //    {
        //        Id = order.Id,
        //        OrderCode = order.OrderCode,
        //        UserName = order.UserName,
        //        Email = order.Email,
        //        FirstName = order.FirstName,
        //        LastName = order.LastName,
        //        CreatedDate = order.OrderDate,
        //        Status = order.Status,
        //        OrderDetails = new List<OrderDetailDto>()
        //    };

        //    foreach (var detail in orderDetails)
        //    {
        //        var product = await _context.Products.FindAsync(detail.ProductId);
        //        orderDto.OrderDetails.Add(new OrderDetailDto
        //        {
        //            ProductId = detail.ProductId,
        //            Quantity = detail.Quantity,
        //            UnitPrice = detail.Price,
        //            ProductName = product?.Name ?? "Không xác định",
        //            ImageUrl = product?.Image ?? "/images/default.png"
        //        });
        //    }

        //    return orderDto;
        //}


        // GET: /Admin/Order/Edit/5
        public async Task<IActionResult> Edit(int id)
        {
            var order = await _service.GetByIdAsync(id);
            if (order == null) return NotFound();
            return View(order);
        }

        // POST: /Admin/Order/Edit/5
        [HttpPost]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> Edit(int id, OrderDto model)
        {
            if (!ModelState.IsValid) return View(model);

            var success = await _service.UpdateAsync(id, model);
            if (!success) return NotFound();

            return RedirectToAction(nameof(Index));
        }

        // GET: /Admin/Order/Delete/5
        //public async Task<IActionResult> Delete(int id)
        //{
        //    var order = await _service.GetByIdAsync(id);
        //    if (order == null) return NotFound();
        //    return View(order);
        //}

        //// POST: /Admin/Order/Delete/5
        //[HttpPost, ActionName("Delete")]
        //[ValidateAntiForgeryToken]
        //public async Task<IActionResult> DeleteConfirmed(int id)
        //{
        //    var success = await _service.DeleteAsync(id);
        //    if (!success) return NotFound();

        //    return RedirectToAction(nameof(Index));
        //}
        public async Task<IActionResult> Delete(int id)
        {
            await _service.DeleteAsync(id);
            return RedirectToAction("Index");
        }
    }
}
