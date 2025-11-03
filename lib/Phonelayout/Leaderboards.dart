import 'package:flutter/material.dart';
import 'package:awesome_dialog/awesome_dialog.dart';

import 'package:_12johnxxiii/Constants.dart';

class Leaderboards extends StatefulWidget {
  const Leaderboards({super.key});

  @override
  State<Leaderboards> createState() => _LeaderboardsState();
}

class MembersList {
  final String FullName;
  final String Classnumber;
  final String? Profilephoto;

  int? AmoutOfPictures;
  int? CurrentPlace;

  MembersList({
    required this.FullName,
    required this.Classnumber,
    required this.AmoutOfPictures,

    this.CurrentPlace,
    this.Profilephoto,
  });
}

class _LeaderboardsState extends State<Leaderboards> {
  List<MembersList> members = [
    MembersList(FullName: 'John Doe', Classnumber: '1', AmoutOfPictures: 15),
    MembersList(FullName: 'Jane Smith', Classnumber: '2', AmoutOfPictures: 12),
    MembersList(
      FullName: 'Alice Johnson',
      Classnumber: '3',
      AmoutOfPictures: 10,
    ),
    MembersList(FullName: 'John wich', Classnumber: '4', AmoutOfPictures: 0),
    MembersList(
      FullName: 'Smithers lanuza',
      Classnumber: '5',
      AmoutOfPictures: 26,
    ),
    MembersList(
      FullName: 'Alice in wonderland',
      Classnumber: '6',
      AmoutOfPictures: 19,
    ),
    MembersList(FullName: 'Liam Navarro', Classnumber: '7', AmoutOfPictures: 9),
    MembersList(
      FullName: 'Chloe Ramirez',
      Classnumber: '8',
      AmoutOfPictures: 22,
    ),
    MembersList(FullName: 'Nathan Kim', Classnumber: '9', AmoutOfPictures: 14),
    MembersList(
      FullName: 'Isabella Cruz',
      Classnumber: '10',
      AmoutOfPictures: 27,
    ),
    MembersList(FullName: 'Gabriel Tan', Classnumber: '11', AmoutOfPictures: 3),
    MembersList(FullName: 'Harper Lim', Classnumber: '12', AmoutOfPictures: 17),
    // Add more members as needed
  ];
  //! This runs before the list is shown
  // !Put your sorting or other setup code here
  @override
  void initState() {
    
    super.initState();

    // Sort members by AmoutOfPictures in descending order

    members.sort(
      (a, b) => (b.AmoutOfPictures ?? 0).compareTo(a.AmoutOfPictures ?? 0),
    );
    int i = members.length;

    for (i; i > 0; i--) {
      members[i - 1].CurrentPlace = i;
    }
  
    print(members.length);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: DefaultTextSizes(
          'L  E  A  D  E  R  B  O  A  R  D  S',
          Colors.white,
        ),

        centerTitle: true,
        backgroundColor: Colors.lightBlueAccent,
        shadowColor: Colors.green,
      ),
      body: SizedBox.expand(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            //for the top 3
            ConstrainedBox(
              constraints: BoxConstraints(
                minWidth: 200,
                maxWidth: 350,
                minHeight: 100,
                maxHeight: 177,
              ),

              child: Container(
                width: MediaQuery.of(context).size.width * 0.90,
                height: MediaQuery.of(context).size.height * 0.50,

                decoration: BoxDecoration(
                  color: Colors.blueAccent,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 10,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),

                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,

                  children: [
                    DefaultTextSizes(
                      "T O P   3   M E M B E R S",
                      Colors.amberAccent,
                    ),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            CircleAvatar(
                              radius: 35,
                              backgroundColor: Colors.yellow,
                              child: Text(''),
                            ),
                            SizedBox(height: 8),
                            Text(members[1].FullName),
                            Text(
                              members[1].AmoutOfPictures.toString() + ' Pics',
                            ),
                          ],
                        ),
                        SizedBox(
                          width: MediaQuery.of(context).size.width * 0.05,
                        ),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            CircleAvatar(
                              radius: 40,
                              backgroundColor: Colors.amber,
                              child: Text(''),
                            ),
                            SizedBox(height: 8),
                            Text(members[0].FullName),
                            Text(
                              members[0].AmoutOfPictures.toString() + ' Pics',
                            ),
                          ],
                        ),
                        SizedBox(
                          width: MediaQuery.of(context).size.width * 0.05,
                        ),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            CircleAvatar(
                              radius: 30,
                              backgroundColor: Colors.brown,
                              child: Text(''),
                            ),
                            SizedBox(height: 8),
                            Text(members[2].FullName),
                            Text(
                              members[2].AmoutOfPictures.toString() + ' Pics',
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: MediaQuery.of(context).size.width * 0.07),

            //for the rest
            ConstrainedBox(
              constraints: BoxConstraints(
                minWidth: 150,
                maxWidth: 300,
                minHeight: 250,
                // nO MAX HEIGHT
              ),

              child: Container(
                width: MediaQuery.of(context).size.width * 0.80,
                height: MediaQuery.of(context).size.height * 0.50,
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
                  itemCount: members.length - 3, // Exclude top 3 members
                  itemBuilder: (context, index) {
                    final member =
                        members[index + 3]; // Adjust index to skip top 3
                    return ListTile(
                      leading: CircleAvatar(
                        backgroundColor: Colors.grey,
                        child: Text(
                          member.Profilephoto ?? '',
                        ), // Placeholder for profile photo
                      ),
                      title: Text(member.FullName),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Current ranking: ${member.CurrentPlace ?? 0}'),

                          Text(
                            'Pictures Submitted: ${member.AmoutOfPictures ?? 0}',
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // void explain() {
  //   AwesomeDialog(
  //     context: context,
  //     dialogType: DialogType.success,
  //     width: 400,
  //     dismissOnTouchOutside: false,
  //     headerAnimationLoop: false,
  //     animType: AnimType.bottomSlide,
  //     title: "WELCOME!",
  //     titleTextStyle: TextStyle(
  //       fontWeight: FontWeight.bold,
  //       fontSize: 28,
  //       color: Colors.green,
  //     ),

  //     desc: "Please note: This app is still under consctruction Thankyou!",
  //     descTextStyle: TextStyle(
  //       fontWeight: FontWeight.bold,
  //       fontSize: 18,
  //       color: Colors.green,
  //     ),

  //     borderSide: const BorderSide(color: Colors.green, width: 3),

  //     btnOkText: "OK",
  //     btnOkOnPress: () {
  //       final width = MediaQuery.of(context).size.width;
  //       if (width < 600) {
  //         Navigator.pushNamedAndRemoveUntil(
  //           context,
  //           '/PhoneHomepage',
  //           (route) => false,
  //         );
  //       } else if (width > 600) {
  //         Navigator.pushNamedAndRemoveUntil(
  //           context,
  //           '/TabletHomepage',
  //           (route) => false,
  //         );
  //       }
  //     },
  //   ).show();
  // }
}
