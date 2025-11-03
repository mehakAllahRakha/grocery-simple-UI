import 'package:flutter/material.dart';
import 'package:myapp/home_page.dart';

class IntroPage extends StatefulWidget {
  const IntroPage({super.key});

  @override
  State<IntroPage> createState() => _IntroPageState();
}

class _IntroPageState extends State<IntroPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(
              left: 80.0,
              right: 80,
              bottom: 40,
              top: 120,
            ),
            child: Image.asset("asset/images/strawberry.jpg"),
          ),
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: Text(
              "we deliver grocery at your door step!",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: 24),
          Text("fresh item every day!!"),
          const Spacer(),
          GestureDetector(
            onTap: () => Navigator.pop(
              context,
              MaterialPageRoute(builder: (context) => HomePage()),
            ),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.purple,
                borderRadius: BorderRadius.circular(12),
              ),

              padding: EdgeInsets.all(24),
              child: Text('Get Started', style: TextStyle(color: Colors.white)),
            ),
          ),
          const Spacer(),
        ],
      ),
    );
  }
}
