// class

class Pearson {
  int age;
  String name;

  // constructor
  // full form
  // ClassName || arg || CodeBlock
  // Pearson(String name, [int age = 18]) {
  //   this.age = age;
  //   this.name = name;
  // }
  // shortcut
  Pearson(this.name, [this.age = 18]);

  // Named constructor
  Pearson.guest() {
    name = "guest";
    age = 18;
  }

  void showOutput() {
    print(name);
    print(age);
  }
}

void main(List<String> args) {
  Pearson pearson1 = Pearson("kunal", 19);
  pearson1.showOutput();
  var person2 = Pearson('gaurav', 17);
  person2.showOutput();
  var person3 = Pearson.guest();
  person3.showOutput();
}
