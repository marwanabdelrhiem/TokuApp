import 'package:flutter/material.dart';
import 'package:test_app/components/item.dart';
import 'package:test_app/models/iteam_model.dart';

class ColorsPage extends StatelessWidget {
  const ColorsPage({super.key});

  final List<ItemModel> numbers = const [
    ItemModel(
      sound: "sounds/colors/black.wav",
      image: "assets/images/colors/color_black.png",
      enName: "black",
      jpName: "Kuro",
    ),
    ItemModel(
      sound: "sounds/colors/brown.wav",
      image: "assets/images/colors/color_brown.png",
      enName: "brown",
      jpName: "Chairo",
    ),
    ItemModel(
      sound: "sounds/colors/dusty yellow.wav",
      image: "assets/images/colors/color_dusty_yellow.png",
      enName: "dusty_yellow",
      jpName: "Kiiro",
    ),
    ItemModel(
      sound: "sounds/colors/gray.wav",
      image: "assets/images/colors/color_gray.png",
      enName: "gray",
      jpName: "Haiiro",
    ),
    ItemModel(
      sound: "sounds/colors/green.wav",
      image: "assets/images/colors/color_green.png",
      enName: "green",
      jpName: "Midori",
    ),
    ItemModel(
      sound: "sounds/colors/red.wav",
      image: "assets/images/colors/color_red.png",
      enName: "red",
      jpName: "Aka",
    ),
    ItemModel(
      sound: "sounds/colors/white.wav",
      image: "assets/images/colors/color_white.png",
      enName: "white",
      jpName: "Shiro",
    ),
    ItemModel(
      sound: "sounds/colors/yellow.wav",
      image: "assets/images/colors/yellow.png",
      enName: "yellow",
      jpName: "Kiiro",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // خلفية فاتحة تبرز جمال الألوان الموف
      backgroundColor: const Color(0XFFFEF6DB),
      appBar: AppBar(
        centerTitle: true,
        elevation: 5,
        shadowColor: const Color(0xff79359f).withOpacity(0.4),
        title: const Text(
          "Colors Palette",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.1,
          ),
        ),
        backgroundColor: const Color(0xff79359f),
        // إضافة شكل دائري خفيف للـ AppBar
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        itemCount: numbers.length,
        itemBuilder: (context, index) {
          return Container(
            margin: const EdgeInsets.only(bottom: 16),
            decoration: BoxDecoration(
              color: const Color(0xff79359f),
              // زوايا دائرية "بزيادة" بتعطي شكل الـ Pills الأنيقة
              borderRadius: BorderRadius.circular(30),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xff79359f).withOpacity(0.3),
                  blurRadius: 12,
                  offset: const Offset(0, 6),
                ),
              ],
              // لمسة جمالية: تدرج لوني خفيف داخل الكارت
              gradient: LinearGradient(
                colors: [
                  const Color(0xff79359f),
                  const Color(0xff79359f).withOpacity(0.8),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(30),
              child: Item(
                color: Colors.transparent, // شفاف لنرى جمال التدرج في الخلفية
                item: numbers[index],
              ),
            ),
          );
        },
      ),
    );
  }
}