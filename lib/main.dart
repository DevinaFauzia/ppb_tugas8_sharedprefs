import 'package:flutter/material.dart';
import 'storage.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController namaController = TextEditingController();
  String namaTersimpan = "";

  @override
  void initState() {
    super.initState();
    loadData();
  }

  void loadData() async {
    String nama = await Storage.loadNama();
    setState(() {
      namaTersimpan = nama;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Input Nama"),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: namaController,
              decoration: InputDecoration(
                labelText: "Inputkan Nama",
                labelStyle: TextStyle(color: const Color.fromARGB(255, 154, 182, 210)),
                filled: true,
                fillColor: Colors.blue.shade50,
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: const Color.fromARGB(255, 166, 200, 228), width: 2),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: const Color.fromARGB(255, 6, 54, 102), width: 2),
                ),
              ),
              cursorColor: Colors.blue.shade700,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                await Storage.saveNama(namaController.text);
                loadData();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
              ),
              child: const Text("Simpan"),
            ),
            const SizedBox(height: 20),
            Text(
              "Nama tersimpan: $namaTersimpan",
              style: const TextStyle(fontSize: 18),
            )
          ],
        ),
      ),
    );
  }
}
