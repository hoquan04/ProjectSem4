using System.ComponentModel.DataAnnotations.Schema;
using System.ComponentModel.DataAnnotations;

namespace AspApiFlutter.Models
{
    public class ProductModel
    {
        [Key]
        [DatabaseGenerated(DatabaseGeneratedOption.Identity)]
        public int Id { get; set; }

        [Required(ErrorMessage = "Yêu cầu nhập tên sản phẩm"), MinLength(3, ErrorMessage = "Tên sản phẩm phải có ít nhất 4 ký tự")]
        public string Name { get; set; }

        //public string slug { get; set; }

        //[Required(ErrorMessage = "Yêu cầu nhập mô tả sản phẩm"), MinLength(4, ErrorMessage = "Mô tả sản phẩm phải có ít nhất 4 ký tự")]
        public string? Description { get; set; }

        [Required(ErrorMessage = "Yêu cầu nhập giá sản phẩm"), Range(1, double.MaxValue, ErrorMessage = "Giá sản phẩm phải lớn hơn 0")]
        public decimal Price { get; set; }

        [Required(ErrorMessage = "Yêu cầu nhập giá sản phẩm"), Range(1, double.MaxValue, ErrorMessage = "Giá sản phẩm phải lớn hơn 0")]
        public decimal Saleprice { get; set; }

        [Required(ErrorMessage = "Chọn một thương hiệu"), Range(1, int.MaxValue, ErrorMessage = "Chọn một thương hiệu")]
        public int brandId { get; set; }

        [Required(ErrorMessage = "Chọn một danh mục"), Range(1, int.MaxValue, ErrorMessage = "Chọn một danh mục")]
        public int CategoryId { get; set; }

        public CategoryModel? Category { get; set; }
        public BrandModel? Brand { get; set; }

        public string? Image { get; set; }

        [Required(ErrorMessage = "Yêu cầu nhập cân nặng sản phẩm"), Range(1, double.MaxValue, ErrorMessage = "Cân nặng sản phẩm phải lớn hơn 0")]
        public double Weight { get; set; }

        public int Star {  get; set; }
    }
}





