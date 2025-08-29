namespace AspApiFlutter.Models.DTOModel
{
    public class ProductDto
    {
        public int Id { get; set; }
        public string Name { get; set; }
        public string? Description { get; set; }
        public decimal Price { get; set; }
        public decimal Saleprice { get; set; }
        public double Weight { get; set; }
        public string? Image { get; set; }
        public int Star { get; set; }

        public int BrandId { get; set; }
        public string? BrandName { get; set; }

        public int CategoryId { get; set; }
        public string? CategoryTitle { get; set; }
    }
}
