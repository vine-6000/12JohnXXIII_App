import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:awesome_dialog/awesome_dialog.dart';

import 'package:_12johnxxiii/Phonelayout/Memberslist/TeachersList.dart';
import 'package:timeline_tile/timeline_tile.dart';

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

class PoppinsStyle extends StatelessWidget {
  final String text;
  final Color color;

  const PoppinsStyle(this.text, this.color, {super.key});

  @override
  Widget build(BuildContext context) {
    return AutoSizeText(
      text,
      textAlign: TextAlign.center,
      style: GoogleFonts.poppins(
        fontSize: MediaQuery.of(context).size.width * 0.1,
        fontWeight: FontWeight.bold,
        color: color,
      ),
      minFontSize: 18,
      maxFontSize: 25,
    );
  }
}

class RomanText extends StatelessWidget {
  final String text;
  final Color color;

  const RomanText(this.text, this.color, {super.key});

  @override
  Widget build(BuildContext context) {
    return AutoSizeText(
      text,
      textAlign: TextAlign.center,
      style: GoogleFonts.romanesco(
        fontSize: MediaQuery.of(context).size.width * 0.04,
        fontWeight: FontWeight.bold,
        color: color,
      ),
      minFontSize: 13,
      maxFontSize: 15,
    );
  }
}

class MyTimeLine extends StatefulWidget {
  final bool isFirst;
  final bool isLast;
  final Color lineColor;
  final Icons? icon;
  final double size;

  const MyTimeLine({
    required this.isFirst,
    required this.isLast,

    required this.lineColor,
    this.icon,
    required this.size,

    super.key,
  });

  @override
  State<MyTimeLine> createState() => _MyTimeLineState();
}

class _MyTimeLineState extends State<MyTimeLine> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      //gap between events
      height: 200,
      child: TimelineTile(
        isFirst: widget.isFirst,
        isLast: widget.isLast,
        indicatorStyle: IndicatorStyle(
          width: widget.size,
          height: widget.size,
          iconStyle: IconStyle(iconData: Icons.school, color: Colors.black),
          color: Colors.blueAccent,
        ),
        beforeLineStyle: LineStyle(color: widget.lineColor, thickness: 10),
        afterLineStyle: LineStyle(color: widget.lineColor, thickness: 10),
      ),
    );
  }
}
