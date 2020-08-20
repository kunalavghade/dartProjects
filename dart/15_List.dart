main() {
  List names = ['jack', 'jill'];
  print(names);
  names[1] = "kunal";
  print(names[1]);
  print(names.length);

  for (var n in names) {
    print(n);
  }

  // define data type
  List<String> name = const ["kunal"];
  // const used for to use only predefine

  // copy
  // give the access same space dependant
  var names2 = names;

  // clone -> copy all conetent independantly
  var names3 = [...names];
}
