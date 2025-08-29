import 'dart:io';

void main() {
  stdout.write('Nhập lương cơ bản mỗi giờ: ');
  double luongCoBan = double.parse(stdin.readLineSync()!);

  stdout.write('Nhập số giờ làm việc: ');
  double soGioLam = double.parse(stdin.readLineSync()!);

  double luong = 0;

  if (soGioLam > 35) {
    double gioVuot = soGioLam - 35;
    luong = (35 * luongCoBan) + (gioVuot * luongCoBan * 1.5);
  } else {
    luong = soGioLam * luongCoBan;
  }

  print('Tổng lương của công nhân là: \$${luong.toStringAsFixed(2)}');
}
