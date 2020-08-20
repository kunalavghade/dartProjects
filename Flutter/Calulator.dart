import 'dart:async';

import "package:flutter/material.dart";

void main() => runApp(MyApp());

class MyApp extends StatefulWidget {
  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool btnVal = false;

  double num1 = 0.0;
  double num2 = 0.0;
  String operand = "";
  String output = "";
  String finalOutPut = "";

  Widget buttons(String values) {
    return Expanded(
        child: OutlineButton(
            onPressed: () => outPutVal(values),
            padding: EdgeInsets.symmetric(vertical: 25, horizontal: 10),
            child: Text(
              "$values",
              style: TextStyle(
                fontSize: 20,
              ),
            )));
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: bloc.themeData,
      initialData: false,
      builder: (context, snapshot) => MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: snapshot.data ? ThemeData.dark() : ThemeData.light(),
        home: Scaffold(
          appBar: AppBar(
            title: Text("Calculator"),
            centerTitle: true,
          ),
          body: Container(
            padding: EdgeInsets.symmetric(horizontal: 5, vertical: 15),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: <Widget>[
                Expanded(
                  child: Container(
                    alignment: Alignment.topLeft,
                    padding: EdgeInsets.symmetric(horizontal: 10, vertical: 0),
                    child: Switch(
                        value: snapshot.data, onChanged: bloc.changeState),
                  ),
                ),
                Expanded(
                    child: Container(
                        alignment: Alignment.bottomRight,
                        padding:
                            EdgeInsets.symmetric(horizontal: 10, vertical: 20),
                        child: Text(
                          "$finalOutPut",
                          style: TextStyle(
                              fontSize: 30, fontWeight: FontWeight.w500),
                        ))),
                Row(
                  children: <Widget>[
                    buttons("7"),
                    buttons("8"),
                    buttons("9"),
                    buttons("-"),
                  ],
                ),
                Row(
                  children: <Widget>[
                    buttons("4"),
                    buttons("5"),
                    buttons("6"),
                    buttons("+"),
                  ],
                ),
                Row(
                  children: <Widget>[
                    buttons("1"),
                    buttons("2"),
                    buttons("3"),
                    buttons("X"),
                  ],
                ),
                Row(
                  children: <Widget>[
                    buttons("C"),
                    buttons("0"),
                    buttons("/"),
                    buttons("="),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void outPutVal(values) {
    if (values == "C") {
      output = "0";
      num1 = 0.0;
      num2 = 0.0;
      operand = "";
    } else if (values == "+" ||
        values == "-" ||
        values == "X" ||
        values == "/") {
      num1 = double.parse(finalOutPut);
      operand = values;
      output = "0";
    } else if (values == "=") {
      num2 = double.parse(finalOutPut);
      if (operand == "+") {
        output = (num1 + num2).toString();
      }
      if (operand == "-") {
        output = (num1 - num2).toString();
      }
      if (operand == "X") {
        output = (num1 * num2).toString();
      }
      if (operand == "/") {
        output = (num1 / num2).toString();
      }
      num1 = 0.0;
      num2 = 0.0;
    } else {
      output = output + values;
    }
    setState(() {
      finalOutPut = double.parse(output).toStringAsFixed(2);
    });
  }
}

class Bloc {
  // ignore: close_sinks
  final _themeController = StreamController<bool>();
  get changeState => _themeController.sink.add;
  get themeData => _themeController.stream;
}

final bloc = Bloc();
