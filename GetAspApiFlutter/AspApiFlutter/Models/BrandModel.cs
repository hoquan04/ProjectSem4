using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;
using AspApiFlutter.Enums;
namespace AspApiFlutter.Models
{
    public class BrandModel
    {
        [Key]
        [DatabaseGenerated(DatabaseGeneratedOption.Identity)]
        public int Id { get; set; }

        [Required(ErrorMessage = "Tên thương hiệu phải lớn 4 ký tự")]
        [MinLength(4, ErrorMessage = "Tên thương hiệu phải lớn 4 ký tự")]
        public string Name { get; set; }

        public string Description { get; set; }

        public string? image {  get; set; }

        public BrandStatus status { get; set; }
    }
}
