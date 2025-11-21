// lib/blocs/order_cubit.dart
import 'package:flutter_bloc/flutter_bloc.dart';
import '../models/menu_model.dart';

class OrderState {
  final Map<MenuModel, int> items; // MenuModel -> quantity
  final int subtotal; // jumlah sebelum diskon global dan setelah diskon item
  final int itemDiscountTotal; // total pengurangan karena diskon item
  final int globalDiscount; // diskon global (mis. bonus 10% jika > threshold)
  final int total; // final total setelah semua diskon
  final String selectedCategory;

  OrderState({
    required this.items,
    required this.subtotal,
    required this.itemDiscountTotal,
    required this.globalDiscount,
    required this.total,
    required this.selectedCategory,
  });

  factory OrderState.initial() {
    return OrderState(
      items: {},
      subtotal: 0,
      itemDiscountTotal: 0,
      globalDiscount: 0,
      total: 0,
      selectedCategory: "Makanan",
    );
  }

  OrderState copyWith({
    Map<MenuModel, int>? items,
    int? subtotal,
    int? itemDiscountTotal,
    int? globalDiscount,
    int? total,
    String? selectedCategory,
  }) {
    return OrderState(
      items: items ?? this.items,
      subtotal: subtotal ?? this.subtotal,
      itemDiscountTotal: itemDiscountTotal ?? this.itemDiscountTotal,
      globalDiscount: globalDiscount ?? this.globalDiscount,
      total: total ?? this.total,
      selectedCategory: selectedCategory ?? this.selectedCategory,
    );
  }
}

class OrderCubit extends Cubit<OrderState> {
  OrderCubit() : super(OrderState.initial());

  static const int GLOBAL_DISCOUNT_THRESHOLD = 100000; // Rp 100.000
  static const double GLOBAL_DISCOUNT_RATE = 0.10; // 10%

  /// Tambah 1 unit (atau qty tertentu jika diberikan)
  void addToOrder(MenuModel menu, {int qty = 1}) {
    final newItems = Map<MenuModel, int>.from(state.items);
    newItems.update(menu, (v) => v + qty, ifAbsent: () => qty);
    _recalculate(newItems);
  }

  /// Kurangi 1 unit (atau qty tertentu); jika qty jadi 0 => hapus item
  void removeFromOrder(MenuModel menu, {int qty = 1}) {
    final newItems = Map<MenuModel, int>.from(state.items);
    if (!newItems.containsKey(menu)) return;
    final current = newItems[menu]!;
    final newQty = current - qty;
    if (newQty > 0) {
      newItems[menu] = newQty;
    } else {
      newItems.remove(menu);
    }
    _recalculate(newItems);
  }

  /// Set quantity persis
  void updateQuantity(MenuModel menu, int qty) {
    final newItems = Map<MenuModel, int>.from(state.items);
    if (qty <= 0) {
      newItems.remove(menu);
    } else {
      newItems[menu] = qty;
    }
    _recalculate(newItems);
  }

  /// Hapus semua pesanan
  void clearOrder() {
    _recalculate({});
  }

  /// Pilih kategori untuk filter menu
  void selectCategory(String category) {
    emit(state.copyWith(selectedCategory: category));
  }

  /// Mengembalikan total harga sebelum diskon global (sudah memperhitungkan diskon item)
  int getTotalBeforeGlobalDiscount() {
    return state.subtotal;
  }

  /// Mengembalikan total akhir setelah semua diskon
  int getTotal() {
    return state.total;
  }

  /// Internal: hitung subtotal, diskon item, diskon global, total akhir; lalu emit state baru
  void _recalculate(Map<MenuModel, int> items) {
    int subtotal = 0;
    int itemDiscountTotal = 0;

    items.forEach((menu, qty) {
      final pricePerUnit = menu.price;
      final priceAfterItemDiscount = menu.getDiscountedPrice();
      subtotal += priceAfterItemDiscount * qty;

      // Total pengurangan yang disebabkan diskon item:
      final discountPerUnit = pricePerUnit - priceAfterItemDiscount;
      itemDiscountTotal += discountPerUnit * qty;
    });

    // Diskon global (bonus): jika subtotal awal (sebelum global) > threshold => beri rate
    int globalDiscount = 0;
    // Per instruksi bonus: "Tambahkan fitur diskon total transaksi sebesar 10% apabila total belanja lebih dari Rp100.000"
    // Perlu ketelitian: kita mengaplikasikan global discount pada subtotal (yang sudah memperhitungkan diskon item)
    if (subtotal > GLOBAL_DISCOUNT_THRESHOLD) {
      globalDiscount = (subtotal * GLOBAL_DISCOUNT_RATE).toInt();
    }

    final total = subtotal - globalDiscount;

    emit(OrderState(
      items: items,
      subtotal: subtotal,
      itemDiscountTotal: itemDiscountTotal,
      globalDiscount: globalDiscount,
      total: total,
      selectedCategory: state.selectedCategory,
    ));
  }
}
