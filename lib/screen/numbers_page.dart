import 'package:flutter/material.dart';
import 'package:test_app/components/item.dart';
import 'package:test_app/models/iteam_model.dart';

class NumbersPage extends StatelessWidget {
  const NumbersPage({super.key});

  final List<ItemModel> numbers = const [
    ItemModel(
      sound: "sounds/numbers/number_one_sound.mp3",
      image: "assets/images/numbers/number_one.png",
      enName: "one",
      jpName: "ichi",
    ),
    ItemModel(
      sound: "sounds/numbers/number_two_sound.mp3",
      image: "assets/images/numbers/number_two.png",
      enName: "two",
      jpName: "Ni",
    ),
    ItemModel(
      sound: "sounds/numbers/number_three_sound.mp3",
      image: "assets/images/numbers/number_three.png",
      enName: "three",
      jpName: "San",
    ),
    ItemModel(
      sound: "sounds/numbers/number_four_sound.mp3",
      image: "assets/images/numbers/number_four.png",
      enName: "four",
      jpName: "Shi",
    ),
    ItemModel(
      sound: "sounds/numbers/number_five_sound.mp3",
      image: "assets/images/numbers/number_five.png",
      enName: "five",
      jpName: "Go",
    ),
    ItemModel(
      sound: "sounds/numbers/number_six_sound.mp3",
      image: "assets/images/numbers/number_six.png",
      enName: "six",
      jpName: "Roku",
    ),
    ItemModel(
      sound: "sounds/numbers/number_seven_sound.mp3",
      image: "assets/images/numbers/number_seven.png",
      enName: "seven",
      jpName: "Sebun",
    ),
    ItemModel(
      sound: "sounds/numbers/number_eight_sound.mp3",
      image: "assets/images/numbers/number_eight.png",
      enName: "eight",
      jpName: "hachi",
    ),
    ItemModel(
      sound: "sounds/numbers/number_nine_sound.mp3",
      image: "assets/images/numbers/number_nine.png",
      enName: "nine",
      jpName: "kyu",
    ),
    ItemModel(
      sound: "sounds/numbers/number_ten_sound.mp3",
      image: "assets/images/numbers/number_ten.png",
      enName: "ten",
      jpName: "Ju",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0XFFFEF6DB), // لون الخلفية الهادئ
      appBar: AppBar(
        iconTheme: const IconThemeData(color: Colors.white),
        elevation: 10,
        shadowColor: const Color(0xff46322B).withOpacity(0.5),
        title: const Text(
            "Numbers",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)
        ),
        backgroundColor: const Color(0xff46322B),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: numbers.length,
        itemBuilder: (context, index) {
          return Container(
            margin: const EdgeInsets.only(bottom: 16),
            decoration: BoxDecoration(
              color: const Color(0xffef9235), // اللون البرتقالي الأساسي
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(50), // انحناء دائري كبير جهة الصورة
                bottomLeft: Radius.circular(50),
                topRight: Radius.circular(15),
                bottomRight: Radius.circular(15),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.orange.withOpacity(0.3),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(50),
                bottomLeft: Radius.circular(50),
              ),
              child: Item(
                color: Colors.transparent, // جعل لون الـ Item شفاف ليظهر لون الـ Container
                item: numbers[index],
              ),
            ),
          );
        },
      ),
    );
  }
}