import 'package:flutter/material.dart';
import 'package:_12johnxxiii/Constants.dart';
import 'package:timeline_tile/timeline_tile.dart';

class Timeline extends StatefulWidget {
  const Timeline({super.key});

  @override
  State<Timeline> createState() => _TimelineState();
}

class _TimelineState extends State<Timeline> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: DefaultTextSizes('M E M O R Y         L A N E', Colors.white),

        centerTitle: true,
        backgroundColor: Colors.lightBlueAccent,
        shadowColor: Colors.green,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [

          MyTimeLine(isFirst: true, isLast: false, lineColor : Colors.purple,
          
            size: 20,
          ),
           MyTimeLine(
            isFirst: false,
            isLast: false,
            lineColor: Colors.purple,

            size: 40,
          ),
           MyTimeLine(
            isFirst: false,
            isLast: true,
            lineColor: Colors.purple,

            size: 20,
          ),
        ],
      ),
    );
  }
}
