import 'package:flutter/material.dart';
import 'package:auto_size_text/auto_size_text.dart';

class Loginpage extends StatefulWidget {
  const Loginpage({super.key});

  @override
  State<Loginpage> createState() => _LoginpageState();
}

class _LoginpageState extends State<Loginpage> {
  bool isSeen = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.amber,

      body: SizedBox.expand(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            AutoSizeText(
              'Welcome, fellow 12 John XXIII',
              style: TextStyle(
                fontSize: MediaQuery.of(context).size.width * 0.05,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
              minFontSize: 20,
              maxFontSize: 60,
            ),
            ConstrainedBox(
              constraints: BoxConstraints(minHeight: 20, maxHeight: 40),
              child: SizedBox(height: MediaQuery.of(context).size.width * 0.07),
            ),

            ConstrainedBox(
              constraints: BoxConstraints(
                minWidth: 200,
                maxWidth: 700,
                minHeight: 300,
                maxHeight: 500,
              ),
              child: Container(
                width: MediaQuery.of(context).size.width * 0.8,
                height: MediaQuery.of(context).size.height * 0.33,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 10,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      TextField(
                        decoration: InputDecoration(
                          labelText: 'Username',
                          border: OutlineInputBorder(),
                        ),
                      ),
                      SizedBox(height: 16),
                      TextField(
                        obscureText: isSeen,
                        decoration: InputDecoration(
                          labelText: 'Password',
                          border: OutlineInputBorder(),
                          suffixIcon: IconButton(
                            onPressed: () {
                              isSeen = !isSeen;
                              setState(() {});
                            },
                            icon: Icon(
                              isSeen ? Icons.visibility : Icons.visibility_off,
                            ),
                          ),
                        ),
                      ),

                      SizedBox(height: 24),
                      ElevatedButton(
                        onPressed: () {
                          final width = MediaQuery.of(context).size.width;

                          if (width < 600) {
                            Navigator.pushNamedAndRemoveUntil(
                              context,
                              '/PhoneHomepage',
                              (route) => false,
                            );
                          } else if (width < 1024) {
                            Navigator.pushNamedAndRemoveUntil(
                              context,
                              '/TabletHomepage',
                              (route) => false,
                            );
                          }
                        },
                        child: Text('Login'),
                        style: ElevatedButton.styleFrom(
                          minimumSize: Size(double.infinity, 50),

                          // Full width button
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
