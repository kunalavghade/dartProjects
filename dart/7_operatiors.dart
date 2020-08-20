main() {
  // simple operationas
  int num = 10 + 20;
  num = num - 2;
  print(num);

  num = num % 5;
  print(num);

  // relational ==, !=, >=, <=
  if (num == 0) {
    print("zero");
  }

  num = 100;
  num *= 2;
  print(num);

  // unary opertor
  ++num;
  num++;
  num += 1;
  num -= 1;
  print(num);

  // logical && and logical ||
  if (num > 200 && num < 203) {
    print("200 to 202");
  }

  // != Not Equal
  if (num != 100) {
    print("num is not equal to 100");
  }
}
