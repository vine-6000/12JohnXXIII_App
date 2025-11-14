import 'package:flutter/material.dart';
import 'package:_12johnxxiii/Constants.dart';



class ListOfMemories extends StatefulWidget {
  const ListOfMemories({super.key});

  @override
  State<ListOfMemories> createState() => _ListOfMemoriesState();
}

class _ListOfMemoriesState extends State<ListOfMemories> {
  
  // This recieves the information passed from the Timeline page
late int numEventNumber;
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Grab the argument once the context is ready
    numEventNumber = ModalRoute.of(context)!.settings.arguments as int;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: DefaultTextSizes('M E M O R Y         L A N E', Colors.white),
        centerTitle: true,
        backgroundColor: Colors.lightBlueAccent,
        shadowColor: Colors.green,
      ),

    body: Center(
        child: DefaultTextSizes('Event No: $numEventNumber Pressed', Colors.black),
      )



    );
  }
}