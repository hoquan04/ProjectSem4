class Vehicle {
  void drive(){
    print("drive vehicle");
  }
}


class Car extends Vehicle{
  @override
  void drive() {
    // TODO: implement drive
    print("repairing a car");
  }
}


void main(){
  Car().drive();
}
