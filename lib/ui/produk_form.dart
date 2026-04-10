import 'package:flutter/material.dart';
import 'produk_detail.dart';
class ProdukForm extends StatefulWidget {
  const ProdukForm({super.key});

  @override
  _ProdukFormState createState() => _ProdukFormState();
}

class _ProdukFormState extends State<ProdukForm> {
  final _kodeProdukTextboxController = TextEditingController();
  final _namaProdukTextboxController = TextEditingController();
  final _hargaProdukTextboxController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Form Produk')),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _textboxkodeProduk(),
            _textboxkodenamaProduk(),
            _textboxkodeHargaProduk(),
            _tombolSimpan(),
          ],
        ),
      ),
    );
  }

  Widget _textboxkodeProduk() {
    return TextField(
      decoration: InputDecoration(labelText: "Kode Produk"),
      controller: _kodeProdukTextboxController,
    );
  }

  Widget _textboxkodenamaProduk() {
    return TextField(
      decoration: InputDecoration(labelText: "Nama Produk"),
      controller: _namaProdukTextboxController, // FIX
    );
  }

  Widget _textboxkodeHargaProduk() {
    return TextField(
      decoration: InputDecoration(labelText: "Harga Produk"),
      controller: _hargaProdukTextboxController, // FIX
    );
  }

  Widget _tombolSimpan() {
    return ElevatedButton(
      child: Text('Simpan'),
      onPressed: () {
        String kode_produk = _kodeProdukTextboxController.text;
        String nama_produk = _namaProdukTextboxController.text;
        int harga = int.parse(_hargaProdukTextboxController.text);

        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => 
            ProdukDetail(
              kodeProduk: kode_produk,
              namaProduk: nama_produk,
              harga: harga,
            ),
          ),
        );
      },
    );
  }
}