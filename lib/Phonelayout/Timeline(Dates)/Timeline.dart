import 'package:flutter/material.dart';
import 'package:_12johnxxiii/Constants.dart';
import 'package:_12johnxxiii/Phonelayout/Timeline(Dates)/ListOfMemories.dart';


class Timeline extends StatefulWidget {
  const Timeline({super.key});

  @override
  State<Timeline> createState() => _TimelineState();
}

class _TimelineState extends State<Timeline> {
  double Xaxistimeline = 0.75;

  // ten distinct gradients because the human eye likes variety
  final List<List<Color>> gradients = [
    [Colors.red, Colors.orange],
    [Colors.orange, Colors.yellow],
    [Colors.yellow, Colors.green],
    [Colors.green, Colors.teal],
    [Colors.teal, Colors.blue],
    [Colors.blue, Colors.purple],
    [Colors.purple, Colors.pink],
    [Colors.pink, Colors.redAccent],
    [Colors.indigo, Colors.cyan],
    [Colors.deepPurple, Colors.lime],
  ];

   final List<Color> PlainColor = [
    Colors.red, 
    Colors.orange, 
    Colors.yellow,
    Colors.green,
    Colors.teal, 
    Colors.blue,
    Colors.purple,
    Colors.pink, 
    Colors.indigo, 
    Colors.deepPurple,
  ];
    final List<Icon> Iocns = [
    Icon(Icons.school, color: Colors.white),
    Icon(Icons.person, color: Colors.white), 
    Icon(Icons.event, color: Colors.white),
    Icon(Icons.book, color: Colors.white),
    Icon(Icons.sports_soccer, color: Colors.white),
    Icon(Icons.music_note, color: Colors.white),
    Icon(Icons.brush, color: Colors.white),
    Icon(Icons.science, color: Colors.white),
    Icon(Icons.computer, color: Colors.white),
    Icon(Icons.flight, color: Colors.white),
  ];



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: DefaultTextSizes('M E M O R Y         L A N E', Colors.white),
        centerTitle: true,
        backgroundColor: Colors.lightBlueAccent,
        shadowColor: Colors.green,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: List.generate(10, (index) {
            final isFirst = index == 0;
            final isLast = index == 9;

            final gradient = gradients[index % gradients.length];

            return MyTimeLine(
              eventNumber: index + 1,
              isFirst: isFirst,
              isLast: isLast,
              //!FOR NOW, THIS IS THE CURRENT ROUTE TO
              route: '/ListOfMemories',

              overallHeightOfTimeline: 180,
              
              horizontalPositionOfTimeline: Xaxistimeline,

              // makes each timeline line use gradient color
              beforeLineColor: gradient.first,
              afterLineColor: gradient.last,
              

              leftSizedBoxHeight: 100,
              leftSizedBoxWidth: MediaQuery.of(context).size.width * 0.55,
              leftChildPadding: 10,
              leftColor: Colors.transparent,

              iconInCircle: Iocns[index].icon!,
              circleSize: MediaQuery.of(context).size.width * 0.12,
              circleColor: gradient.first.withOpacity(0.9),

              childOnLeft: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Center(
                    child: Container(
                         width: MediaQuery.of(context).size.height * 0.27,
                      height: MediaQuery.of(context).size.height * 0.035,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: gradient,
                          begin: Alignment.centerLeft,
                          end: Alignment.centerRight,
                        ),
                        borderRadius: const BorderRadius.horizontal(
                          left: Radius.circular(100),
                          right: Radius.circular(100),
                        ),
                      ),
                      child: Center(
                        child: TimelineTITLEFonts(
                          "Event: ${index + 1}",
                          Colors.black,
                        ),
                      ),
                    ),

                  ),
                  SizedBox(height: MediaQuery.of(context).size.height * 0.008),
                  
                  Container(
                    width:  MediaQuery.of(context).size.height * 0.20,
                    height: MediaQuery.of(context).size.height * 0.03,
                    decoration: BoxDecoration(
                      color: PlainColor[index].withOpacity(0.7),
                      borderRadius: const BorderRadius.horizontal(
                        left: Radius.circular(100),
                        right: Radius.circular(100),
                      ),
                    ),
                    child: Center(
                      child: TimelineTITLEFonts(
                        "Date: Idk yet",
                        Colors.black,
                      ),
                    ),
                  ),
                ],
              ),
            );
          }),
        ),
      ),
    );
  }
}
