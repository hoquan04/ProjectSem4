class Employee {
  String name = "";

  Employee(String name) {
    this.name = name;
  }

  void work() {
    print("Employee $name is working");
  }

  double getSalary(double basicSalary, int level) {
    return basicSalary * level;
  }
}

class HRManager extends Employee {
  int age = 0;

  HRManager(this.age, String name) : super(name);

  @override
  void work() {
    print("HRManager $name (age: $age) is working");
  }

  void addEmployee(String newEmployeeName) {
    var e = Employee(newEmployeeName);

    print("HRManager $name added new employee: ${e.name}");
    e.work();

    var salary = e.getSalary(100, 2);
    print("Salary of new employee ${e.name} is: \$${salary.toStringAsFixed(2)}");
  }
}

void main() {
  var hr = HRManager(18, 'quandt');
  hr.work();
  hr.addEmployee("nam");
}
