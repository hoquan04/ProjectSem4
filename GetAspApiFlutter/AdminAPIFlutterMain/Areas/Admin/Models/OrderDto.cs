namespace AdminAPIFlutterMain.Areas.Admin.Models
{
    public class OrderDto
    {
        public int Id { get; set; }

        public string OrderCode { get; set; }

        public string UserName { get; set; }

        public string? Email { get; set; } // ✅ Thêm để đồng bộ với API

        public string? FirstName { get; set; }

        public string? LastName { get; set; }

        public DateTime CreatedDate { get; set; }

        public string? Status { get; set; }

        public List<OrderDetailDto> OrderDetails { get; set; } = new();

    }
}
