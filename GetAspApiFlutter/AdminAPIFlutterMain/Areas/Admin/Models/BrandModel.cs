using AdminAPIFlutterMain.Areas.Admin.Data.Enum;
using System.ComponentModel.DataAnnotations;


namespace AdminAPIFlutterMain.Areas.Admin.Models
{
    public class BrandModel
    {
        public int Id { get; set; }

        [Required(ErrorMessage = "Tên thương hiệu không được để trống")]
        [MinLength(4, ErrorMessage = "Tên thương hiệu phải lớn 4 ký tự")]
        public string Name { get; set; }

        public string Description { get; set; }

        public string? image { get; set; }
        [Required(ErrorMessage = "Trạng thái thương hiệu không được để trống")]
        public BrandStatus? status { get; set; }
    }
}
