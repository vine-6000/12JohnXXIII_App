import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:awesome_dialog/awesome_dialog.dart';

import 'package:_12johnxxiii/Phonelayout/Memberslist/TeachersList.dart';


//This cn be called and be used in any file as long as there is a directory
class DefaultTextSizes extends StatelessWidget {
  final String text;
  final Color color;

  const DefaultTextSizes(this.text, this.color, {super.key});

  @override
  Widget build(BuildContext context) {
    return AutoSizeText(
      text,
      textAlign: TextAlign.center,
      style: GoogleFonts.podkova(
        fontSize: MediaQuery.of(context).size.width * 0.05,
        fontWeight: FontWeight.bold,
        color: color,
      ),
      minFontSize: 20,
      maxFontSize: 60,
    );
  }
}

// class UsableTextBoxWidget extends StatelessWidget {
//   final String text;
//   final Color color;

//   const UsableTextBoxWidget(this.text, this.color, {super.key});

//   @override
//   Widget build(BuildContext context) {
//       AwesomeDialog(
//         context: context,
//         dialogType: DialogType.warning,
//         width: 400,
//         dismissOnTouchOutside: false,
//         headerAnimationLoop: false,
//         animType: AnimType.bottomSlide,
//         title: text,
//         titleTextStyle: TextStyle(
//           fontWeight: FontWeight.bold,
//           fontSize: 28,
//           color: Colors.orangeAccent,
//         ),

//         desc: "This section is still under construction. :(",
//         descTextStyle: TextStyle(
//           fontWeight: FontWeight.bold,
//           fontSize: 18,
//           color: Colors.orangeAccent,
//         ),

//         borderSide: const BorderSide(color: Colors.orangeAccent, width: 3),

//         btnOkText: "OK",
//         btnOkOnPress: () {},
//       ).show();
//   }
  
// }



