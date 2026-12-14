import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'views/mahasiswa_view01.dart';
import 'views/matakuliah_view.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Aplikasi Akademik',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const HomeMenu(),
    );
  }
}

class HomeMenu extends StatelessWidget {
  const HomeMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Menu Utama Akademik')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () => Get.to(() => MahasiswaView()),
              child: const Text('Data Mahasiswa (Pertemuan 1 & 2)'),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => Get.to(() => const MataKuliahPage()),
              child: const Text('Data Mata Kuliah & PDF (Pertemuan 3)'),
            ),
          ],
        ),
      ),
    );
  }
}