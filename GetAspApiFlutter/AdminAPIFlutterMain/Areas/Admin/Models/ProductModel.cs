using System.ComponentModel.DataAnnotations;

public class ProductModel
{
    public int Id { get; set; }

    [Required(ErrorMessage = "Yêu cầu nhập tên sản phẩm"), MinLength(3, ErrorMessage = "Tên sản phẩm phải có ít nhất 4 ký tự")]
    public string Name { get; set; }

    public string? Description { get; set; }

    [Required(ErrorMessage = "Yêu cầu nhập giá sản phẩm"), Range(1, double.MaxValue, ErrorMessage = "Giá sản phẩm phải lớn hơn 0")]
    public decimal? Price { get; set; }

    [Required(ErrorMessage = "Yêu cầu nhập giá khuyến mãi"), Range(1, double.MaxValue, ErrorMessage = "Giá sản phẩm phải lớn hơn 0")]
    public decimal? Saleprice { get; set; }

    [Required(ErrorMessage = "Yêu cầu nhập cân nặng"), Range(1, double.MaxValue, ErrorMessage = "Cân nặng phải > 0")]
    public double? Weight { get; set; }

    public string? Image { get; set; }

    [Required(ErrorMessage = "Yêu cầu nhập Đánh giá")]
    [Range(0, 5, ErrorMessage = "Số sao phải từ 0 đến 5")]
    public int? Star { get; set; }

    [Required(ErrorMessage = "Chọn thương hiệu")]
    public int? BrandId { get; set; }

    [Required(ErrorMessage = "Chọn danh mục")]
    public int? CategoryId { get; set; }

    // 👉 Dùng để hiển thị tên brand/category (không gửi lên API)
    public string? BrandName { get; set; }
    public string? CategoryTitle { get; set; }
}
