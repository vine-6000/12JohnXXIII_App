
import 'package:flutter/material.dart';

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
    double PHwidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        title: DefaultTextSizes('H O M E    P A G E', Colors.white),

        centerTitle: true,
        backgroundColor: Colors.purple,
      ),
      drawer: NavigationDrawer(
        shadowColor: Colors.white,
        backgroundColor: Colors.white,

        children: [
          SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(10, 30, 5, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Divider(color: Colors.black38),
                  ListTile(
                    leading: const Icon(Icons.settings, color: Colors.grey,),
                    title: Text("Settings (Underconstruction)", style: TextStyle(
                      color: Colors.grey
                    ),),
                    onTap: () {
                      
                    },
                  ),
                  ListTile(
                    leading: const Icon(Icons.account_box),
                    title: Text("Manage Account"),
                    onTap: () {
                      Navigator.pushNamed(context, '/ManageAccount');
                    },
                  ),
                       Divider(color: Colors.black38),
                  ListTile(
                    leading: const Icon(Icons.phone_android,),
                    title: Text("About App", style: TextStyle(
                     
                    ),),
                    onTap: () {
                        Navigator.pushNamed(context, '/AboutPhone');
                    },
                  ),
                  ListTile(
                    leading: Icon(Icons.update),
                    title: Text("Current Update",
                      
                    ),
                    onTap: () {
                       Navigator.pushNamed(context, '/CurrentUpdate');
                    },
                  ),
                
                ],
              ),
            ),
          ),
        ],
      ),

      body: SizedBox.expand(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,

          children: [
            SizedBox(height: PHwidth * 0.07),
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
                      SizedBox(width: PHwidth * 0.03),
                      CustomBox(
                        icon: Icons.people_alt_outlined,
                        color: Colors.red,
                        label: "BUTTON FOR STUDNETS INFO PRESSED",
                        route: "/AppandNavbar",
                      ),
                      SizedBox(width: PHwidth * 0.03),

                      CustomBox(
                        icon: Icons.timeline_outlined,
                        color: Colors.red,
                        label: "TIME LINE PRESSED",
                        route: "/Timeline",
                      ),
                      SizedBox(width: PHwidth * 0.03),

                      CustomBox(
                        icon: Icons.leaderboard,
                        color: Colors.red,
                        label: "LEADER BOARD PRESSED",
                        route: "/Leaderboards",
                      ),

                      SizedBox(width: PHwidth * 0.03),

                      CustomBox(
                        icon: Icons.power_off_outlined,
                        color: Colors.red,
                      ),
                      SizedBox(width: PHwidth * 0.03),

                      CustomBox(icon: Icons.construction, color: Colors.red),
                      SizedBox(width: PHwidth * 0.03),

                      CustomBox(icon: Icons.work, color: Colors.red),
                      SizedBox(width: PHwidth * 0.03),

                      CustomBox(
                        icon: Icons.contact_support,
                        color: Colors.red,
                        label: "CUSTOMERSERVICE PRESSED",
                        route: "/Customerservice",
                      ),
                      SizedBox(width: PHwidth * 0.03),
                    ],
                  ),
                ),
              ),
            ),

            SizedBox(height: PHwidth * 0.07),

            Column(
              children: [
                ConstrainedBox(
                  constraints: const BoxConstraints(
                    minWidth: 250,
                    maxWidth: 350,
                    minHeight: 250,
                    maxHeight: 350,
                  ),
                  child: Container(
                    width: PHwidth * 0.70,
                    height: PHwidth * 0.70,

                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.amberAccent,
                    ),

                    child: LayoutBuilder(
                      builder:
                          (BuildContext context, BoxConstraints constraints) {
                            double Circle_Radius =
                                constraints.maxWidth * 0.95 / 2;

                            return Center(
                              child: CircleAvatar(
                                radius: Circle_Radius,
                                backgroundColor: Colors.white,
                              ),
                            );
                          },
                    ),
                  ),
                ),
                SizedBox(height: PHwidth * 0.06),
                DefaultTextSizes("Our beloved Pope John XXIII ", Colors.black),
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
              double parentWidth = constraints.maxWidth;
              double Iconsize = parentWidth * 0.6;

              return Icon(icon, size: Iconsize, color: Colors.white);
            },
          ),
        ),
      ),
    );
  }
}
