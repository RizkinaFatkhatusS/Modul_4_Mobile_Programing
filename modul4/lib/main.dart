// //Kode 1
// // File: lib/main.dart
// import 'package:flutter/material.dart';
// import 'produk_page.dart'; // Impor halaman produk kita

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Aplikasi Produk',
//       theme: ThemeData(
//         primarySwatch: Colors.blue,
//       ),
//       home: ProdukPage(), // Mulai aplikasi di halaman ProdukPage
//       debugShowCheckedModeBanner: false,
//     );
//   }
// }

//Kode 2
// File: lib/main.dart (MODIFIKASI)

// import 'package:flutter/material.dart';
// import 'post_page.dart'; // <-- UBAH INI

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Aplikasi API',
//       theme: ThemeData(
//         primarySwatch: Colors.purple, // Ganti tema biar beda
//       ),
//       home: const PostPage(), // <-- UBAH INI
//       debugShowCheckedModeBanner: false,
//     );
//   }
// }

//Kode 3 final API KEY
// File: lib/main.dart (MODIFIKASI TERAKHIR)

import 'package:flutter/material.dart';
import 'weather_page.dart'; // <-- UBAH INI

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aplikasi Cuaca',
      theme: ThemeData(
        primarySwatch: Colors.indigo, // Ganti tema lagi
      ),
      home: const WeatherPage(), // <-- UBAH INI
      debugShowCheckedModeBanner: false,
    );
  }
}
