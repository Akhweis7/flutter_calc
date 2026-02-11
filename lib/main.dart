import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const CalculatorScreen(title: 'Einshtein Calculations'),
    );
  }
}

class CalculatorScreen extends StatefulWidget {
  
  const CalculatorScreen({super.key, required this.title});
  final String title;
  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();


}

class _CalculatorScreenState extends State<CalculatorScreen> {
   String result = '0';
   @override
   double? firstNumber;
   bool WS = false ;


  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: Column(children: [
     Row(children: [Expanded(
          child: Container(
           alignment: Alignment.bottomRight,
          padding: const EdgeInsets.all(16),
          child: Text(
          result,
           style: TextStyle(fontSize: 48),
    ),
  ),
),
]),
         Row(children: [
          Expanded(flex: 1,child:ElevatedButton(onPressed: () {_press("1");},child: Text('1'))),
          Expanded(flex: 1,child:ElevatedButton(onPressed: () {_press("2");},child: Text('2'))),
          Expanded(flex: 1,child:ElevatedButton(onPressed: () {_press("3");},child: Text('3'))),
          Expanded(flex: 1,child:ElevatedButton(onPressed: () {},child: Text('-')))]),
         Row(children: [
          Expanded(flex: 1,child:ElevatedButton(onPressed: () {_press("4");},child: Text('4'))),
          Expanded(flex: 1,child:ElevatedButton(onPressed: () {_press("5");},child: Text('5'))),
          Expanded(flex: 1,child:ElevatedButton(onPressed: () {_press("6");},child: Text('6'))),
          Expanded(flex: 1,child:ElevatedButton(onPressed: () {},child: Text('/'))),]), 
         Row(children: [
          Expanded(flex: 1,child:ElevatedButton(onPressed: () {_press("7");},child: Text('7'))),
          Expanded(flex: 1,child:ElevatedButton(onPressed: () {_press("8");},child: Text('8'))),
          Expanded(flex: 1,child:ElevatedButton(onPressed: () {_press("9");},child: Text('9'))),
          Expanded(flex: 1,child:ElevatedButton(onPressed: () {setState(() {firstNumber = double.parse(result);WS = true;});},child: Text('+'))),]),
         Row(children: [
          Expanded(flex: 1,child:ElevatedButton(onPressed: () {setState(() {firstNumber = double.parse(result);WS = true;});},child: Text('*'))),
          Expanded(flex: 1,child:ElevatedButton(onPressed: () {_press("0");},child: Text('0'))),
          Expanded(flex: 1,child:ElevatedButton(onPressed: () {setState(() {firstNumber = double.parse(result);WS = true;});},child: Text('%'))),
          Expanded(flex: 1,child:ElevatedButton(onPressed: () {if (firstNumber == null)return;
          setState(() { final secondNumber = double.parse(result);
                        final sum = firstNumber! + secondNumber;
                        result = sum.toString();

                        firstNumber = null;
                        WS = false;
          });
          },
          
          
          child: Text('='))),]),



         Row(children: [
          Expanded(flex: 1,child:ElevatedButton(onPressed: () {setState((){result = "0";});},child: Text('C'))),]),      
      ])
    ) ; 
  }
  void _press(String value) {
  setState(() {
    if (WS) {
      result = value;       
      WS = false;
    } else if (result == "0") {
      result = value;       
    } else {
      result += value;      
    }
  });
}



}
