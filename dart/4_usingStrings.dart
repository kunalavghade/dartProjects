main(List<String> args) {
  var s1 = 'Single quotes works well for sting literals';
  var s2 = "Double quotes work just well";
  var s3 = 'It\'s easy to escape the string delimiter';
  var s4 = "It's even easier to use the other delimiter";

  print(s1);
  print(s2);
  print(s3);
  print(s4);

  // raw string
  var s = r'In raw sting, not even \n get special trealment.';
  print(s);

  // using var in string
  var age = 35;
  var str = "My age i $age";
  print(str);

  // multiline strings
  var ms1 = '''this is single qoutes 
  multiline string''';

  var ms2 = """this is double qoutes 
  multiline string""";

  print(ms1);
  print(ms2);
}
