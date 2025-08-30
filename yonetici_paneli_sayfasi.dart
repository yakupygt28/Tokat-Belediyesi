import 'package:flutter/material.dart';
import 'ariza_liste_sayfasi.dart';
import 'istekler_sayfasi.dart';
import 'duyuru_ekle_sayfasi.dart';
import 'main.dart'; // AnaEkran için

class YoneticiPaneliSayfasi extends StatelessWidget {
  void _arizalariGoster(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => ArizaListeSayfasi()),
    );
  }

  void _istekleriGoster(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => IsteklerSayfasi()),
    );
  }

  void _duyuruYap(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => DuyuruEkleSayfasi()),
    );
  }

  Future<bool> _onWillPop(BuildContext context) async {
    bool? shouldExit = await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Çıkış Yap'),
        content: const Text('Çıkış yapmak istiyor musunuz?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Hayır'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Evet'),
          ),
        ],
      ),
    );

    if (shouldExit == true) {
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (context) => AnaEkran()),
        (Route<dynamic> route) => false,
      );
      return false;
    }

    return false;
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () => _onWillPop(context),
      child: Scaffold(
        appBar: AppBar(title: const Text("Yönetici Paneli")),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    minimumSize: Size(double.infinity, 60),
                    textStyle: TextStyle(fontSize: 18),
                  ),
                  onPressed: () => _arizalariGoster(context),
                  child: const Text("Arızaları Görüntüle"),
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    minimumSize: Size(double.infinity, 60),
                    textStyle: TextStyle(fontSize: 18),
                  ),
                  onPressed: () => _istekleriGoster(context),
                  child: const Text("İstekleri Görüntüle"),
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    minimumSize: Size(double.infinity, 60),
                    textStyle: TextStyle(fontSize: 18),
                  ),
                  onPressed: () => _duyuruYap(context),
                  child: const Text("Duyuru Yap"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
