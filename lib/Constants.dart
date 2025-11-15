
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:timeline_tile/timeline_tile.dart';
import 'package:awesome_dialog/awesome_dialog.dart';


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

class TimelineTITLEFonts extends StatelessWidget {
  final String text;
  final Color color;

  const TimelineTITLEFonts(this.text, this.color, {super.key});

  @override
  Widget build(BuildContext context) {
    return AutoSizeText(
      text,
      textAlign: TextAlign.center,
      style: GoogleFonts.cantoraOne(
        fontSize: MediaQuery.of(context).size.width * 0.5,
        fontWeight: FontWeight.bold,
        color: color,
      ),
      minFontSize: 10,
      maxFontSize: 15,
    );
  }
}

class TimelineINFOFonts extends StatelessWidget {
  final String text;
  final Color color;

  const TimelineINFOFonts(this.text, this.color, {super.key});

  @override
  Widget build(BuildContext context) {
    return AutoSizeText(
      text,
      textAlign: TextAlign.center,
      style: GoogleFonts.kreon(
        fontSize: MediaQuery.of(context).size.width * 0.05,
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

  final double horizontalPositionOfTimeline;
  final double overallHeightOfTimeline;

  final Color beforeLineColor;
  final Color afterLineColor;

  final double beforeLineThickness;
  final double afterLineThickness;

  final IconData iconInCircle;
  final double circleSize;
  final Color circleColor;

  //Left childwidget of timeline
  final double leftSizedBoxWidth;
  final double leftSizedBoxHeight;

  final Color leftColor;

  final double leftChildPadding;

  //Right childwidget of timeline

  final double rightSizedBoxWidth;
  final double rightChildHeight;

  final Color rightColor;

  final double rightChildPadding;

  final Widget? childOnLeft;
  final Widget? childOnRight;

  final String route;

  final int? eventNumber;

  const MyTimeLine({
    this.isFirst = false,
    this.isLast = false,
    this.horizontalPositionOfTimeline = 0.1,
    this.beforeLineColor = Colors.black,
    this.afterLineColor = Colors.black,
    this.beforeLineThickness = 10,
    this.afterLineThickness = 10,
    this.iconInCircle = Icons.question_answer,
    this.circleSize = 30,
    this.circleColor = Colors.blueAccent,
    this.overallHeightOfTimeline = 200,
    this.leftSizedBoxWidth = 0,
    this.leftSizedBoxHeight = 0,
    this.leftChildPadding = 0,

    this.rightSizedBoxWidth = 0,
    this.rightChildHeight = 0,
    this.rightChildPadding = 0,

    this.leftColor = Colors.green,
    this.rightColor = Colors.blue,

    required this.route,

    this.childOnLeft,
    this.childOnRight,

    required this.eventNumber,
    super.key,
  });

  @override
  State<MyTimeLine> createState() => _MyTimeLineState();
}

class _MyTimeLineState extends State<MyTimeLine> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: widget.overallHeightOfTimeline,

      child: TimelineTile(
        alignment: TimelineAlign.manual,
        lineXY: widget.horizontalPositionOfTimeline,
        isFirst: widget.isFirst,
        isLast: widget.isLast,
        indicatorStyle: IndicatorStyle(
          width: widget.circleSize,
          height: widget.circleSize,
          // GestureDetector to make the indicator tappable
          indicator: GestureDetector(
            onTap: () {
              // This sends the eventnumber to the ListOfMemories page
              Navigator.pushNamed(context, widget.route, arguments: widget.eventNumber,
              );
            },
            child: Container(
              width: widget.circleSize,
              height: widget.circleSize,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: widget.circleColor,
                border: Border.all(
                  color: Colors.black,
                  width: 2.3, // outline thickness
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.3),
                    blurRadius: 4,
                    offset: const Offset(2, 2),
                  ),
                ],
              ),
              child: Center(
                child: Icon(
                  widget.iconInCircle,
                  color: Colors.black,
                  size: widget.circleSize * 0.6,
                ),
              ),
            ),
          ),
        ),

        beforeLineStyle: LineStyle(
          color: widget.beforeLineColor,
          thickness: widget.beforeLineThickness,
        ),
        afterLineStyle: LineStyle(
          color: widget.afterLineColor,
          thickness: widget.afterLineThickness,
        ),
        startChild: Align(
          alignment: Alignment.centerRight,
          child: Padding(
            padding: EdgeInsets.only(right: widget.leftChildPadding),
            child: Container(
              color: widget.leftColor,
              width: widget.leftSizedBoxWidth,
              height: widget.leftSizedBoxHeight,
              child: widget.childOnLeft,
            ),
          ),
        ),

        endChild: Align(
          alignment: Alignment.centerRight,
          child: Padding(
            padding: EdgeInsets.only(right: widget.rightChildPadding),
            child: Container(
              width: widget.rightSizedBoxWidth,
              height: widget.rightChildHeight,
              color: widget.rightColor,
              child: widget.childOnRight,
            ),
          ),
        ),
      ),
    );
  }
}

void showComplete(
  String title,
  String message,
  BuildContext context,
  String routeName,
) {
  AwesomeDialog(
    context: context,
    dialogType: DialogType.success,
    width: 400,
    dismissOnTouchOutside: false,
    headerAnimationLoop: false,
    animType: AnimType.bottomSlide,
    title: title,
    titleTextStyle: TextStyle(
      fontWeight: FontWeight.bold,
      fontSize: 28,
      color: Colors.green,
    ),
    desc: message,
    descTextStyle: TextStyle(
      fontWeight: FontWeight.bold,
      fontSize: 18,
      color: Colors.green,
    ),
    borderSide: const BorderSide(color: Colors.green, width: 3),
    btnOkText: "OK",
    btnOkOnPress: () {
      final width = MediaQuery.of(context).size.width;
      if (width < 600) {
        Navigator.pushNamed(context, routeName);
      } else if (width > 600) {
        Navigator.pushNamed(context, routeName);
      }
    },
  ).show();
}

void showError(String message, BuildContext context, String routeName) {
  AwesomeDialog(
    context: context,
    dialogType: DialogType.error,
    width: 400,
    dismissOnTouchOutside: false,
    headerAnimationLoop: false,
    animType: AnimType.bottomSlide,
    title: "Error",
    titleTextStyle: TextStyle(
      fontWeight: FontWeight.bold,
      fontSize: 28,
      color: Colors.redAccent,
    ),
    desc: message,
    descTextStyle: TextStyle(
      fontWeight: FontWeight.bold,
      fontSize: 18,
      color: Colors.redAccent,
    ),
    borderSide: const BorderSide(color: Colors.redAccent, width: 3),
    btnOkText: "OK",
    btnOkOnPress: () {
      final width = MediaQuery.of(context).size.width;
      if (width < 600) {
        Navigator.pushNamed(context, routeName);
      } else if (width > 600) {
        Navigator.pushNamed(context, routeName);
      }
    },
  ).show();
}

void showwarning(String message, BuildContext context, String routeName) {
  AwesomeDialog(
    context: context,
    dialogType: DialogType.warning,
    width: 400,
    dismissOnTouchOutside: false,
    headerAnimationLoop: false,
    animType: AnimType.bottomSlide,
    title: "Warning!",
    titleTextStyle: TextStyle(
      fontWeight: FontWeight.bold,
      fontSize: 28,
      color: Colors.orangeAccent,
    ),
    desc: message,
    descTextStyle: TextStyle(
      fontWeight: FontWeight.bold,
      fontSize: 18,
      color: Colors.orangeAccent,
    ),
    borderSide: const BorderSide(color: Colors.orangeAccent, width: 3),
    btnOkText: "OK",
    btnOkOnPress: () {
      final width = MediaQuery.of(context).size.width;
      if (width < 600) {
        Navigator.pushNamed(context, routeName);
      } else if (width > 600) {
        Navigator.pushNamed(context, routeName);
      }
    },
  ).show();
}

