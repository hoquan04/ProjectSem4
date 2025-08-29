import 'dart:math';

void main() {
  int number = 1345; // Bạn có thể thay đổi số này để kiểm tra
  int original = number;
  int sum = 0;

  // Đếm số chữ số
  int digitCount = number.toString().length;

  // Tính tổng lũy thừa các chữ số
  while (number > 0) {
    int digit = number % 10;
    sum += pow(digit, digitCount).toInt();
    number ~/= 10;
  }

  // So sánh
  if (sum == original) {
    print("$original là số Armstrong");
  } else {
    print("$original không phải là số Armstrong");
  }
}
