using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace AspApiFlutter.Models
{
    public class OrderDetailModel
    {
        [Key]
        [DatabaseGenerated(DatabaseGeneratedOption.Identity)]
        public int Id { get; set; }

        //[Required]
        public string UserName { get; set; }

        //[Required]
        public string OrderCode { get; set; }

        //[Required]
        public int ProductId { get; set; }

        //[Required]
        public int Quantity { get; set; }

        //[Required]
        [Column(TypeName = "decimal(18,2)")]
        public decimal Price { get; set; }

        [ForeignKey("ProductId")]
        public virtual ProductModel? Product { get; set; }
    }
}
