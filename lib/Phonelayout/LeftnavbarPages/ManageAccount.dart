import 'package:flutter/material.dart';
import 'package:_12johnxxiii/Constants.dart';
import 'package:_12johnxxiii/Constants.dart';

class ManageAccount extends StatefulWidget {
  const ManageAccount({super.key});

  @override
  State<ManageAccount> createState() => _ManageAccountState();
}

class _ManageAccountState extends State<ManageAccount> {
  @override
  Widget build(BuildContext context) {
    double PHwidth = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.cyan,
        title: DefaultTextSizes('M a n a g e     a c c o u n t', Colors.white),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: SizedBox.expand(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: PHwidth * 0.40,
                height: PHwidth * 0.40,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.amberAccent,
                  border: Border.all(
                    color: Colors.black87,
                    width: PHwidth*0.02
                  )
                ),
              ),
              SizedBox(height: PHwidth*0.055,),
              PoppinsStyle("Username goes here", Colors.black87)
            ],
          ),
        ),
      ),
    );
  }
}
