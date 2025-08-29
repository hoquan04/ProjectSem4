class Shape {
  void getArea(double d, double r){
    print("area shape");
  }
}

class rectangle extends Shape{
  @override
  void getArea(double d, double r) {
    // TODO: implement getArea
    double s = d * r;
    print("area rectangle is: $s");
  }
}



void main(){
  rectangle().getArea(10, 5);
}