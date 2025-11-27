// // File: lib/produk_model.dart

// class Produk {
//   // 1. Properti (variabel) yang akan dimiliki setiap produk
//   final String nama;
//   final String deskripsi;
//   final int harga;
//   final String imageUrl;

//   // 2. Konstruktor (cara membuat objek produk)
//   Produk({
//     required this.nama,
//     required this.deskripsi,
//     required this.harga,
//     required this.imageUrl,
//   });
// }
//

//kode ke2 setelah ubah file 
// File: lib/post_model.dart
// (Ganti nama file dari produk_model.dart)

class Post {
  final int userId;
  final int id;
  final String title;
  final String body;

  Post({
    required this.userId,
    required this.id,
    required this.title,
    required this.body,
  });

  // 4. Factory constructor untuk parsing JSON
  // Ini adalah fungsi yang mengubah data PETA (JSON)
  // menjadi objek Post kita.
  factory Post.fromJson(Map<String, dynamic> json) {
    return Post(
      userId: json['userId'],
      id: json['id'],
      title: json['title'],
      body: json['body'],
    );
  }
}