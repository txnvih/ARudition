import 'package:flutter/material.dart';

// Placeholder pages for each subject
class MathPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) =>
      Scaffold(body: Center(child: Text("Get Started")));
}

class BioPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) =>
      Scaffold(body: Center(child: Text("Get Started")));
}

class GeoPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) =>
      Scaffold(body: Center(child: Text("Get Started")));
}

// Reusable card widget
class SubjectCard extends StatelessWidget {
  final String title;
  final String imagePath;
  final VoidCallback onTap;

  const SubjectCard({
    required this.title,
    required this.imagePath,
    required this.onTap,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 16),
        child: Stack(
          alignment: Alignment.centerLeft,
          children: [
            Container(
              margin: const EdgeInsets.only(left: 60),
              height: 130,
              decoration: BoxDecoration(
                color: const Color(0xff2e236c),
                borderRadius: BorderRadius.circular(12.0),
              ),
              padding: const EdgeInsets.only(left: 60, right: 10),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 25,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            Container(
              height: 100,
              width: 100,
              decoration: const BoxDecoration(shape: BoxShape.circle),
              clipBehavior: Clip.antiAlias,
              child: Image.asset(imagePath, fit: BoxFit.cover),
            ),
          ],
        ),
      ),
    );
  }
}

// Main menu screen
class Menu extends StatelessWidget {
  const Menu({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffffffff),
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        automaticallyImplyLeading: false,
        backgroundColor: const Color(0x00ffffff),
        title: const Text(
          "ARudition",
          style: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 25,
            color: Colors.black,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          SubjectCard(
            title: "Mathematics",
            imagePath: "assets/mathsicon.png",
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => MathPage()),
              );
            },
          ),
          SubjectCard(
            title: "Biology",
            imagePath: "assets/bioicon.png",
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => BioPage()),
              );
            },
          ),
          SubjectCard(
            title: "Geography",
            imagePath: "assets/geoicon.png",
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => GeoPage()),
              );
            },
          ),
        ],
      ),
    );
  }
}
