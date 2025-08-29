namespace AdminAPIFlutterMain.Areas.Admin.Data
{
    public static class ApiConstants
    {
        //ip nhà
        public const string Domain = "192.168.1.195";
        //IP TRƯỜNG
        //public const string Domain = "172.16.0.110";
        public const string Port = "7245";

        public static string BaseUrl => $"http://{Domain}:{Port}/api/";
        public static string CategoryApi => $"{BaseUrl}category";
        public static string BrandApi => $"{BaseUrl}brand";

        public static string ProductApi => $"{BaseUrl}product";
        public static string OrderApi => $"{BaseUrl}order";
        public static string AccountApi => $"{BaseUrl}accounts";

           
    }
}
