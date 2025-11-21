// lib/models/menu_model.dart
class MenuModel {
  final String id;
  final String name;
  final int price; // harga per unit (dalam rupiah, integer)
  final String category;
  final double discount; // nilai antara 0.0 - 1.0 (mis. 0.1 = 10%)

  MenuModel({
    required this.id,
    required this.name,
    required this.price,
    required this.category,
    this.discount = 0.0,
  });

  /// Mengembalikan harga 1 unit setelah diskon item (int)
  int getDiscountedPrice() {
    // Hitung diskon per item lalu bulatkan ke int
    final discounted = price - (price * discount);
    return discounted.toInt();
  }

  // Untuk mempermudah penggunaan di Map/Set: override equality berdasarkan id
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MenuModel && runtimeType == other.runtimeType && id == other.id;

  @override
  int get hashCode => id.hashCode;
}
