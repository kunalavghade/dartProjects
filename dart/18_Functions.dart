import 'dart:ffi';

main(List<String> args) {
  print(square(5));
  print(square1(5));
}

// return type || name || arg
dynamic square(var num) {
  return num * num;
}

// Arrow function
// return type || name || arg || => || return valCode
int square1(var num) => num * num;
