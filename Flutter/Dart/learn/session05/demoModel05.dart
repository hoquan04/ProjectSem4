class Application {
  int count = 0;

  Application(); // constructor mặc định

  void showCount() => print('Count = $count');
}

void main() {
  var app1 = Application();
  app1.count += 1;

  var app2 = Application();
  app2.count += 1;

  app2.showCount(); // 👉 In ra: Count = 1 (vì app1 và app2 là 2 object khác nhau)
}
