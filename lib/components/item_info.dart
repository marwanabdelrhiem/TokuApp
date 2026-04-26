import 'package:flutter/material.dart';
import 'package:test_app/models/iteam_model.dart';

class ItemInfo extends StatelessWidget {
  const ItemInfo({super.key, required this.item, required this.color});

  final ItemModel item;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: color,                  // ← no width here
      child: Row(
        mainAxisSize: MainAxisSize.max,   // ← fill all available width
        children: [
          const SizedBox(width: 16),

          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(item.jpName,
                  style: const TextStyle(color: Colors.white, fontSize: 18)),
              Text(item.enName,
                  style: const TextStyle(color: Colors.white, fontSize: 18)),
            ],
          ),

          const Spacer(),

          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: IconButton(
              onPressed: item.playSound,
              icon: const Icon(Icons.play_arrow, color: Colors.white, size: 30),
            ),
          ),
        ],
      ),
    );
  }
}