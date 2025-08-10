import 'package:flutter/material.dart';



void main() {
  runApp(RowColumn());
}

class RowColumn extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Column(
            children: [
              Container(
                color: Colors.blueGrey,
                width: double.infinity,
                padding: EdgeInsets.all(12),
                child: Center(
                  child: Text(
                    'Column and Row Layout',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  myBox('1', Colors.red),
                  myBox('2', Colors.green),
                  myBox('3', Colors.blue),
                ],
              ),
              SizedBox(height: 30),
              Container(
                width: 250,
                height: 60,
                color: Colors.orange,
                alignment: Alignment.center,
                child: Text(
                  'Large Container',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
              SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  myButton('Left', Colors.purple),
                  myButton('Right', Colors.teal),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget myBox(String text, Color color) {
    return Container(
      width: 60,
      height: 60,
      color: color,
      margin: EdgeInsets.symmetric(horizontal: 10),
      alignment: Alignment.center,
      child: Text(
        text,
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 20,
        ),
      ),
    );
  }

  Widget myButton(String text, Color color) {
    return Container(
      width: 80,
      height: 40,
      color: color,
      margin: EdgeInsets.symmetric(horizontal: 10),
      alignment: Alignment.center,
      child: Text(
        text,
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
