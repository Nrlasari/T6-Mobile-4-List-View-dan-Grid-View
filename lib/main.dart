import 'package:flutter/material.dart';
import 'package:p6_katalogwisata/homePage.dart';

void main() {
  runApp(const MyApp());
}

final List<Map<String, String>> data_wisata = [
  {
    'nama': 'Lauterbrunnen',
    'lokasi': 'Swiss',
    'gambar': 'https://images.unsplash.com/photo-1697126437265-434b2eb61108?auto=format&fit=crop&w=1200&q=85',
    'deskripsi': 'Lauterbrunnen adalah desa kecil di Swiss yang dikelilingi pegunungan tinggi dan air terjun. Suasananya terlihat tenang dengan rumah-rumah khas Swiss di tengah lembah hijau. Tempat ini cocok untuk menikmati pemandangan alam dan berjalan santai.',
  },
  {
    'nama': 'Múlafossur Waterfall',
    'lokasi': 'Kepulauan Faroe',
    'gambar': 'https://images.unsplash.com/photo-1700423934348-a835dfe19d52?auto=format&fit=crop&w=1200&q=85',
    'deskripsi': 'Air terjun Múlafossur menjadi salah satu pemandangan paling menarik di Kepulauan Faroe. Airnya jatuh langsung ke laut dari tebing yang cukup tinggi. Di sekitarnya juga terdapat desa kecil bernama Gásadalur yang membuat pemandangannya semakin menarik.',
  },
  {
    'nama': 'Hallstatt',
    'lokasi': 'Austria',
    'gambar': 'https://images.unsplash.com/photo-1770588054022-ae99a98bdfcd?auto=format&fit=crop&w=1200&q=85',
    'deskripsi': 'Hallstatt merupakan desa kecil di Austria yang berada tepat di tepi danau dan dikelilingi pegunungan. Bangunan-bangunan klasiknya terlihat indah saat dipantulkan oleh air danau. Suasananya cukup tenang dan membuat tempat ini menarik untuk dikunjungi.',
  },
  {
    'nama': 'Plitvice Lakes',
    'lokasi': 'Kroasia',
    'gambar': 'https://images.unsplash.com/photo-1666223193902-7b9bbc546e58?auto=format&fit=crop&w=1200&q=85',
    'deskripsi': 'Plitvice Lakes merupakan kawasan taman nasional di Kroasia yang terkenal dengan danau berwarna biru kehijauan dan air terjunnya. Pengunjung bisa berjalan melalui jalur kayu yang dibuat di sekitar danau. Pemandangan hutan dan airnya membuat tempat ini terasa berbeda dari destinasi wisata lainnya.',
  },
];

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Katalog Wisata',
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}
