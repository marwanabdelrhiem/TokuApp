import 'package:flutter/material.dart';
import 'package:test_app/screen/colors_page.dart';
import 'package:test_app/screen/family_members_page.dart';
import 'package:test_app/screen/numbers_page.dart';
import 'package:test_app/screen/phrases_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity, // لضمان أخذ كامل عرض الشاشة
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF46322B),
              Color(0XFFFEF6DB),
            ],
          ),
        ),
        child: Column(
          children: [
            // AppBar مخصص يدوي عشان نتحكم في المسافات بدقة
            const SizedBox(height: 50),
            const Text(
              "TOKU LANGUAGE",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                letterSpacing: 2,
                color: Colors.white,
              ),
            ),
            // هنا بنخلي الشبكة (Grid) تأخذ المساحة المتاحة وتتوسطها
            Expanded(
              child: Center(
                child: GridView.count(
                  shrinkWrap: true, // بيخلي الجريد تأخذ مساحة العناصر فقط
                  physics: const NeverScrollableScrollPhysics(), // عشان المربعات ثابتة في النص
                  crossAxisCount: 2,
                  crossAxisSpacing: 20,
                  mainAxisSpacing: 20,
                  padding: const EdgeInsets.all(24),
                  childAspectRatio: 1.0, // مربع مثالي 1:1
                  children: [
                    _buildFancyCard(
                      context,
                      text: "Numbers",
                      color: const Color(0xffef9235),
                      icon: Icons.onetwothree_rounded,
                      page: const NumbersPage(),
                    ),
                    _buildFancyCard(
                      context,
                      text: "Family",
                      color: const Color(0xff558837),
                      icon: Icons.family_restroom_rounded,
                      page: const FamilMembersPage(),
                    ),
                    _buildFancyCard(
                      context,
                      text: "Colors",
                      color: const Color(0xff79359f),
                      icon: Icons.palette_rounded,
                      page: const ColorsPage(),
                    ),
                    _buildFancyCard(
                      context,
                      text: "Phrases",
                      color: const Color(0xff50A7ce),
                      icon: Icons.record_voice_over_rounded,
                      page: const PhrasesPage(),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFancyCard(BuildContext context,
      {required String text, required Color color, required IconData icon, required Widget page}) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => page));
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.95),
          borderRadius: BorderRadius.circular(25),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 15,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: color, size: 40),
            ),
            const SizedBox(height: 12),
            Text(
              text,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w900,
                color: Colors.grey[800],
              ),
            ),
          ],
        ),
      ),
    );
  }
}