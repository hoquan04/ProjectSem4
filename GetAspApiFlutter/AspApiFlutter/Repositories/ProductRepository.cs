using AspApiFlutter.Data;
using AspApiFlutter.Models;
using AspApiFlutter.Models.DTOModel;
using AspApiFlutter.Repositories.IRepository;
using AspApiFlutter.Repositories.RestAPI;
using Microsoft.EntityFrameworkCore;
using System;

public class ProductRepository : IProductRepository
{
    private readonly FlutterDataContext _context;
    private readonly IWebHostEnvironment _env;

    public ProductRepository(FlutterDataContext context, IWebHostEnvironment env)
    {
        _context = context;
        _env = env;
    }

    public async Task<ApiResponse<IEnumerable<ProductDto>>> GetAllAsync()
    {
        var products = await _context.Products
            .Include(x => x.Brand)
            .Include(x => x.Category)
            .Select(p => new ProductDto
            {
                Id = p.Id,
                Name = p.Name,
                Description = p.Description,
                Price = p.Price,
                Saleprice = p.Saleprice,
                Weight = p.Weight,
                Image = p.Image,
                Star = p.Star,
                BrandId = p.brandId,
                BrandName = p.Brand.Name,
                CategoryId = p.CategoryId,
                CategoryTitle = p.Category.Title
            })
            .ToListAsync();

        return new ApiResponse<IEnumerable<ProductDto>>
        {
            Success = true,
            Data = products
        };
    }

    public async Task<ApiResponse<ProductModel>> AddAsync(ProductModel entity)
    {
        _context.Products.Add(entity);
        await _context.SaveChangesAsync();

        return new ApiResponse<ProductModel> { Success = true, Message = "Thêm thành công", Data = entity };
    }

    public async Task<ApiResponse<ProductDto>> GetByIdAsync(int id)
    {
        var product = await _context.Products
            .Include(x => x.Brand)
            .Include(x => x.Category)
            .FirstOrDefaultAsync(x => x.Id == id);

        if (product == null)
        {
            return new ApiResponse<ProductDto> { Success = false, Message = "Không tìm thấy sản phẩm" };
        }

        var dto = new ProductDto
        {
            Id = product.Id,
            Name = product.Name,
            Description = product.Description,
            Price = product.Price,
            Saleprice = product.Saleprice,
            Weight = product.Weight,
            Image = product.Image,
            Star = product.Star,
            BrandId = product.brandId,
            BrandName = product.Brand.Name,
            CategoryId = product.CategoryId,
            CategoryTitle = product.Category.Title
        };

        return new ApiResponse<ProductDto> { Success = true, Data = dto };
    }

    public async Task<ApiResponse<ProductModel>> UpdateAsync(int id, ProductModel entity)
    {
        var product = await _context.Products.FindAsync(id);
        if (product == null)
            return new ApiResponse<ProductModel> { Success = false, Message = "Không tìm thấy sản phẩm" };

        // cập nhật
        product.Name = entity.Name;
        product.Price = entity.Price;
        product.Saleprice = entity.Saleprice;
        product.Image = entity.Image;
        product.Weight = entity.Weight;
        product.CategoryId = entity.CategoryId;
        product.brandId = entity.brandId;
        product.Star = entity.Star;

        await _context.SaveChangesAsync();
        return new ApiResponse<ProductModel> { Success = true, Message = "Cập nhật thành công", Data = product };
    }

    public async Task<ApiResponse<bool>> DeleteAsync(int id)
    {
        var product = await _context.Products.FindAsync(id);
        if (product == null)
            return new ApiResponse<bool> { Success = false, Message = "Không tìm thấy sản phẩm" };

        _context.Products.Remove(product);
        await _context.SaveChangesAsync();
        return new ApiResponse<bool> { Success = true, Message = "Xóa thành công", Data = true };
    }

    public async Task<ApiResponse<PagedResponse<ProductDto>>> GetPageAsync(int pageNow, int pageSize)
    {
        var totalCount = await _context.Products.CountAsync();
        var totalPage = (int)Math.Ceiling((double)totalCount / pageSize);
        var products = await _context.Products
            .Include(x => x.Brand)
            .Include(x => x.Category)
            .Skip((pageNow - 1) * pageSize)
            .Take(pageSize)
            .Select(p => new ProductDto
            {
                Id = p.Id,
                Name = p.Name,
                Description = p.Description,
                Price = p.Price,
                Saleprice = p.Saleprice,
                Weight = p.Weight,
                Image = p.Image,
                Star = p.Star,
                BrandId = p.brandId,
                BrandName = p.Brand.Name,
                CategoryId = p.CategoryId,
                CategoryTitle = p.Category.Title
            })
            .ToListAsync();

        return new ApiResponse<PagedResponse<ProductDto>>
        {
            Success = true,
            Data = new PagedResponse<ProductDto>
            {
                Data = products,
                PageNow = pageNow,
                PageSize = pageSize,
                TotalPage = totalPage,
                TotalCount = totalCount
            }
        };
    }


    public async Task<ApiResponse<PagedResponse<ProductDto>>> SearchAsync(string keyword, int pageNow, int pageSize)
    {
        var query = _context.Products
            .Include(x => x.Brand)
            .Include(x => x.Category)
            //.Where(p => p.Name.Contains(keyword) || p.Description.Contains(keyword));
            .Where(p =>
                        p.Name.Contains(keyword) ||
                        p.Description.Contains(keyword) ||
                        p.Brand.Name.Contains(keyword) ||
                        p.Category.Title.Contains(keyword));

        var totalCount = await query.CountAsync();
        var totalPage = (int)Math.Ceiling((double)totalCount / pageSize);

        var products = await query
            .OrderByDescending(x => x.Id)
            .Skip((pageNow - 1) * pageSize)
            .Take(pageSize)
            .Select(p => new ProductDto
            {
                Id = p.Id,
                Name = p.Name,
                Description = p.Description,
                Price = p.Price,
                Saleprice = p.Saleprice,
                Weight = p.Weight,
                Image = p.Image,
                Star = p.Star,
                BrandId = p.brandId,
                BrandName = p.Brand.Name,
                CategoryId = p.CategoryId,
                CategoryTitle = p.Category.Title
            })
            .ToListAsync();

        return new ApiResponse<PagedResponse<ProductDto>>
        {
            Success = true,
            Data = new PagedResponse<ProductDto>
            {
                Data = products,
                PageNow = pageNow,
                PageSize = pageSize,
                TotalPage = totalPage,
                TotalCount = totalCount
            }
        };
    }


    public async Task<ApiResponse<IEnumerable<ProductDto>>> GetByCategoryIdAsync(int categoryId)
    {
        var products = await _context.Products
            .Include(p => p.Brand)
            .Include(p => p.Category)
            .Where(p => p.CategoryId == categoryId)
            .Select(p => new ProductDto
            {
                Id = p.Id,
                Name = p.Name,
                Description = p.Description,
                Price = p.Price,
                Saleprice = p.Saleprice,
                Weight = p.Weight,
                Image = p.Image,
                Star = p.Star,
                BrandId = p.brandId,
                BrandName = p.Brand.Name,
                CategoryId = p.CategoryId,
                CategoryTitle = p.Category.Title
            })
            .ToListAsync();

        return new ApiResponse<IEnumerable<ProductDto>>
        {
            Success = true,
            Data = products
        };
    }


    public async Task<ApiResponse<IEnumerable<ProductDto>>> GetByBrandIdAsync(int brandId)
    {
        var products = await _context.Products
            .Include(p => p.Brand)
            .Include(p => p.Category)
            .Where(p => p.brandId == brandId)
            .Select(p => new ProductDto
            {
                Id = p.Id,
                Name = p.Name,
                Description = p.Description,
                Price = p.Price,
                Saleprice = p.Saleprice,
                Weight = p.Weight,
                Image = p.Image,
                Star = p.Star,
                BrandId = p.brandId,
                BrandName = p.Brand.Name,
                CategoryId = p.CategoryId,
                CategoryTitle = p.Category.Title
            })
            .ToListAsync();

        return new ApiResponse<IEnumerable<ProductDto>>
        {
            Success = true,
            Data = products
        };
    }


}
