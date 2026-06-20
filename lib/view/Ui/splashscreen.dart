import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:news_app/view/Ui/homepage.dart';

class Splashscreen extends StatefulWidget {
  const Splashscreen({super.key});

  @override
  State<Splashscreen> createState() => _SplashscreenState();
}

class _SplashscreenState extends State<Splashscreen> {
  initState() {
    super.initState();
    Future.delayed(Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => Homepage()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        margin: EdgeInsets.only(top: 50),
        child: Column(
          children: [
            Image.asset("images/splash_pic.jpg", fit: BoxFit.cover),
            SizedBox(height: 10),
            Text(
              'Top Headlines',
              style: GoogleFonts.anton(letterSpacing: 6, fontSize: 15),
            ),
            SizedBox(height: 20),
            SpinKitChasingDots(color: Colors.blueAccent),
          ],
        ),
      ),
    );
  }
}
