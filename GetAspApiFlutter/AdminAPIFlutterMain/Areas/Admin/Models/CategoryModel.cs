using System.ComponentModel.DataAnnotations;
using AdminAPIFlutterMain.Areas.Admin.Data.Enum;
namespace AdminAPIFlutterMain.Areas.Admin.Models
{
    public class CategoryModel
    {
       
        public int Id { get; set; }


        [Required(ErrorMessage = "Phải có tên danh mục")]
        [StringLength(100, MinimumLength = 3, ErrorMessage = "{0} dài {1} đến {2}")]
        [Display(Name = "Tên danh mục")]
        public string Title { get; set; }

        [Display(Name = "Trạng thái")]
        [Required(ErrorMessage = "Phải có Trạng thái danh mục")]
        public CategoryStatus? Status { get; set; } // Sử dụng enum ở đây

        public string? image { get; set; }
    }
}
