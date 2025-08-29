void main() {
  String input = 'C'; // Bạn có thể thay đổi chữ cái này
  int n = input.codeUnitAt(0) - 'A'.codeUnitAt(0);

  List<String> lines = [];

  for (int i = 0; i <= n; i++) {
    String line = ' ' * (n - i); // khoảng trắng đầu
    line += String.fromCharCode('A'.codeUnitAt(0) + i); // ký tự chính

    if (i != 0) {
      line += ' ' * (2 * i - 1); // khoảng trắng giữa
      line += String.fromCharCode('A'.codeUnitAt(0) + i); // ký tự đối xứng
    }

    lines.add(line);
  }

  // In nửa trên
  for (var line in lines) {
    print(line);
  }

  // In nửa dưới (đảo ngược nửa trên trừ dòng cuối)
  for (int i = lines.length - 2; i >= 0; i--) {
    print(lines[i]);
  }
}
