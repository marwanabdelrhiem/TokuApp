import 'package:flutter/material.dart';
import 'package:test_app/components/phrases_item.dart';
import 'package:test_app/models/iteam_model.dart';

class PhrasesPage extends StatelessWidget {
  const PhrasesPage({super.key});

  final List<ItemModel> phrasesList = const [
    ItemModel(
      sound: "sounds/phrases/are_you_coming.wav",
      enName: "are_you_coming",
      jpName: "Kuru no?",
    ),
    ItemModel(
      sound: "sounds/phrases/dont_forget_to_subscribe.wav",
      enName: "dont_forget_to_subscribe",
      jpName: "Kōdoku o o wasurenaku",
    ),
    ItemModel(
      sound: "sounds/phrases/how_are_you_feeling.wav",
      enName: "how_are_you_feeling",
      jpName: "Go kibun wa ikagadesu ka",
    ),
    ItemModel(
      sound: "sounds/phrases/i_love_anime.wav",
      enName: "i_love_anime",
      jpName: "Anime daisuki",
    ),
    ItemModel(
      sound: "sounds/phrases/i_love_programming.wav",
      enName: "i_love_programming",
      jpName: "Puroguramingu ga daisukidesu",
    ),
    ItemModel(
      sound: "sounds/phrases/programming_is_easy.wav",
      enName: "programming_is_easy",
      jpName: "Puroguramingu wa kantanda",
    ),
    ItemModel(
      sound: "sounds/phrases/what_is_your_name.wav",
      enName: "what_is_your_name.wav",
      jpName: "Anata no namae wa nandesuka",
    ),
    ItemModel(
      sound: "sounds/phrases/where_are_you_going.wav",
      enName: "where_are_you_going",
      jpName: "Doko ni iku no",
    ),
    ItemModel(
      sound: "sounds/phrases/yes_im_coming.wav",
      enName: "yes_im_coming.wav",
      jpName: "Hai, ikimasu",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // لون خلفية فاتح مستوحى من لون الصفحة الأساسي
      backgroundColor: const Color(0xffe1f5fe),
      appBar: AppBar(
        centerTitle: true,
        elevation: 0,
        title: const Text(
          "Phrases",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.5,
          ),
        ),
        backgroundColor: const Color(0xff50A7ce),
        // إضافة انحناء بسيط للـ AppBar
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(15)),
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 20),
        itemCount: phrasesList.length,
        itemBuilder: (context, index) {
          return Container(
            margin: const EdgeInsets.only(bottom: 15),
            decoration: BoxDecoration(
              color: const Color(0xff50A7ce),
              // تصميم يشبه فقاعات الكلام (Rounded edges with one sharp corner)
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(25),
                topRight: Radius.circular(25),
                bottomRight: Radius.circular(25),
                bottomLeft: Radius.circular(4),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.blue.withOpacity(0.2),
                  blurRadius: 10,
                  offset: const Offset(4, 4),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(25),
              child: PhrasesItem(
                color: Colors.transparent, // شفاف لنستخدم لون الحاوية
                item: phrasesList[index],
              ),
            ),
          );
        },
      ),
    );
  }
}