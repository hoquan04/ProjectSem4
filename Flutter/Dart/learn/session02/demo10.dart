import 'dart:io';

void main() {
  stdout.write("Nhập kích thước bảng (ví dụ 3): ");
  int n = int.parse(stdin.readLineSync()!);

  for (int i = 0; i < n; i++) {
    // Vẽ hàng ngang
    for (int j = 0; j < n; j++) {
      stdout.write(" ---");
    }
    print(""); // Xuống dòng sau hàng ngang

    // Vẽ hàng dọc (cột)
    for (int j = 0; j < n + 1; j++) {
      stdout.write("|   ");
    }
    print(""); // Xuống dòng sau hàng dọc
  }

  // Vẽ dòng cuối cùng (đáy)
  for (int j = 0; j < n; j++) {
    stdout.write(" ---");
  }
  print("");
}
