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
        backgroundColor: Colors.black26,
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
                    leading: const Icon(Icons.settings, color: Colors.grey),
                    title: Text(
                      "Settings (Underconstruction)",
                      style: TextStyle(color: Colors.grey),
                    ),
                    onTap: () {},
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
                    leading: const Icon(Icons.phone_android),
                    title: Text("About App", style: TextStyle()),
                    onTap: () {
                      Navigator.pushNamed(context, '/AboutPhone');
                    },
                  ),
                  ListTile(
                    leading: Icon(Icons.update),
                    title: Text("Current Update"),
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
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 20,),
                    SizedBox(
                width: MediaQuery.of(context).size.width * 0.9,
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      Navigationbuttons(
                        icon: Icons.favorite_outline,
                        label: "Favourites",
                      ),
                      SizedBox(width: 10),
                      Navigationbuttons(icon: Icons.history, label: "History"),
                      SizedBox(width: 10),
                      Navigationbuttons(
                        icon: Icons.person_add_alt_1,
                        label: "Following",
                      ),
                      SizedBox(width: 10),
                      Navigationbuttons(
                        icon: Icons.list_alt_outlined,
                        label: "Notes/lists",
                      ),
                      SizedBox(width: 10),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),

      bottomNavigationBar: BottomAppBar(
        color: Colors.purple,

        child: DefaultTextSizes("You are in Phone layout", Colors.white),
      ),
    );
  }
}

class Navigationbuttons extends StatelessWidget {
  final IconData icon;
  final String label;
  const Navigationbuttons({required this.icon, required this.label, super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
       width: MediaQuery.of(context).size.width * 0.4,
      height: MediaQuery.of(context).size.width * 0.12,

      decoration: BoxDecoration(
        border: Border.all(color: Colors.black12),
        borderRadius: BorderRadius.all(Radius.circular(5)),
      ),

      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(icon, color: Colors.black54, size: 17),
          const SizedBox(width: 7),
          Text(label, style: TextStyle(color: Colors.black54, fontSize: 15)),
        ],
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
