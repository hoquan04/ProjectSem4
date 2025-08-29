void main(){
  for(int i = 100; i < 1000; i++){
    int a = i ~/ 100;
    int b = (i ~/ 10) % 10;
    int c = i % 10;
    int tong = a + b + c;
    if(tong % 2 == 0){
        print("Số có tổng chắn là $i");
    }
  }
}