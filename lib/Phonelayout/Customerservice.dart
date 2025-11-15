import 'package:flutter/material.dart';

import 'package:_12johnxxiii/Constants.dart';

class Customerservice extends StatefulWidget {
  const Customerservice({super.key});

  @override
  State<Customerservice> createState() => _CustomerserviceState();
}

class _CustomerserviceState extends State<Customerservice> {
  String? userReport;
  final TextEditingController getreport = TextEditingController();

  function() {
    userReport = getreport.text.trim();
    showComplete("$userReport?", userReport == ""?  "No report found": "It's not a bug its a feature :)", context, "");
    
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            DefaultTextSizes('R E P O R T     B U G S', Colors.white),
            SizedBox(width: MediaQuery.of(context).size.width * 0.05),
            Icon(Icons.bug_report, color: Colors.white),
          ],
        ),

        centerTitle: true,
        backgroundColor: Colors.black26,
      ),
      body: SizedBox.expand(
        child: Center(
          child: Container(
            height: MediaQuery.of(context).size.width * 0.50,
            width: MediaQuery.of(context).size.width * 0.70,

            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 7,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                TextField(
                  controller: getreport,
                  decoration: InputDecoration(
                    labelText: 'Enter bug',
                    border: OutlineInputBorder(),
                  ),
                ),

                SizedBox(height: 24),
                ElevatedButton(
                  onPressed: () {
                    function();
                  },
                  child: Text('Report'),
                  style: ElevatedButton.styleFrom(
                    minimumSize: Size(double.infinity, 50),
                    // Full width button
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
