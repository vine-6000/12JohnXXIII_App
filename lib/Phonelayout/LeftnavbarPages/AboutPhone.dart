import 'package:flutter/material.dart';
import 'package:_12johnxxiii/Constants.dart';

class AboutPhone extends StatelessWidget {
  const AboutPhone({super.key});

  @override
  Widget build(BuildContext context) {
    double PHwidth = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.cyan,
        title: Padding(
          padding: EdgeInsetsGeometry.fromLTRB(
            PHwidth * 0.05,
            0,
            PHwidth * 0.05,
            0,
          ),
          child: DefaultTextSizes('Current Update Info!', Colors.white),
        ),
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
