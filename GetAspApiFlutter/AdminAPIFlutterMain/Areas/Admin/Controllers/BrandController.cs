using AdminAPIFlutterMain.Areas.Admin.Data;
using AdminAPIFlutterMain.Areas.Admin.Data.Services;
using AdminAPIFlutterMain.Areas.Admin.Models;
using AdminAPIFlutterMain.Helpers;
using Microsoft.AspNetCore.Mvc;

namespace AdminAPIFlutterMain.Areas.Admin.Controllers
{
    [Area("Admin")]
    public class BrandController : Controller
    {
        private readonly BrandService _service;

        public BrandController(BrandService service)
        {
            _service = service;
        }

        public async Task<IActionResult> Index(string? searchString, int page = 1)
        {
            ViewBag.SearchString = searchString;

            var result = string.IsNullOrWhiteSpace(searchString)
                ? await _service.GetPagedAsync(page, 10)
                : await _service.SearchAsync(searchString, page, 10);

            return View(result);
        }

        public async Task<IActionResult> Create()
        {
            var hasPermission = await _service.CheckPermissionForAddBrandAsync();
            //if (!hasPermission)
            //{
            //    return RedirectToAction("AccessDenied", "Account", new { area = "Admin" });
            //}

            return View();
        }


        [HttpPost]
        public async Task<IActionResult> Create(BrandModel model, IFormFile? image)
        {
            if (!ModelState.IsValid) return View(model);

            if (image != null && image.Length > 0)
            {
                var uploadService = new Upload();
                model.image = await uploadService.UploadFile(image, "uploads/brands");
            }
            else
            {
                model.image = "/uploads/brands/default.png";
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
        public async Task<IActionResult> Edit(int id, BrandModel model, IFormFile? image)
        {
            if (!ModelState.IsValid) return View(model);

            var existing = await _service.GetByIdAsync(id);
            if (existing == null) return NotFound();

            if (image != null && image.Length > 0)
            {
                var uploadService = new Upload();
                model.image = await uploadService.UploadFile(image, "uploads/brands");
            }
            else
            {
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
