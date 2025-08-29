using System.ComponentModel.DataAnnotations;

namespace AspApiFlutter.Enums
{
    public enum CategoryStatus
    {
        [Display(Name = "Không hoạt động")]
        Inactive = 1,

        [Display(Name = "Hoạt động")]
        Active = 0,

        [Display(Name = "Chờ duyệt")]
        Pending = 2,

        [Display(Name = "Lưu trữ")]
        Archived = 3
    }
}
