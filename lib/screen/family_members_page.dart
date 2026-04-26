import 'package:flutter/material.dart';
import 'package:test_app/components/item.dart';
import 'package:test_app/models/iteam_model.dart';

class FamilMembersPage extends StatelessWidget {
  const FamilMembersPage({super.key});

  final List<ItemModel> numbers = const [
    ItemModel(
      sound: "sounds/family_members/father.wav",
      image: "assets/images/family_members/family_father.png",
      enName: "FATHER",
      jpName: "Chichioya",
    ),
    ItemModel(
      sound: "sounds/family_members/mother.wav",
      image: "assets/images/family_members/family_mother.png",
      enName: "mother",
      jpName: "Hahaoya",
    ),
    ItemModel(
      sound: "sounds/family_members/daughter.wav",
      image: "assets/images/family_members/family_daughter.png",
      enName: "daughter",
      jpName: "Musume",
    ),
    ItemModel(
      sound: "sounds/family_members/grand father.wav",
      image: "assets/images/family_members/family_grandfather.png",
      enName: "grandfather",
      jpName: "Sofu",
    ),
    ItemModel(
      sound: "sounds/family_members/grand mother.wav",
      image: "assets/images/family_members/family_grandmother.png",
      enName: "grand mother",
      jpName: "Sobo",
    ),
    ItemModel(
      sound: "sounds/family_members/older bother.wav",
      image: "assets/images/family_members/family_older_brother.png",
      enName: "older_brother",
      jpName: "Ani",
    ),
    ItemModel(
      sound: "sounds/family_members/older sister.wav",
      image: "assets/images/family_members/family_older_sister.png",
      enName: "older_sister",
      jpName: "Ane",
    ),
    ItemModel(
      sound: "sounds/family_members/son.wav",
      image: "assets/images/family_members/family_son.png",
      enName: "son",
      jpName: "Musuko",
    ),
    ItemModel(
      sound: "sounds/family_members/younger brohter.wav",
      image: "assets/images/family_members/family_younger_brother.png",
      enName: "younger_brother",
      jpName: "Otōto",
    ),
    ItemModel(
      sound: "sounds/family_members/younger sister.wav",
      image: "assets/images/family_members/family_younger_sister.png",
      enName: "younger_sister",
      jpName: "Imōto",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0XFFFEF6DB), // الخلفية الكريمي المتناسقة مع Toku
      appBar: AppBar(
        centerTitle: true,
        elevation: 2,
        title: const Text(
          "Family Members",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
        backgroundColor: const Color(0xff558837),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 15),
        itemCount: numbers.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 12.0),
            child: Container(
              decoration: BoxDecoration(
                color: const Color(0xff558837),
                borderRadius: BorderRadius.circular(20), // زوايا دائرية ناعمة
                border: Border.all(
                  color: Colors.white.withOpacity(0.3), // إطار أبيض خفيف
                  width: 2,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.15),
                    blurRadius: 6,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(18), // أصغر قليلاً من الـ Container لضبط الشكل
                child: Item(
                  color: Colors.transparent, // شفاف لاستخدام لون الحاوية
                  item: numbers[index],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}