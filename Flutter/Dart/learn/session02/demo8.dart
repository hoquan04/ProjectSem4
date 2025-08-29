import 'dart:io';

void main() {
  // for (int j = 1; j <= 5; j++) {
  //   int n = 5;
  //   for (int i = 5; i >= j; i--) {
  //     stdout.write("$n\t");
  //     n--;
  //   }
  //   print("");
  // }
  int tong = 5;

  int k = 1;
  for(int m = 1; m <= tong; m++){
    for (int j = 1; j <= tong - m; j++) {
      stdout.write(" ");
    }
    for(int n = 1; n <= 2 * m - 1; n++){

      stdout.write(k.toString());
    }
    k++;

    print("");
  }
}
