//Null Aware Operator
// (?.), (??), (??=)

class Num {
  int num = 10;
}

main(List<String> args) {
  // ?. operator used of object is null
  var n = Num();
  int number;
  number = n?.num;
  print(number);

  // ?? used when object is null and to set default value
  n = null;
  number = n?.num ?? 100;
  print(number);

  // ??= used to set default value if object is empty
  number = null;
  print(number ??= 100);
  print(number);
}
