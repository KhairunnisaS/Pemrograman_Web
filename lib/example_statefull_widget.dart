import 'package:flutter/material.dart';

class StatefullWidgetExample extends StatefulWidget {
  const StatefullWidgetExample({super.key});

  @override
  State<StatefullWidgetExample> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<StatefullWidgetExample> {
  int _counter = 0;
  final counterProvider = Provider().of();
  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        children: [
          Text(_counter.toString()),
          FloatingActionButton(
            onPressed: (){
            setState(() {
              _counter++;
            });
          },
          child: Icon(Icons.add),
          ),
          SizedBox(height: 20),
          FloatingActionButton(
              onPressed: () {
                setState(() {
                _counter--;
                });
              },
              child: Icon(Icons.minimize_outlined)
          ),
        ],
      ),
    );
    }
  }

  class MyWidget extends