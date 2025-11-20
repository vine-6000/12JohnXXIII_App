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
        updateTitle: "Added a new DrawerNavigation",
        updatedesc:
            "Added the Drawernavigation button which can be seen a the top left part of the Home Page. The navigation has multiple navigations which include: Settings,Manage Acccount, About App, and Current Update",
      ),
      UpdateInfo(
        updateTitle: "Manage Account",
        updatedesc:
            "Here you can see all the information you currently have on your logged in account, all of your infomration can be edited and changed",
      ),
      UpdateInfo(
        updateTitle: "About Phone",
        updatedesc:
            "This page shows basic information about the current Application",
      ),
      UpdateInfo(
        updateTitle: "Current Update",
        updatedesc:
            "Shows all new features that are added on this version of the Application",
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
            padding: EdgeInsets.fromLTRB(PHwidth * 0.06, 20, 20, 20),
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
              itemCount: updateList.length,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: Container(
                    width: PHwidth * 0.085,

                    decoration: BoxDecoration(
                      shape: BoxShape.circle,

                      border: Border.all(width: 2, color: Colors.black),
                    ),

                    child: Align(
                      alignment: AlignmentDirectional.center,
                      child: DefaultTextSizes("${index + 1}", Colors.black),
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
