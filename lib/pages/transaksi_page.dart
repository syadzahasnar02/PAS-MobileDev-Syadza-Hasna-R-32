
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_flutter/components/my_button.dart';
import 'package:pas_flutter/components/my_inputfield2.dart';
import 'package:pas_flutter/controllers/transaksi_controller.dart';

class TransaksiPage extends StatelessWidget {
  TransaksiPage({super.key});

  final controller = Get.put(TransaksiController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F2F2),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "Detail Makanan",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFF171717),
          ),
        ),
        iconTheme: const IconThemeData(
          color: Color(0xFF171717),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.network(
                  controller.image,
                  height: 500,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    controller.harga,
                    style: const TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                      color:  Color(0xFF0F766E),
                    ),
                  ),

                  const SizedBox(height: 2),

                  Text(
                    controller.namaMakanan,
                    style: const TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF171717),
                    ),
                  ),

                  const SizedBox(height: 8),

                  const Divider(
                    height: 24,
                    color: Color(0xFFE0E0E0),
                  ),

                  const Text(
                    "Deskripsi",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF171717),
                    ),
                  ),

                  const SizedBox(height: 6),

                  Text(
                    controller.deskripsi,
                    maxLines: 3,
                    style: const TextStyle(
                      fontSize: 17,
                      color: Color(0xFF666666),
                    ),
                  ),

                  const Divider(
                    height: 24,
                    color: Color(0xFFE0E0E0),
                  ),

                  const SizedBox(height: 15),

                  MyInputField2(
                    myHint: "Masukkan jumlah item",
                    controller: controller.txtJumlahMakanan,
                    radius: 20,
                  ),

                  const SizedBox(height: 15),

                  MyButton(
                    text: 'Hitung Total Bayar',
                    onPressed: controller.transaksi,
                  ),

                  const SizedBox(height: 25),

                  Obx(() {
                    if (controller.hasil.value == false) {
                      return const SizedBox();
                    }

                    return Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(15),
                        border: Border.all(
                          color: const Color(0xFFE0E0E0),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Hasil Perhitungan',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF171717),
                            ),
                          ),

                          const SizedBox(height: 18),

                          Text(
                            'Subtotal: Rp${controller.subtotal.value.toStringAsFixed(0)}',
                          ),

                          const SizedBox(height: 12),

                          Text(
                            'PPN (5%): Rp${controller.jumlahPPN.value.toStringAsFixed(0)}',
                          ),

                          const Divider(
                            height: 25,
                            color: Color(0xFFE0E0E0),
                          ),

                          Text(
                            'Total Bayar: Rp${controller.totalBayar.value.toStringAsFixed(0)}',
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF0F766E),
                            ),
                          ),
                        ],
                      ),
                    );
                  }),

                  const SizedBox(height: 100),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
