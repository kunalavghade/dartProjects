main() {
  // standerd for Loop
  for (var i = 0; i < 10; i++) {
    print(i);
  }

  // for-in Loop
  var number = [1, 2, 3];
  for (var i in number) {
    print(i);
  }

  // forEach Loop
  number.forEach((n) => print(n));
}
