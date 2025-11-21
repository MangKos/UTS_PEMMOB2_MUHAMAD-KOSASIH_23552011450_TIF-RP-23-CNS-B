import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'blocs/order_cubit.dart';
import 'pages/order_home_page.dart';
import 'models/menu_model.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final List<MenuModel> menus = [
      MenuModel(id: "1", name: "Nasi Goreng", price: 20000, category: "Makanan", discount: 0.0),
      MenuModel(id: "2", name: "Mie Ayam", price: 15000, category: "Makanan", discount: 0.0),
      MenuModel(id: "3", name: "Ayam Bakar", price: 25000, category: "Makanan", discount: 0.05),
      MenuModel(id: "4", name: "Sate Ayam", price: 18000, category: "Makanan", discount: 0.0),
      MenuModel(id: "5", name: "Es Teh", price: 5000, category: "Minuman", discount: 0.0),
      MenuModel(id: "6", name: "Kopi Hitam", price: 8000, category: "Minuman", discount: 0.1),
      MenuModel(id: "7", name: "Jus Jeruk", price: 10000, category: "Minuman", discount: 0.0),
      MenuModel(id: "8", name: "Kerupuk", price: 3000, category: "Makanan Ringan", discount: 0.0),
      MenuModel(id: "9", name: "Tempe Goreng", price: 5000, category: "Makanan Ringan", discount: 0.0),
      MenuModel(id: "10", name: "Pisang Goreng", price: 4000, category: "Makanan Ringan", discount: 0.0),
      MenuModel(id: "11", name: "Kentang Goreng", price: 6000, category: "Makanan Ringan", discount: 0.05),
    ];

    return BlocProvider(
      create: (_) => OrderCubit(),
      child: MaterialApp(
        title: 'Warung Makan - Kasir',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        home: OrderHomePage(menus: menus),
      ),
    );
  }
}
