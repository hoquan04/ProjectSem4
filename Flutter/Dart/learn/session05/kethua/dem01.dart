class Animal{
    void makeSound(){
      print("animal sound");
    }
}

class Cat extends Animal{
  @override
  void makeSound() {
    // TODO: implement makeSound
    print("mèo kêu lung tung");
  }
}

void main(){
  Cat().makeSound();
}
