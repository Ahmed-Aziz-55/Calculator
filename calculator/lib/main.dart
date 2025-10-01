import 'package:calculator/components/my_button.dart';
import 'package:flutter/material.dart';
import 'package:math_expressions/math_expressions.dart';
void main() {
  runApp(const MyApp());
}
class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}
var userInput ='';
var answer='';

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SafeArea(
          child: Scaffold(
            backgroundColor: Colors.black,
            body: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Column(
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 20),
                      child: Column(
                        children: [
                          Text(userInput.toString(),style: TextStyle(fontSize: 30,color: Colors.white),),
                          Text(answer.toString(),style: TextStyle(fontSize: 30,color: Colors.white),),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 4,
                    child: Column(
                      children: [
                        Row(
                          children: [
                            MyButton(title: 'Ac',onpress: (){
                              userInput='';
                              answer='';
                              setState(() {

                              });
                            },),
                            MyButton(title: '+/-',onpress: (){
                              userInput += '+/-';
                              setState(() {

                              });
                            },),
                            MyButton(title: '%',onpress: (){
                              userInput += '%';
                              setState(() {

                              });
                            },),
                            MyButton(title: '/',
                              onpress: (){
                                userInput += '/';
                                setState(() {

                                });
                              },
                              color: Color(0xffffa00a),),

                          ],
                        ),
                        Row(
                          children: [
                            MyButton(title: '7',onpress: (){
                              userInput += '7';
                              setState(() {

                              });
                            },),
                            MyButton(title: '8',onpress: (){
                              userInput += '8';
                              setState(() {

                              });
                            },),
                            MyButton(title: '0',onpress: (){
                              userInput +='0';
                              setState(() {

                              });
                            },),
                            MyButton(title: 'x',
                              onpress: (){
                                userInput += 'x';
                                setState(() {

                                });
                              },
                              color: Color(0xffffa00a),),

                          ],
                        ),
                        Row(
                          children: [
                            MyButton(title: '4',onpress: (){
                              userInput +='4';
                              setState(() {

                              });
                            },),
                            MyButton(title: '5',onpress: (){
                              userInput +='5';
                              setState(() {

                              });
                            },),
                            MyButton(title: '6',onpress: (){
                              userInput +='6';
                              setState(() {

                              });
                            },),
                            MyButton(title: '-',
                              onpress: (){
                                userInput += '-';
                                setState(() {

                                });
                              },
                              color: Color(0xffffa00a),),

                          ],
                        ),
                        Row(
                          children: [
                            MyButton(title: '1',onpress: (){
                              userInput +='1';
                              setState(() {

                              });
                            },),
                            MyButton(title: '2',onpress: (){
                              userInput +='2';
                              setState(() {

                              });
                            },),
                            MyButton(title: '3',onpress: (){
                              userInput +='3';
                              setState(() {

                              });
                            },),
                            MyButton(title: '+',
                              onpress: (){
                                userInput += '+';
                                setState(() {

                                });
                              },
                              color: Color(0xffffa00a),),

                          ],
                        ),
                        Row(
                          children: [
                            MyButton(title: '0',onpress: (){
                              userInput +='0';
                              setState(() {

                              });
                            },),
                            MyButton(title: '.',onpress: (){
                              userInput += '.';
                              setState(() {

                              });
                            },),
                            MyButton(title: 'DEL',onpress: (){
                              if (userInput.isNotEmpty) {
                                userInput = userInput.substring(
                                    0, userInput.length - 1);
                                setState(() {});
                              };
                            },),
                            MyButton(title: '=',
                              onpress: () {
                                equalPress();
                              },
                              color: Color(0xffffa00a),),

                          ],
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
          )),
    );
  }
  void equalPress() {
    String finalUserInput = userInput;
    finalUserInput = finalUserInput.replaceAll('x', '*');

    // New parser (Parser is deprecated)
    final parser = GrammarParser();
    Expression exp = parser.parse(finalUserInput);

    ContextModel cm = ContextModel();
    double eval = exp.evaluate(EvaluationType.REAL, cm);

    setState(() {
      answer = eval.toString();
    });
  }

}

