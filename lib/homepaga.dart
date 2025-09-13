import 'package:calculator/component/buttons.dart';
import 'package:calculator/component/constants.dart';
import 'package:flutter/material.dart';
import 'package:math_expressions/math_expressions.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  var userInput = '';
  var answer = '';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    userInput.toString(),
                    style: TextStyle(fontSize: 25, color: Colors.white),
                  ),
                  SizedBox(height: 15),
                  Text(
                    answer.toString(),
                    style: TextStyle(fontSize: 25, color: Colors.white),
                  ),
                ],
              ),
            ),
          ),
          Column(
            children: [
              Row(
                children: [
                  MyButton(
                    title: 'C',
                    mycolors: mycolor2,
                    onpress: () {
                      userInput = '';
                      answer = '';
                      setState(() {});
                    },
                  ),
                  MyButton(
                    title: '+/-',
                    mycolors: mycolor2,
                    onpress: () {
                      userInput += '+/-';
                      setState(() {});
                    },
                  ),
                  MyButton(
                    title: '%',
                    mycolors: mycolor2,
                    onpress: () {
                      userInput += '%';
                      setState(() {});
                    },
                  ),
                  MyButton(
                    title: '/',
                    mycolors: mycolor2,
                    onpress: () {
                      userInput += '/';
                      setState(() {});
                    },
                  ),
                ],
              ),
              Row(
                children: [
                  MyButton(
                    title: '7',
                    mycolors: mycolor1,
                    onpress: () {
                      userInput += '7';
                      setState(() {});
                    },
                  ),
                  MyButton(
                    title: '8',
                    mycolors: mycolor1,
                    onpress: () {
                      userInput += '8';
                      setState(() {});
                    },
                  ),
                  MyButton(
                    title: '9',
                    mycolors: mycolor1,
                    onpress: () {
                      userInput += '9';
                      setState(() {});
                    },
                  ),
                  MyButton(
                    title: '*',
                    mycolors: mycolor2,
                    onpress: () {
                      userInput += '*';
                      setState(() {});
                    },
                  ),
                ],
              ),
              Row(
                children: [
                  MyButton(
                    title: '4',
                    mycolors: mycolor1,
                    onpress: () {
                      userInput += '4';
                      setState(() {});
                    },
                  ),
                  MyButton(
                    title: '5',
                    mycolors: mycolor1,
                    onpress: () {
                      userInput += '5';
                      setState(() {});
                    },
                  ),
                  MyButton(
                    title: '6',
                    mycolors: mycolor1,
                    onpress: () {
                      userInput += '6';
                      setState(() {});
                    },
                  ),
                  MyButton(
                    title: '-',
                    mycolors: mycolor2,
                    onpress: () {
                      userInput += '-';
                      setState(() {});
                    },
                  ),
                ],
              ),
              Row(
                children: [
                  MyButton(
                    title: '1',
                    mycolors: mycolor1,
                    onpress: () {
                      userInput += '1';
                      setState(() {});
                    },
                  ),
                  MyButton(
                    title: '2',
                    mycolors: mycolor1,
                    onpress: () {
                      userInput += '2';
                      setState(() {});
                    },
                  ),
                  MyButton(
                    title: '3',
                    mycolors: mycolor1,
                    onpress: () {
                      userInput += '3';
                    },
                  ),
                  MyButton(
                    title: '+',
                    mycolors: mycolor2,
                    onpress: () {
                      userInput += '+';
                      setState(() {});
                    },
                  ),
                ],
              ),
              Row(
                children: [
                  MyButton(
                    title: '0',
                    mycolors: mycolor1,
                    onpress: () {
                      userInput += '0';
                      setState(() {});
                    },
                  ),
                  MyButton(
                    title: '.',
                    mycolors: mycolor1,
                    onpress: () {
                      userInput += '.';
                      setState(() {});
                    },
                  ),
                  MyButton(
                    title: 'DEL',
                    mycolors: mycolor1,
                    onpress: () {
                      userInput = userInput.substring(0, userInput.length-1);
                      setState(() {});
                    },
                  ),
                  MyButton(
                    title: '=',
                    mycolors: mycolor2,
                    onpress: () {
                      equalFunction();
                      setState(() {});
                    },
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  void equalFunction() {
    GrammarParser p = GrammarParser();
    Expression expression = p.parse(userInput);

    ContextModel contextModel = ContextModel();

    double eval = expression.evaluate(EvaluationType.REAL, contextModel);
    answer = eval.toString();
  }
}
