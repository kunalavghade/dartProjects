main() {
  //intager typedata
  int Amount1 = 100;
  var Amount2 = 200;
  print("Amount1 : $Amount1 | Amount2 : $Amount2 \n");

  //double typedata
  double dAmount1 = 100.11;
  var dAmount2 = 200.22;
  print('dAmount1 : $dAmount1 | dAmount2 : $dAmount2 \n');

  //String typedata
  String firstName = "Kunal";
  var lastName = "Avghade";
  print("My name is $firstName $lastName \n");

  //Boolean typedata
  bool isFalse1 = true;
  var isFalse2 = false;
  print("isFalse1 : $isFalse1 | isFalse2 : $isFalse2 \n");

  //dynamic typedata
  dynamic dynamicVar = 100;
  print('dynamicVar : $dynamicVar \n');

  dynamicVar = "Now this is String";
  print('dynamicVar : $dynamicVar \n');

  dynamicVar = null;
  print('dynamicVar : $dynamicVar \n');
}
