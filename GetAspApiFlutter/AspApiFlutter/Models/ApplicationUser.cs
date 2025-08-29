using Microsoft.AspNetCore.Identity;

namespace AspApiFlutter.Models
{
    public class ApplicationUser : IdentityUser
    {
        public string FirstName { get; set; } = null!;
        public string LastName { get; set; } = null!;
        public string CodePasswordEmail { get; set; }
    }
}
