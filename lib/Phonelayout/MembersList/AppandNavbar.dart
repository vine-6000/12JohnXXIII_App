import 'package:flutter/material.dart';

import 'package:_12johnxxiii/Constants.dart';

import 'TeachersList.dart';
import 'StudentsList.dart';



class AppandNavbar extends StatefulWidget {
  const AppandNavbar({super.key});

  @override
  State<AppandNavbar> createState() => _AppandNavbarState();
}

class _AppandNavbarState extends State<AppandNavbar> {
  int selectedindexofuser = 0;

  void navigation(int index) {
    selectedindexofuser = index;

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
      backgroundColor: Color.fromARGB(255, 95, 235, 191),
      title: DefaultTextSizes(
          selectedindexofuser == 0? "12 John XXIII Teachers": "12 John XXIII Students", Colors.white),
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: Colors.white),
        onPressed: () {
          Navigator.pushNamedAndRemoveUntil(
            context,
            '/PhoneHomepage',
            (route) => false,
          );
        },
      ),
    ),

      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Color.fromARGB(255, 95, 235, 191),
        currentIndex: selectedindexofuser,
        onTap: navigation,

        items: [
          BottomNavigationBarItem(
            icon: Icon(
              Icons.school_rounded,
              size: MediaQuery.of(context).size.width * 0.09,
            ),
            label: "Teachers",
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.person,
              size: MediaQuery.of(context).size.width * 0.09,
            ),
            label: "Students",
          ),
          // BottomNavigationBarItem(icon: Icon(Icons.home), label: "home"),
        ],
      ),

    // this logic wont work for more than 2 pages :)
      body: selectedindexofuser == 0? TeachersList() : StudentsList()

     
    );
  }
}
