import 'package:flutter/material.dart';
import 'form_page.dart'; // Import Halaman 2

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueGrey,
        title: Container(
          decoration: BoxDecoration(
          ),
          child: Text(
            "Halaman 1: Home Page",
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
            ),
          ),
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0), // [cite: 19]
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center, // [cite: 19]
            children: <Widget>[
              const Text(
                'Selamat Datang di Aplikasi Flutter Sederhana!',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 30),
              // Tombol untuk navigasi ke FormPage
              ElevatedButton( // [cite: 19]
                onPressed: () {
                  // Implementasi Navigasi: Navigator.push() [cite: 13]
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const FormPage(),
                    ),
                  );
                },
                child: const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  child: Text(
                    'Isi Form', // [cite: 4]
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}