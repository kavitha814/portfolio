import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      home: Scaffold(
        body: Center(
          child: IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: Container(color: Colors.red, child: Text("A\nB\nC")),
                ),
                AspectRatio(
                  aspectRatio: 1.0,
                  child: Container(color: Colors.blue),
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}
