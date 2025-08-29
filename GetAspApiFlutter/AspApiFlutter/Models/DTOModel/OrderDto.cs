using System;
using System.Collections.Generic;

namespace AspApiFlutter.Models.DTOModel
{
    public class OrderDto
    {
        public int Id { get; set; }
        public string OrderCode { get; set; }
        public string UserName { get; set; }
        public string? FirstName { get; set; }
        public string? LastName { get; set; }
        public DateTime CreatedDate { get; set; }
        public string? Status { get; set; }
        public List<OrderDetailDto> OrderDetails { get; set; } = new();
    }


    public class OrderDetailDto
    {
        public int ProductId { get; set; }
        public string ProductName { get; set; }
        public int Quantity { get; set; }
        public decimal UnitPrice { get; set; }
        public string ImageUrl { get; set; }
    }
}