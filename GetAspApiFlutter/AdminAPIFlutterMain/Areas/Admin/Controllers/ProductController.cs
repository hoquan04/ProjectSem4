using AdminAPIFlutterMain.Areas.Admin.Data;
using AdminAPIFlutterMain.Areas.Admin.Data.Services;
using AdminAPIFlutterMain.Areas.Admin.Models;
using Microsoft.AspNetCore.Mvc;
using Microsoft.AspNetCore.Mvc.Rendering;
namespace AdminAPIFlutterMain.Areas.Admin.Controllers
{
    [Area("Admin")]
    public class ProductController : Controller
    {
        private readonly ProductService _service;
        private readonly BrandService _brandService;
        private readonly CategoryService _categoryService;

        public ProductController(ProductService service, BrandService brandService, CategoryService categoryService)
        {
            _service = service;
            _brandService = brandService;
            _categoryService = categoryService;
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
            var hasPermission = await _service.CheckPermissionForAddProductAsync();
            var categoryList = await _categoryService.GetAllAsync(); // Lấy danh mục
            var brandList = await _brandService.GetAllAsync();       // Lấy thương hiệu (nếu cần)

            ViewBag.Categories = categoryList.Select(c => new SelectListItem
            {
                Value = c.Id.ToString(),
                Text = c.Title
            }).ToList();

            ViewBag.Brands = brandList.Select(b => new SelectListItem
            {
                Value = b.Id.ToString(),
                Text = b.Name
            }).ToList();

            return View();
        }


        [HttpPost]
        public async Task<IActionResult> Create(ProductModel model, IFormFile? image)
        {
            if (!ModelState.IsValid)
            {
                var categoryList = await _categoryService.GetAllAsync(); // Lấy danh mục
                var brandList = await _brandService.GetAllAsync();       // Lấy thương hiệu (nếu cần)

                ViewBag.Categories = categoryList.Select(c => new SelectListItem
                {
                    Value = c.Id.ToString(),
                    Text = c.Title
                }).ToList();

                ViewBag.Brands = brandList.Select(b => new SelectListItem
                {
                    Value = b.Id.ToString(),
                    Text = b.Name
                }).ToList();
                return View(model);
            }

            if (image != null && image.Length > 0)
            {
                var uploader = new Upload();
                model.Image = await uploader.UploadFile(image, "uploads/products");
            }
            else
            {
                model.Image = "/uploads/products/default.png";
            }

            await _service.AddAsync(model);
            return RedirectToAction("Index");
        }

        public async Task<IActionResult> Edit(int id)
        {
            var item = await _service.GetByIdAsync(id);
            if (item == null) return NotFound();

            var categoryList = await _categoryService.GetAllAsync(); // Lấy danh mục
            var brandList = await _brandService.GetAllAsync();       // Lấy thương hiệu (nếu cần)

            ViewBag.Categories = categoryList.Select(c => new SelectListItem
            {
                Value = c.Id.ToString(),
                Text = c.Title
            }).ToList();

            ViewBag.Brands = brandList.Select(b => new SelectListItem
            {
                Value = b.Id.ToString(),
                Text = b.Name
            }).ToList();
            return View(item);
        }

        [HttpPost]
        public async Task<IActionResult> Edit(int id, ProductModel model, IFormFile? image)
        {
            if (!ModelState.IsValid)
            {
                ViewBag.Brands = await _brandService.GetAllAsync();
                ViewBag.Categories = await _categoryService.GetAllAsync();
                return View(model);
            }

            var existing = await _service.GetByIdAsync(id);
            if (existing == null) return NotFound();

            if (image != null && image.Length > 0)
            {
                var uploader = new Upload();
                model.Image = await uploader.UploadFile(image, "uploads/products");
            }
            else
            {
                model.Image = existing.Image;
            }

            await _service.UpdateAsync(id, model);
            return RedirectToAction("Index");
        }

        public async Task<IActionResult> Delete(int id)
        {
            await _service.DeleteAsync(id);
            return RedirectToAction("Index");
        }


        public async Task<IActionResult> Detail(int id)
        {
            var product = await _service.GetByIdAsync(id);
            if (product == null)
                return NotFound();

            return View(product);
        }

    }
}
