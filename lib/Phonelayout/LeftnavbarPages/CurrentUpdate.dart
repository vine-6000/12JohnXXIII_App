import 'package:flutter/material.dart';
import 'package:_12johnxxiii/Constants.dart';

class UpdateInfo {
  String updateTitle;
  String updatedesc;
  UpdateInfo({required this.updateTitle, required this.updatedesc});
}

class CurrentUpdate extends StatelessWidget {
  const CurrentUpdate({super.key});

  @override
  Widget build(BuildContext context) {
    double PHwidth = MediaQuery.of(context).size.width;
    List<UpdateInfo> updateList = [
      UpdateInfo(
        updateTitle: "update1 info",
        updatedesc: "updated the update info page updated the update info pageupdated the update info pageupdated the update info pageupdated the update info page",
      ),
      UpdateInfo(
        updateTitle: "update2 info",
        updatedesc: "updated the update info page",
      ),
      UpdateInfo(
        updateTitle: "update3 info",
        updatedesc: "updated the update info page",
      ),
      UpdateInfo(
        updateTitle: "update4 info",
        updatedesc: "updated the update info page",
      ),
      UpdateInfo(
        updateTitle: "update5 info",
        updatedesc: "updated the update info page",
      ),
    ];
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.cyan,
        title: Padding(
          padding: EdgeInsetsGeometry.fromLTRB(
            PHwidth * 0.05,
            0,
            PHwidth * 0.05,
            0,
          ),
          child: DefaultTextSizes('Current Update Info!', Colors.white),
        ),

        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),

      body: SizedBox.expand(
        child: Center(
          child: Container(
            padding: EdgeInsets.fromLTRB(PHwidth*0.06, 20, 20, 20),
            width: MediaQuery.of(context).size.width * 0.80,
            height: MediaQuery.of(context).size.height * 0.80,
            decoration: BoxDecoration(
              color: Colors.white70,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black45,
                  blurRadius: 15,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: ListView.builder(
              itemCount: updateList.length, // Exclude top 3 members
              itemBuilder: (context, index) {
                return ListTile(
                  leading:
                   Align(
                    alignment: AlignmentGeometry.centerLeft,
                     child: DefaultTextSizes(
                      "${index + 1}",
                      Colors.black,
                                       ),
                   ),


                  title: Text(updateList[index].updateTitle),
                  subtitle: Text(updateList[index].updatedesc),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
