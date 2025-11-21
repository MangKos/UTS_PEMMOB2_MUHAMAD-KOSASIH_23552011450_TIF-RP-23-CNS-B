// lib/pages/order_summary_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../blocs/order_cubit.dart';
import '../models/menu_model.dart';

class OrderSummaryPage extends StatelessWidget {
  const OrderSummaryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Ringkasan Pesanan")),
      body: BlocBuilder<OrderCubit, OrderState>(
        builder: (context, state) {
          final itemsList = state.items.entries.toList();
          return Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
                Expanded(
                  child: itemsList.isEmpty
                      ? Center(child: Text("Belum ada pesanan"))
                      : ListView.separated(
                          itemCount: itemsList.length,
                          separatorBuilder: (_, __) => Divider(),
                          itemBuilder: (context, i) {
                            final menu = itemsList[i].key;
                            final qty = itemsList[i].value;
                            return ListTile(
                              title: Text(menu.name),
                              subtitle: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("Harga satuan (after item diskon): Rp ${menu.getDiscountedPrice()}"),
                                  Text("Qty: $qty"),
                                ],
                              ),
                              trailing: SizedBox(
                                width: 120,
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    IconButton(
                                      icon: Icon(Icons.remove),
                                      onPressed: () => context.read<OrderCubit>().removeFromOrder(menu),
                                    ),
                                    Text(qty.toString()),
                                    IconButton(
                                      icon: Icon(Icons.add),
                                      onPressed: () => context.read<OrderCubit>().addToOrder(menu),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                ),
                Divider(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Subtotal (setelah diskon item):"),
                    Text("Rp ${state.subtotal}"),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Total diskon item:"),
                    Text("- Rp ${state.itemDiscountTotal}"),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Diskon global:"),
                    Text("- Rp ${state.globalDiscount}"),
                  ],
                ),
                Divider(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Total akhir:", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    Text("Rp ${state.total}", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: state.items.isEmpty ? null : () => context.read<OrderCubit>().clearOrder(),
                        child: Text("Bersihkan"),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: state.items.isEmpty
                            ? null
                            : () {
                                // contoh aksi checkout sederhana
                                showDialog(
                                  context: context,
                                  builder: (_) => AlertDialog(
                                    title: Text("Bayar"),
                                    content: Text("Total yang harus dibayar: Rp ${state.total}"),
                                    actions: [
                                      TextButton(onPressed: () => Navigator.pop(context), child: Text("Tutup")),
                                      TextButton(
                                        onPressed: () {
                                          // Clear order and close
                                          context.read<OrderCubit>().clearOrder();
                                          Navigator.pop(context);
                                          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Pembayaran sukses")));
                                        },
                                        child: Text("Konfirmasi"),
                                      ),
                                    ],
                                  ),
                                );
                              },
                        child: Text("Bayar"),
                      ),
                    ),
                  ],
                )
              ],
            ),
          );
        },
      ),
    );
  }
}
