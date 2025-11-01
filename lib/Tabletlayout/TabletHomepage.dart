import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:awesome_dialog/awesome_dialog.dart';

class TabletHomepage extends StatefulWidget {
  const TabletHomepage({super.key});

  @override
  State<TabletHomepage> createState() => _TabletHomepageState();
}

class DefaultTextSizes extends StatelessWidget {
  final String text;

  const DefaultTextSizes(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return AutoSizeText(
      text,
      textAlign: TextAlign.center,
      style: GoogleFonts.podkova(
        fontSize: MediaQuery.of(context).size.width * 0.05,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),
      minFontSize: 20,
      maxFontSize: 60,
    );
  }
}

class _TabletHomepageState extends State<TabletHomepage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        title: DefaultTextSizes('12 John XXIII'),

        centerTitle: true,
        backgroundColor: Colors.purple,
      ),

      body: SizedBox.expand(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,

          children: [
            ConstrainedBox(
              constraints: BoxConstraints(
                minWidth: 100,

                minHeight: 150,
                maxHeight: 400,
              ),
              child: Container(
                height: MediaQuery.of(context).size.height * 0.1,
                color: Colors.amber,

                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(width: MediaQuery.of(context).size.width * 0.03),
                    CustomBox(
                      icon: Icons.school,
                      color: Colors.red,
                      label: "BUTTON FOR STUDNETS INFO PRESSED",
                    ),
                    SizedBox(width: MediaQuery.of(context).size.width * 0.03),

                    CustomBox(
                      icon: Icons.event,
                      color: Colors.red,
                      label: "TIMELINE OF EVENTS PRESSED",
                    ),
                    SizedBox(width: MediaQuery.of(context).size.width * 0.03),

                    CustomBox(icon: Icons.construction, color: Colors.red),
                    SizedBox(width: MediaQuery.of(context).size.width * 0.03),

                    CustomBox(icon: Icons.construction, color: Colors.red),
                    SizedBox(width: MediaQuery.of(context).size.width * 0.03),

                    CustomBox(icon: Icons.construction, color: Colors.red),
                    SizedBox(width: MediaQuery.of(context).size.width * 0.03),

                    CustomBox(icon: Icons.contact_support, color: Colors.red),
                    SizedBox(width: MediaQuery.of(context).size.width * 0.03),
                  ],
                ),
              ),
            ),

            SizedBox(height: MediaQuery.of(context).size.width * 0.07),

            ConstrainedBox(
              constraints: BoxConstraints(
                minWidth: 200,
                maxWidth: 500,
                minHeight: 300,
                maxHeight: 500,
              ),
              child: SingleChildScrollView(
                child: Container(
                  width: MediaQuery.of(context).size.width * 0.8,
                  height: MediaQuery.of(context).size.height * 0.33,
                  color: Colors.amber,

                  child: Column(
                    children: [DefaultTextSizes("THIS IS THE TABLET PAGE")],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomAppBar(
        color: Colors.purple,

        child: DefaultTextSizes("You are in Tablet layout"),
      ),
    );
  }
}

class CustomBox extends StatelessWidget {
  final IconData icon; // lets you pass any icon
  final Color color; // optional color
  final String label; // optional label
  const CustomBox({
    super.key,
    required this.icon,
    this.color = Colors.red,
    this.label = "",
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // shared behavior for all boxes
        print(label);
      },
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          minWidth: 90,
          maxWidth: 130,
          minHeight: 90,
          maxHeight: 130,
        ),
        child: Container(
          width: MediaQuery.of(context).size.width * 0.12,
          height: MediaQuery.of(context).size.height * 0.1,
          color: color,
          child: LayoutBuilder(
            builder: (context, constraints) {
              return Icon(
                icon,
                size: MediaQuery.of(context).size.width * 0.07,
                color: Colors.white,
              );
            },
          ),
        ),
      ),
    );
  }
}
