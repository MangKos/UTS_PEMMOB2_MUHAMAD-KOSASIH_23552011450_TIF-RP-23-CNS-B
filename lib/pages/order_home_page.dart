// lib/pages/order_home_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../models/menu_model.dart';
import '../blocs/order_cubit.dart';
import '../widgets/menu_card.dart';
import 'order_summary_page.dart';
import 'category_stack_page.dart';

class OrderHomePage extends StatelessWidget {
  final List<MenuModel> menus;

  const OrderHomePage({super.key, required this.menus});

  @override
  Widget build(BuildContext context) {
    final categories = ["Makanan", "Minuman", "Makanan Ringan"];

    return BlocBuilder<OrderCubit, OrderState>(
      builder: (context, state) {
        final filteredMenus = menus.where((m) => m.category == state.selectedCategory).toList();

        return Scaffold(
          appBar: AppBar(
            title: const Text("Kasir Warung Makan"),
          ),
          body: Stack(
            children: [
              Column(
                children: [
                  CategoryStackPage(
                    categories: categories,
                    selected: state.selectedCategory,
                    onCategorySelected: (cat) => context.read<OrderCubit>().selectCategory(cat),
                  ),
                  Expanded(
                    child: ListView.builder(
                      itemCount: filteredMenus.length,
                      itemBuilder: (context, i) {
                        final menu = filteredMenus[i];
                        return MenuCard(
                          menu: menu,
                          onAdd: () => context.read<OrderCubit>().addToOrder(menu),
                          onRemove: () => context.read<OrderCubit>().removeFromOrder(menu),
                        );
                      },
                    ),
                  ),
                ],
              ),
              Positioned(
                bottom: 16,
                left: 16,
                child: Container(
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.primary,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: const EdgeInsets.all(12),
                  child: IconButton(
                    icon: const Icon(Icons.shopping_cart, color: Colors.white),
                    onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const OrderSummaryPage())),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
