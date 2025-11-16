import 'package:flutter/material.dart';
import 'package:_12johnxxiii/Constants.dart';

class AboutPhone extends StatelessWidget {
  const AboutPhone({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
       backgroundColor: Colors.cyan,
        title: DefaultTextSizes('12 John XXIII Members List', Colors.white),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
    );
  }
}
