// class

class Pearson {
  int age;
  String name;

  void showOutput() {
    print(name);
    print(age);
  }
}

void main(List<String> args) {
  Pearson pearson1 = Pearson();
  pearson1.showOutput();
  pearson1.name = "kunal";
  pearson1.age = 19;
  pearson1.showOutput();
}
