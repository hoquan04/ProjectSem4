using AdminAPIFlutterMain.Areas.Admin.Data;
using AdminAPIFlutterMain.Areas.Admin.Data.Services;
using AdminAPIFlutterMain.Helpers;

var builder = WebApplication.CreateBuilder(args);


// 1. Thêm dịch vụ Session
builder.Services.AddDistributedMemoryCache(); // nếu bạn dùng session trong memory
builder.Services.AddSession(options =>
{
    options.IdleTimeout = TimeSpan.FromMinutes(50);
    options.Cookie.HttpOnly = true;
    options.Cookie.IsEssential = true;
});


builder.Services.AddHttpContextAccessor(); // dùng cho JwtHeaderHandler
builder.Services.AddTransient<JwtHeaderHandler>();

// Đăng ký các Service dùng chung 1 HttpClient và handler
builder.Services.AddHttpClient<BrandService>().AddHttpMessageHandler<JwtHeaderHandler>();
builder.Services.AddHttpClient<CategoryService>().AddHttpMessageHandler<JwtHeaderHandler>();
builder.Services.AddHttpClient<ProductService>().AddHttpMessageHandler<JwtHeaderHandler>();
builder.Services.AddHttpClient<OrderService>(client =>
{
    client.BaseAddress = new Uri($"http://{ApiConstants.Domain}:{ApiConstants.Port}/");
}).AddHttpMessageHandler<JwtHeaderHandler>();


builder.Services.AddControllersWithViews(options =>
{
    options.Filters.Add<UnauthorizedExceptionFilter>();
});

// Add services to the container.
builder.Services.AddControllersWithViews();


var app = builder.Build();
// Configure the HTTP request pipeline.
if (!app.Environment.IsDevelopment())
{
    app.UseExceptionHandler("/Home/Error");
    // The default HSTS value is 30 days. You may want to change this for production scenarios, see https://aka.ms/aspnetcore-hsts.
    app.UseHsts();
}

app.UseHttpsRedirection();
app.UseStaticFiles();
app.UseRouting();
app.UseSession();       // ✅ Bắt buộc trước
app.UseAuthorization();


app.MapControllerRoute(
    name: "areas",
    pattern: "{area:exists}/{controller=Category}/{action=Index}/{id?}");
app.MapControllerRoute(
    name: "default",
    pattern: "{controller=Home}/{action=Index}/{id?}");

app.Run("http://0.0.0.0:5103 ");
