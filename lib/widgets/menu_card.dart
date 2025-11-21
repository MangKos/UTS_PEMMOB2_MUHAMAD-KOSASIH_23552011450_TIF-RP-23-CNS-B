// lib/widgets/menu_card.dart
import 'package:flutter/material.dart';
import '../models/menu_model.dart';

class MenuCard extends StatelessWidget {
  final MenuModel menu;
  final VoidCallback onAdd;
  final VoidCallback? onRemove;

  const MenuCard({
    super.key,
    required this.menu,
    required this.onAdd,
    this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    final hasItemDiscount = menu.discount > 0.0;
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
      child: ListTile(
        title: Text(menu.name),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(menu.category),
            SizedBox(height: 4),
            if (hasItemDiscount)
              Text(
                "Rp ${menu.getDiscountedPrice()}  (diskon ${ (menu.discount * 100).toStringAsFixed(0) }%)",
                style: TextStyle(fontWeight: FontWeight.bold, color: Colors.red),
              )
            else
              Text("Rp ${menu.price}", style: TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (onRemove != null)
              IconButton(icon: Icon(Icons.remove_circle_outline), onPressed: onRemove),
            IconButton(icon: Icon(Icons.add_circle_outline), onPressed: onAdd),
          ],
        ),
      ),
    );
  }
}
