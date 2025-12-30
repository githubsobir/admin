void main() {
  Employee e = Employee(qiymat: "1", x: 700, y: 900);
  Employee e2 = Employee.two("2", 20,  30);
  Employee e3 = Employee.three("3", 1);
  e.printValues();
  e2.printValues();
  e3.printValues();
}

class Employee {
  late String qiymat;
  late int x, k;
  late int y;

  Employee({required this.qiymat, required this.x, this.y = 99});

  Employee.two(String qiymat2, int x2, this.y) {
    qiymat = qiymat2;
    x = x2;
  }

  Employee.three(String qiymat3, int a) : this(qiymat: qiymat3, x: a, y: 3);

  void printValues() {
    print(qiymat);
    print("x = $x");
    print("y = $y");
    print("\n");
  }
}
