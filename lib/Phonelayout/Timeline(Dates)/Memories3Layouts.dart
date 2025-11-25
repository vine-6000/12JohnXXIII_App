import 'package:flutter/material.dart';
import 'package:_12johnxxiii/Constants.dart';

class Memories3Layouts1 extends StatefulWidget {
  const Memories3Layouts1({super.key});

  @override
  State<Memories3Layouts1> createState() => _Memories3Layouts1State();
}

class _Memories3Layouts1State extends State<Memories3Layouts1> {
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
    double PHwidth = MediaQuery.of(context).size.height;

    return Scaffold(
      body: SizedBox.expand(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 20),
              Box(
                width: PHwidth * 0.40,
                height: PHwidth * 0.60,
                boxcolor: Colors.black,
              ),
              SizedBox(height: 20),
              Box(
                width: PHwidth * 0.50,
                height: PHwidth * 0.30,
                boxcolor: Colors.black,
              ),
              SizedBox(height: 20),
              Box(
                width: PHwidth * 0.80,
                height: PHwidth * 0.50,
                boxcolor: Colors.black,
              ),
              SizedBox(height: 20),
              Box(
                width: PHwidth * 0.50,
                height: PHwidth * 0.30,
                boxcolor: Colors.black,
              ),
              SizedBox(height: 20),
              Box(
                width: PHwidth * 0.40,
                height: PHwidth * 0.60,
                boxcolor: Colors.black,
              ),
            ],
          ),
        ),
      ),

      // Center(
      //     child: DefaultTextSizes('Event No: $numEventNumber Pressed', Colors.black),
      //   )
    );
  }
}

class Memories3Layouts2 extends StatefulWidget {
  const Memories3Layouts2({super.key});

  @override
  State<Memories3Layouts2> createState() => _Memories3Layouts2State();
}

class _Memories3Layouts2State extends State<Memories3Layouts2> {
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
    double PHwidth = MediaQuery.of(context).size.height;

    return Scaffold(
      body: SizedBox.expand(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 20),
              Box(
                width: PHwidth * 0.40,
                height: PHwidth * 0.60,
                boxcolor: Colors.greenAccent,
              ),
              SizedBox(height: 20),
              Box(
                width: PHwidth * 0.50,
                height: PHwidth * 0.30,
                boxcolor: Colors.greenAccent,
              ),
              SizedBox(height: 20),
              Box(
                width: PHwidth * 0.80,
                height: PHwidth * 0.50,
                boxcolor: Colors.greenAccent,
              ),
              SizedBox(height: 20),
              Box(
                width: PHwidth * 0.50,
                height: PHwidth * 0.30,
                boxcolor: Colors.greenAccent,
              ),
              SizedBox(height: 20),
              Box(
                width: PHwidth * 0.40,
                height: PHwidth * 0.60,
                boxcolor: Colors.greenAccent,
              ),
            ],
          ),
        ),
      ),

      // Center(
      //     child: DefaultTextSizes('Event No: $numEventNumber Pressed', Colors.black),
      //   )
    );
  }
}

class Memories3Layouts3 extends StatefulWidget {
  const Memories3Layouts3({super.key});

  @override
  State<Memories3Layouts3> createState() => _Memories3Layouts3State();
}

class _Memories3Layouts3State extends State<Memories3Layouts3> {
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
    double PHwidth = MediaQuery.of(context).size.height;

    return Scaffold(
      body: SizedBox.expand(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 20),
              Box(
                width: PHwidth * 0.40,
                height: PHwidth * 0.60,
                boxcolor: Colors.white,
              ),
              SizedBox(height: 20),
              Box(
                width: PHwidth * 0.50,
                height: PHwidth * 0.30,
                boxcolor: Colors.white,
              ),
              SizedBox(height: 20),
              Box(
                width: PHwidth * 0.80,
                height: PHwidth * 0.50,
                boxcolor: Colors.white,
              ),
              SizedBox(height: 20),
              Box(
                width: PHwidth * 0.50,
                height: PHwidth * 0.30,
                boxcolor: Colors.white,
              ),
              SizedBox(height: 20),
              Box(
                width: PHwidth * 0.40,
                height: PHwidth * 0.60,
                boxcolor: Colors.white,
              ),
            ],
          ),
        ),
      ),

      // Center(
      //     child: DefaultTextSizes('Event No: $numEventNumber Pressed', Colors.black),
      //   )
    );
  }
}

class Box extends StatefulWidget {
  final double width;
  final double height;

  final Color boxcolor;

  const Box({
    required this.width,
    required this.height,

    required this.boxcolor,
    super.key,
  });

  @override
  State<Box> createState() => _BoxState();
}

class _BoxState extends State<Box> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: widget.width,
      height: widget.height,

      decoration: BoxDecoration(
        color: widget.boxcolor,
        borderRadius: BorderRadius.all(Radius.circular(20)),
        border: Border.all(
          style: BorderStyle.solid,
          color: Colors.yellowAccent,
          width: 5,
        ),
      ),
    );
  }
}
