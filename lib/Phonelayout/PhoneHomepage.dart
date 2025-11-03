import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:awesome_dialog/awesome_dialog.dart';

import 'package:_12johnxxiii/Constants.dart';

class PhoneHomepage extends StatefulWidget {
  const PhoneHomepage({super.key});

  @override
  State<PhoneHomepage> createState() => _PhoneHomepageState();
}

class _PhoneHomepageState extends State<PhoneHomepage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        title: DefaultTextSizes('H O M E    P A G E', Colors.white),

        centerTitle: true,
        backgroundColor: Colors.purple,
      ),

      body: SizedBox.expand(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,

          children: [
            SizedBox(height: MediaQuery.of(context).size.width * 0.07),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minWidth: 100,

                  minHeight: 90,
                  maxHeight: 200,
                ),
                child: Container(
                  height: MediaQuery.of(context).size.height * 0.05,

                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(width: MediaQuery.of(context).size.width * 0.03),
                      CustomBox(
                        icon: Icons.people_alt_outlined,
                        color: Colors.red,
                        label: "BUTTON FOR STUDNETS INFO PRESSED",
                        route: "/TeachersList",
                      ),
                      SizedBox(width: MediaQuery.of(context).size.width * 0.03),

                      CustomBox(
                        icon: Icons.timeline_outlined,
                        color: Colors.red,
                        label: "",
                      ),
                      SizedBox(width: MediaQuery.of(context).size.width * 0.03),

                      CustomBox(
                        icon: Icons.leaderboard,
                        color: Colors.red,
                        label: "LEADER BOARD PRESSED",
                        route: "/Leaderboards",
                      ),

                      SizedBox(width: MediaQuery.of(context).size.width * 0.03),

                      CustomBox(icon: Icons.power_off_outlined, color: Colors.red),
                      SizedBox(width: MediaQuery.of(context).size.width * 0.03),

                      CustomBox(icon: Icons.construction, color: Colors.red),
                      SizedBox(width: MediaQuery.of(context).size.width * 0.03),

                      CustomBox(icon: Icons.work, color: Colors.red),
                      SizedBox(width: MediaQuery.of(context).size.width * 0.03),

                      CustomBox(icon: Icons.contact_support, color: Colors.red),
                      SizedBox(width: MediaQuery.of(context).size.width * 0.03),
                    ],
                  ),
                ),
              ),
            ),

            SizedBox(height: MediaQuery.of(context).size.width * 0.07),

         

            Column(
                  children: [
                   CircleAvatar(
                      minRadius: 120,
                      maxRadius: 140,
                      
                      backgroundColor: Colors.amberAccent,

                      child: CircleAvatar(
                        minRadius: 115,
                        maxRadius: 135,
                        // radius: 50,
                        backgroundColor: Colors.white,
                      ),
                    ),
                    SizedBox(height: MediaQuery.of(context).size.width * 0.06),
                    DefaultTextSizes(
                      "Our beloved Pope John Paul XXIII ",
                      Colors.black,
                    ),
                  ],
                ),
              
            
          ],
        ),
      ),
      bottomNavigationBar: BottomAppBar(
        color: Colors.purple,

        child: DefaultTextSizes("You are in Phone layout", Colors.white),
      ),
    );
  }
}

class CustomBox extends StatelessWidget {
  final IconData icon; // lets you pass any icon
  final Color color; // optional color
  final String label; // optional label
  final String route;
  const CustomBox({
    super.key,
    required this.icon,
    this.color = Colors.red,
    this.label = "",
    this.route = "",
  });

  @override
  Widget build(BuildContext context) {
    void Underconstruction() {
      AwesomeDialog(
        context: context,
        dialogType: DialogType.warning,
        width: 400,
        dismissOnTouchOutside: false,
        headerAnimationLoop: false,
        animType: AnimType.bottomSlide,
        title: "OOPS!",
        titleTextStyle: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 28,
          color: Colors.orangeAccent,
        ),

        desc: "This section is still under construction. :(",
        descTextStyle: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 18,
          color: Colors.orangeAccent,
        ),

        borderSide: const BorderSide(color: Colors.orangeAccent, width: 3),

        btnOkText: "OK",
        btnOkOnPress: () {},
      ).show();
    }

    return GestureDetector(
      onTap: () {
        // shared behavior for all boxes

        if (label != "") {
          print(label);
          Navigator.pushNamed(context, route);
        } else {
          Underconstruction();
        }
      },
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          minWidth: 50,
          maxWidth: 100,
          minHeight: 50,
          maxHeight: 100,
        ),
        child: Container(
          width: MediaQuery.of(context).size.width * 0.175,
          height: MediaQuery.of(context).size.width * 0.175,
          color: color,
          child: LayoutBuilder(
            builder: (context, constraints) {
              return Icon(
                icon,
                size: MediaQuery.of(context).size.width * 0.1,
                color: Colors.white,
              );
            },
          ),
        ),
      ),
    );
  }
}
