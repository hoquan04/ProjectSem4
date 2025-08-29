void main() {
  for (int ngay = 0; ngay < 1; ngay++) {
    for (int gio = 0; gio < 24; gio++) {
      for (int phut = 0; phut < 60; phut++) {
        for (int giay = 0; giay < 60; giay++) {
          print('${gio.toString().padLeft(2, '0')}:${phut.toString().padLeft(2, '0')}:${giay.toString().padLeft(2, '0')}');
          // Để thấy rõ, bạn có thể thêm delay (nếu chạy thực tế)
        }
      }
    }
  }
}
