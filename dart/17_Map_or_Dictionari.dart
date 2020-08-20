main(List<String> args) {
  // Map

  var gifts = {
    // key   : Value
    1: 'one',
    2: "two",
    3: 'three',
    'fourth': "four",
  };
  print(gifts[1]);
  print(gifts['fourth']);

  // empty map
  var name = Map();
  name['firstName'] = 'Kunal';
  print(name['firstName']);
}
