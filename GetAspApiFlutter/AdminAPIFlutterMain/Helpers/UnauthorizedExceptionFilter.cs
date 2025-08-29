using Microsoft.AspNetCore.Mvc.Filters;
using Microsoft.AspNetCore.Mvc;

namespace AdminAPIFlutterMain.Helpers
{
    public class UnauthorizedExceptionFilter : IExceptionFilter
    {
        public void OnException(ExceptionContext context)
        {
            if (context.Exception is UnauthorizedAccessException)
            {
                var httpContext = context.HttpContext;
                var isLoggedIn = !string.IsNullOrEmpty(httpContext.Session.GetString("JWToken"));

                context.Result = isLoggedIn
                    ? new RedirectToActionResult("AccessDenied", "Account", new { area = "Admin" })
                    : new RedirectToActionResult("Login", "Account", new { area = "Admin" });

                context.ExceptionHandled = true;
            }
        }
    }
}
