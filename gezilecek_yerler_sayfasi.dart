import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'models/gezilecek_yer_model.dart';

class GezilecekYerlerSayfasi extends StatefulWidget {
  const GezilecekYerlerSayfasi({Key? key}) : super(key: key);

  @override
  _GezilecekYerlerSayfasiState createState() => _GezilecekYerlerSayfasiState();
}

class _GezilecekYerlerSayfasiState extends State<GezilecekYerlerSayfasi> {
  List<GezilecekYer> gezilecekYerler = [];

  @override
  void initState() {
    super.initState();
    loadGezilecekYerler();
  }

  Future<void> loadGezilecekYerler() async {
    final String jsonString =
        await rootBundle.loadString('assets/gezilecek_yerler.json');
    final List<dynamic> jsonData = json.decode(jsonString);
    setState(() {
      gezilecekYerler =
          jsonData.map((item) => GezilecekYer.fromJson(item)).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Gezilecek Yerler'),
      ),
      body: gezilecekYerler.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: gezilecekYerler.length,
              itemBuilder: (context, index) {
                final yer = gezilecekYerler[index];
                return Card(
                  margin: const EdgeInsets.all(8.0),
                  child: Column(
                    children: [
                      Image.network(
                        yer.gorsel,
                        height: 200,
                        width: double.infinity,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return const Icon(Icons.broken_image, size: 100);
                        },
                      ),
                      ListTile(
                        title: Text(yer.isim),
                        subtitle: Text(yer.aciklama),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}
