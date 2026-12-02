import 'package:get/get.dart';
import 'package:pas_flutter/models/makanan_model.dart';

class ListMakananController extends GetxController {
  List<MakananModel> listMakanan = [
    MakananModel(
      namaMakanan: "Nasi Goreng Spesial",
      harga: " Rp25.000",
      deskripsi: "Nasi goreng bumbu rempah dengan telur mata sapi, ayam suwir, dan kerupuk",
      image: "https://i.pinimg.com/1200x/48/7f/2d/487f2d664ab0a17471c0229f39cee0b9.jpg",
    ),
    MakananModel(
      namaMakanan: "Ayam Bakar Madu",
      harga: "Rp30.000",
      deskripsi: " Ayam bakar olesan madu murni lengkap dengan sambal, terasi dan lalapan",
      image: "https://i.pinimg.com/1200x/66/2a/24/662a24fc1442327dceac16872eec1bb6.jpg",
    ),
    MakananModel(
      namaMakanan: "Sate Ayam Madura",
      harga: "Rp28.000",
      deskripsi: " 10 tusuk sate ayam daging pilihan dengan siraman, bumbu kacang kental.",
      image: "https://i.pinimg.com/736x/6b/0e/49/6b0e4913e0ad120776bb65757180ad84.jpg",
    ),
    MakananModel(
      namaMakanan: "Mie Ayam Bakso",
      harga: "Rp20.000",
      deskripsi: "Mie kenyal dengan topping ayam kecap, sawi hijau, dan 2 butir bakso sapi.",
      image: "https://i.pinimg.com/736x/46/6d/d3/466dd3d62f2d7a1b6266ba6fa63f97ac.jpg",
    ),
    MakananModel(
      namaMakanan: "Es Teh Manis Jumbo",
      harga: "Rp8.000",
      deskripsi:
          " Minuman teh melati segar dengan gula asli dan es batu kristal.",
      image: "https://i.pinimg.com/1200x/ea/dc/39/eadc39b5c1c270cd4846bf31636fe8d6.jpg",
    ),
  ].obs;
}
