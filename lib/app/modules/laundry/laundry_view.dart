import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'laundry_controller.dart';

class LaundryView extends GetView<LaundryController> {
  const LaundryView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(LaundryController());
    final dateFormat = DateFormat('dd MMM yyyy, HH:mm');

    return Scaffold(
      appBar: AppBar(
        title: const Text('Laundry Explorer'),
        backgroundColor: Colors.purple[300],
        elevation: 2,
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.orders.isEmpty) {
          return const Center(
            child: Text('Belum ada data', style: TextStyle(fontSize: 16)),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(8),
          itemCount: controller.orders.length,
          itemBuilder: (context, index) {
            final item = controller.orders[index];

            return Card(
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              margin: const EdgeInsets.symmetric(vertical: 6),
              child: ListTile(
                contentPadding: const EdgeInsets.all(12),
                title: Text(
                  item.name,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 6),
                    Text('Email: ${item.email}'),
                    Text('Jenis Order: ${item.typeOrder}'),
                    Text(
                      'Tanggal Order: ${dateFormat.format(item.tanggalOrder)}',
                    ),
                    Text(
                      'Tanggal Selesai: ${dateFormat.format(item.tanggalSelesai)}',
                    ),
                  ],
                ),
              ),
            );
          },
        );
      }),
      floatingActionButton: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          FloatingActionButton.extended(
            heroTag: 'http',
            onPressed: controller.fetchDataHttp,
            label: const Text('Lihat order (HTTP)'),
            backgroundColor: Colors.purple[200],
          ),
          const SizedBox(height: 10),
          FloatingActionButton.extended(
            heroTag: 'dio',
            onPressed: controller.fetchDataDio,
            label: const Text('Lihat order disini (dio)'),
            backgroundColor: Colors.orange[400],
          ),
        ],
      ),
    );
  }
}
