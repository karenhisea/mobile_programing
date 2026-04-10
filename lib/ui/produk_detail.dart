import 'package:flutter/material.dart';

class ProdukDetail extends StatelessWidget {
  final String kodeProduk;
  final String namaProduk;
  final int harga;

  const ProdukDetail({super.key, 
    required this.kodeProduk,
    required this.namaProduk,
    required this.harga, 
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Detail Produk')),
      body: Column(
        children: [
          Text("Kode: $kodeProduk"),
          Text("Nama: $namaProduk"),
          Text("Harga: $harga"),
        ],
      ),
    );
  }
}