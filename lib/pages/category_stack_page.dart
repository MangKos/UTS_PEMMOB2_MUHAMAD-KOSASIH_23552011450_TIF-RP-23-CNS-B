// lib/pages/category_stack_page.dart
import 'package:flutter/material.dart';

class CategoryStackPage extends StatelessWidget {
  final List<String> categories;
  final String selected;
  final ValueChanged<String> onCategorySelected;

  const CategoryStackPage({
    super.key,
    required this.categories,
    required this.selected,
    required this.onCategorySelected,
  });

  @override
  Widget build(BuildContext context) {
    // Kita buat posisi chip secara manual menggunakan Stack + Positioned
    // Agar responsive kita gunakan MediaQuery width untuk menghitung posisi horizontal
    final width = MediaQuery.of(context).size.width;
    final spacing = 100.0;

    return SizedBox(
      height: 70,
      child: Stack(
        children: List.generate(categories.length, (i) {
          final left = 12.0 + (i * spacing);
          final cat = categories[i];
          final isSelected = cat == selected;
          return Positioned(
            left: left,
            top: 12,
            child: GestureDetector(
              onTap: () => onCategorySelected(cat),
              child: Chip(
                label: Text(cat),
                backgroundColor: isSelected ? Theme.of(context).colorScheme.primary : null,
                labelStyle: TextStyle(color: isSelected ? Colors.white : null),
              ),
            ),
          );
        }),
      ),
    );
  }
}
