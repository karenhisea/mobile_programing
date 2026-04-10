import 'package:flutter/material.dart';
import 'package:firstproject/ui/produk_form.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'aplikasi flutter pertama',
      home: ProdukForm(),
    );
  }
}