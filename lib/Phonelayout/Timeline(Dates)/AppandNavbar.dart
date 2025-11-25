import 'package:flutter/material.dart';
import 'package:_12johnxxiii/Constants.dart';
import 'Memories3Layouts.dart';

class TimelineAppandNavBar extends StatefulWidget {
  const TimelineAppandNavBar({super.key});

  @override
  State<TimelineAppandNavBar> createState() => _TimelineAppandNavBarState();
}

class _TimelineAppandNavBarState extends State<TimelineAppandNavBar> {
  // This recieves the information passed from the Timeline page
  late int numEventNumber;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Grab the argument once the context is ready
    numEventNumber = ModalRoute.of(context)!.settings.arguments as int;
  }

  int selectedindexofuser = 0;

  void navigation(int index) {
    selectedindexofuser = index;

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    double PHwidth = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: AppBar(
        title: DefaultTextSizes('M E M O R Y         L A N E', Colors.white),
        centerTitle: true,
        backgroundColor: Colors.lightBlueAccent,
        shadowColor: Colors.green,
      ),

      body: selectedindexofuser == 0
          ? Memories3Layouts1()
          : selectedindexofuser == 1
          ? Memories3Layouts2()
          : Memories3Layouts3(),

      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.lightBlueAccent,
        currentIndex: selectedindexofuser,
        onTap: navigation,

        items: [
          BottomNavigationBarItem(
            icon: Icon(
              Icons.numbers_outlined,
              size: MediaQuery.of(context).size.width * 0.09,
            ),
            label: "Small layout",
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.numbers_outlined,
              size: MediaQuery.of(context).size.width * 0.09,
            ),
            label: "Medium layout",
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.numbers_outlined,
              size: MediaQuery.of(context).size.width * 0.09,
            ),
            label: "Large layout",
          ),
        ],
      ),
    );
  }
}
