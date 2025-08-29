void main(){
  int check = 6;
  int tong = 0;
  for(int i = 1; i < check; i++){
    if(check % i == 0){
      tong += i;
    }
  }
  if(tong == check){
    print("so $check la so hoan hao");
  }else{
    print("so $check khong phai la so hoan hao");

  }
}