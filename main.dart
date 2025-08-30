import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

import 'ariza_sayfasi.dart';
import 'belediye_hakkinda_sayfasi.dart';
import 'duyurular_sayfasi.dart';
import 'yonetici_giris_sayfasi.dart';
import 'gezilecek_yerler_sayfasi.dart';
import 'istek_sayfasi.dart';
import 'personel_giris_sayfasi.dart';
import 'personel_kayit_sayfasi.dart';
import 'personel_paneli_sayfasi.dart'; 

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tokat Belediyesi',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.teal),
      home: AnaEkran(),
      routes: {
        '/personelKayit': (context) => PersonelKayitSayfasi(),
        '/personelPaneli': (context) => PersonelPaneliSayfasi(), // <- BURAYI EKLE
      },
    );
  }
}

class AnaEkran extends StatelessWidget {
  final List<Map<String, dynamic>> menuItems = [
    {'title': 'Arıza', 'icon': Icons.build},
    {'title': 'İstek', 'icon': Icons.message},
    {'title': 'Gezilecek Yerler', 'icon': Icons.map},
    {'title': 'Duyurular', 'icon': Icons.campaign},
    {'title': 'Belediye Hakkında', 'icon': Icons.info},
    {'title': 'Yönetici Giriş', 'icon': Icons.admin_panel_settings},
    {'title': 'Belediye Personeli Giriş', 'icon': Icons.engineering},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tokat Belediyesi'), centerTitle: true),
      body: GridView.builder(
        itemCount: menuItems.length,
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
          childAspectRatio: 1.2,
        ),
        itemBuilder: (context, index) {
          return ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.teal[100],
              foregroundColor: Colors.black87,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            ),
            onPressed: () {
              switch (menuItems[index]['title']) {
                case 'Arıza':
                  Navigator.push(context, MaterialPageRoute(builder: (context) => ArizaSayfasi()));
                  break;
                case 'İstek':
                  Navigator.push(context, MaterialPageRoute(builder: (context) => IstekSayfasi()));
                  break;
                case 'Gezilecek Yerler':
                  Navigator.push(context, MaterialPageRoute(builder: (context) => GezilecekYerlerSayfasi()));
                  break;
                case 'Duyurular':
                  Navigator.push(context, MaterialPageRoute(builder: (context) => DuyurularSayfasi()));
                  break;
                case 'Belediye Hakkında':
                  Navigator.push(context, MaterialPageRoute(builder: (context) => BelediyeHakkindaSayfasi()));
                  break;
                case 'Yönetici Giriş':
                  Navigator.push(context, MaterialPageRoute(builder: (context) => YoneticiGirisSayfasi()));
                  break;
                case 'Belediye Personeli Giriş':
                  Navigator.push(context, MaterialPageRoute(builder: (context) => PersonelGirisSayfasi()));
                  break;
              }
            },
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(menuItems[index]['icon'], size: 40),
                const SizedBox(height: 10),
                Text(menuItems[index]['title'], textAlign: TextAlign.center),
              ],
            ),
          );
        },
      ),
    );
  }
}
