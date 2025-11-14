import 'package:flutter/material.dart';
import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:_12johnxxiii/Constants.dart';

class StudentsList extends StatefulWidget {
  const StudentsList({super.key});

  @override
  State<StudentsList> createState() => _StudentsListState();
}

class _StudentsListState extends State<StudentsList> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: DefaultTextSizes('12 John XXIII Members List', Colors.white),

        centerTitle: true,
        backgroundColor: Color.fromARGB(255, 95, 235, 191),
        // shadowColor: Colors.green,
      ),
      bottomNavigationBar: Container(
        height: 80,
        color: Color.fromARGB(255, 95, 235, 191),

        child: Row(
          children: [
            SizedBox(width: MediaQuery.of(context).size.width * 0.05),
            IconButton(
              icon: const Icon(Icons.school_rounded, color: Colors.blueGrey),
              iconSize: MediaQuery.of(context).size.width * 0.105,
              onPressed: () {
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  '/TeachersList',
                  (route) => false,
                );
              },
            ),
            const Spacer(),
            IconButton(
              icon: const Icon(Icons.person, color: Colors.white),
              iconSize: MediaQuery.of(context).size.width * 0.095,
              onPressed: () {},
            ),
            const Spacer(),
            IconButton(
              icon: const Icon(Icons.home, color: Colors.blueGrey),
              iconSize: MediaQuery.of(context).size.width * 0.095,
              onPressed: () {
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  '/PhoneHomepage',
                  (route) => false,
                );
              },
            ),
            SizedBox(width: MediaQuery.of(context).size.width * 0.05),
          ],
        ),
      ),

      body: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: 100, maxHeight: 600),

          child: Container(
            // color: Colors.red,
            width: MediaQuery.of(context).size.width * 1.0,
            height: MediaQuery.of(context).size.height * 0.80,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              //! This would be changes to the number of students
              itemCount: 33,
              itemBuilder: (context, index) {
                int newindex = index + 1;

                return Row(
                  children: [
                    SizedBox(width: MediaQuery.of(context).size.width * 0.05),
                    SizedBox(
                      width: MediaQuery.of(context).size.width * 0.9,
                      child: Card(
                        color: Colors.white,
                        elevation: 5,
                        surfaceTintColor: Colors.blueGrey,

                        child: Column(
                          children: [
                            CircleAvatar(
                              minRadius: 50,
                              maxRadius: 70,
                              // radius: 50,
                              backgroundColor: Colors.black54,

                              child: CircleAvatar(
                                minRadius: 45,
                                maxRadius: 65,
                                // radius: 50,
                                backgroundColor: Colors.white,
                              ),
                            ),

                            SizedBox(
                              height: MediaQuery.of(context).size.width * 0.04,
                            ),
                            DefaultTextSizes("Student's Name", Colors.black),
                            SizedBox(
                              height: MediaQuery.of(context).size.width * 0.03,
                            ),
                            DefaultTextSizes(
                              "\"Kasabihan sa buhay\"",
                              Colors.black,
                            ),
                            SizedBox(
                              height: MediaQuery.of(context).size.width * 0.03,
                            ),

                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                DefaultTextSizes(
                                  "Student: " + newindex.toString(),
                                  Colors.black,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    //! Put a gap after the last item (box)
                    newindex == 33
                        ? SizedBox(
                            width: MediaQuery.of(context).size.width * 0.05,
                          )
                        : SizedBox(width: 0),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }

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
}
