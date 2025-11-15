import 'package:flutter/material.dart';

import 'package:_12johnxxiii/Constants.dart';


class TeachersList extends StatefulWidget {
  const TeachersList({super.key});

  @override
  State<TeachersList> createState() => _TeachersListState();
}

class _TeachersListState extends State<TeachersList> {
  int selectedindexofuser = 0;

  void navigation(int index) {
    selectedindexofuser = index;

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
 

      body: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: 100, maxHeight: 600),

          child: Container(
            // color: Colors.red,
            width: MediaQuery.of(context).size.width * 1.0,
            height: MediaQuery.of(context).size.height * 0.80,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: 10,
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
                            DefaultTextSizes("Teacher's Name", Colors.black),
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
                                  "Educator: " + newindex.toString(),
                                  Colors.black,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    // Put a gap after the last item (box)
                    newindex == 10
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
}
