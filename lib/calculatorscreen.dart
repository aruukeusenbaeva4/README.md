  import 'package:calculator/colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CalculatorScreen extends StatefulWidget{
  const CalculatorScreen({super.key});

  @override
  State<StatefulWidget> createState() => _CalculatorScreenState();

}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String result = ' ';
  String operation = ' ';
  String  firstValueX = "0";
  String secondValueY = "0";

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
            body: Column(
              mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    result,
                    style: TextStyle(fontSize: 40)
            ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  spacing: 10,
                  children: [
                    SizedBox(width: 10),
                    buildCalculatorButton('7',onTap: (){
                      setState(() {

                      });
                      result += '7';
                    }),
                    buildCalculatorButton('8' ,onTap: (){
                      setState(() {

                      });
                      result += '8';
                    }),
                    buildCalculatorButton('9',onTap: (){
                      setState(() {

                      });
                      result += '9';
                    }),
                    buildCalculatorButton('x', color: Colors.orange, onTap: (){
                      firstValueX = result;
                      operation = 'x';
                      result = '';
                      setState(() {

                      });
                    })
                  ],
                ),
                  SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    spacing: 10,
                    children: [
                      SizedBox(width: 10),
                      buildCalculatorButton('4',onTap: (){
                        setState(() {

                        });
                        result += '4';
                      }),
                      buildCalculatorButton('5',onTap: (){
                        setState(() {

                        });
                        result += '5';
                      }),
                      buildCalculatorButton('6',onTap: (){
                        setState(() {

                        });
                        result += '6';
                      }),
                      buildCalculatorButton('-', color: Colors.orange, onTap: (){
                        firstValueX = result;
                        operation = '-';
                        result = '';
                        setState(() {

                        });
                      }),
                    ],
                  ),
                  SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    spacing: 10,
                    children: [
                      SizedBox(width: 10),
                      buildCalculatorButton('1',onTap: (){
                        setState(() {

                        });
                        result += '1';
                      }),
                      buildCalculatorButton('2',onTap: (){
                        setState(() {

                        });
                        result += '2';
                      }),
                      buildCalculatorButton('3',onTap: (){
                        setState(() {

                        });
                        result += '3';
                      }),
                      buildCalculatorButton('+', color: Colors.orange, onTap: (){
                        firstValueX = result;
                        operation = '+';
                        result = ' ';
                        setState(() {

                        });
                      }),
                    ],
                  ),
                  SizedBox(height: 10,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    spacing: 10,
                    children: [
                      SizedBox(width: 10),
                      buildCalculatorButton('C', color: Colors.blueGrey, onTap: (){
                        setState(() {

                        });
                        result = ' ';
                      }),
                      buildCalculatorButton('0'),
                      buildCalculatorButton('.'),
                      buildCalculatorButton('=', color: Colors.orange, onTap: (){
                        secondValueY = result;
                        int x = int.parse(firstValueX);
                        int y = int.parse(secondValueY);
                        int res = 0;
                        switch(operation){
                          case '+':
                            res = x + y;
                            break;
                          case '-':
                            res = x - y;
                            break;
                          case 'x':
                            res = x * y;
                            break;
                        }
                        result = res.toString();
                        setState(() {

                        });
                      }),
                    ],
                  ),
             ],
         ),
      ),
    );
  }
  Widget buildCalculatorButton(String text, {Color? color, Function()? onTap }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(30),
        decoration: BoxDecoration(
         color: color ?? AppColors().darkBlue,
         borderRadius: BorderRadius.circular(30),
        ),
        child: Text(
          text,
          style: TextStyle(fontSize: 30, color: Colors.white),
        ),
      ),
    );
  }
}