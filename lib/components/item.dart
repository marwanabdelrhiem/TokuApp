import 'package:flutter/material.dart';
import 'package:test_app/components/item_info.dart';
import '../models/iteam_model.dart';

class Item extends StatelessWidget {
  const Item({super.key, required this.item, required this.color});

  final ItemModel item;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return SizedBox(                              // ← Container → SizedBox (no decoration needed)
      height: 100,
      child: Row(
        children: [
          // الصورة
          Container(
            color: const Color(0xfffff6dc),
            child: item.image != null             // ← null check instead of force unwrap
                ? Image.asset(item.image!)
                : const SizedBox(width: 80),
          ),

          // المعلومات + الصوت
          Expanded(                               // ← Expanded gives ItemInfo bounded width
            child: ItemInfo(
              item: item,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}