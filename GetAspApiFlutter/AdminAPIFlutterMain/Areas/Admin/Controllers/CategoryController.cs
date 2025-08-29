using AdminAPIFlutterMain.Areas.Admin.Data;
using AdminAPIFlutterMain.Areas.Admin.Data.Services;

using AdminAPIFlutterMain.Areas.Admin.Models;
using Microsoft.AspNetCore.Mvc;

namespace AdminAPIFlutterMain.Areas.Admin.Controllers
{
    [Area("Admin")]
    public class CategoryController : Controller
    {
        private readonly CategoryService _service;

        public CategoryController(CategoryService service)
        {
            _service = service;
        }

        public async Task<IActionResult> Index(string? searchString, int page = 1)
        {
            ViewBag.SearchString = searchString; // giữ giá trị lại sau khi tìm

            var result = string.IsNullOrWhiteSpace(searchString)
                ? await _service.GetPagedAsync(page, 10)
                : await _service.SearchAsync(searchString, page, 10);

            return View(result);
        }


        public async Task<IActionResult> Create()
        {
            var hasPermission = await _service.CheckPermissionForAddCategoryAsync();
            return View();
        }

            [HttpPost]
        public async Task<IActionResult> Create(CategoryModel model, IFormFile? image)
        {
            if (!ModelState.IsValid) return View(model);

            // Upload ảnh nếu có
            if (image != null && image.Length > 0)
            {
                var uploadService = new Upload();
                model.image = await uploadService.UploadFile(image, "uploads/categories");
            }
            else
            {
                model.image = "/uploads/categories/default.png"; // ảnh mặc định nếu cần
            }

            await _service.AddAsync(model);
            return RedirectToAction("Index");
        }


        public async Task<IActionResult> Edit(int id)
        {
            var item = await _service.GetByIdAsync(id);
            if (item == null) return NotFound();
            return View(item);
        }

        [HttpPost]
        public async Task<IActionResult> Edit(int id, CategoryModel model, IFormFile? image)
        {
            if (!ModelState.IsValid)
                return View(model);

            var existing = await _service.GetByIdAsync(id);
            if (existing == null)
                return NotFound();

            // Nếu có ảnh mới, upload và cập nhật
            if (image != null && image.Length > 0)
            {
                var uploadService = new Upload();
                model.image = await uploadService.UploadFile(image, "uploads/categories");
            }
            else
            {
                // Nếu không chọn ảnh mới thì giữ lại ảnh cũ
                model.image = existing.image;
            }

            await _service.UpdateAsync(id, model);
            return RedirectToAction("Index");
        }


        public async Task<IActionResult> Delete(int id)
        {
            await _service.DeleteAsync(id);
            return RedirectToAction("Index");
        }
    }
}
