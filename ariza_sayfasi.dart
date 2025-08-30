import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:geolocator/geolocator.dart';

class ArizaSayfasi extends StatefulWidget {
  @override
  _ArizaSayfasiState createState() => _ArizaSayfasiState();
}

class _ArizaSayfasiState extends State<ArizaSayfasi> {
  final TextEditingController _adController = TextEditingController();
  final TextEditingController _aciklamaController = TextEditingController();
  Position? _konum;
  bool _yukleniyor = false;

  Future<void> _konumAl() async {
    LocationPermission izin = await Geolocator.checkPermission();
    if (izin == LocationPermission.denied || izin == LocationPermission.deniedForever) {
      izin = await Geolocator.requestPermission();
    }

    if (izin == LocationPermission.always || izin == LocationPermission.whileInUse) {
      Position pozisyon = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );
      if (!mounted) return;
      setState(() {
        _konum = pozisyon;
      });
    }
  }

  Future<void> _veriyiGonder() async {
    if (_adController.text.isEmpty || _aciklamaController.text.isEmpty || _konum == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Lütfen tüm alanları doldurun.')),
      );
      return;
    }

    if (!mounted) return;
    setState(() {
      _yukleniyor = true;
    });

    try {
      await FirebaseFirestore.instance.collection('arizalar').add({
        'ad': _adController.text.trim(),
        'aciklama': _aciklamaController.text.trim(),
        'konum': {
          'enlem': _konum!.latitude,
          'boylam': _konum!.longitude,
        },
        'tarih': FieldValue.serverTimestamp(),
      });

      if (!mounted) return;
      setState(() {
        _adController.clear();
        _aciklamaController.clear();
        _konum = null;
        _yukleniyor = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('✅ Arıza başarıyla gönderildi!'),
          backgroundColor: Colors.green,
          behavior: SnackBarBehavior.floating,
          duration: Duration(seconds: 3),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _yukleniyor = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Bir hata oluştu: $e')),
      );
    }
  }

  @override
  void dispose() {
    _adController.dispose();
    _aciklamaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Arıza Bildir'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: _yukleniyor
            ? Center(child: CircularProgressIndicator())
            : SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    TextField(
                      controller: _adController,
                      decoration: InputDecoration(labelText: 'Ad Soyad'),
                    ),
                    TextField(
                      controller: _aciklamaController,
                      decoration: InputDecoration(labelText: 'Açıklama'),
                      maxLines: 3,
                    ),
                    SizedBox(height: 10),
                    _konum != null
                        ? Text('Konum: ${_konum!.latitude}, ${_konum!.longitude}')
                        : Text('Konum alınmadı'),
                    ElevatedButton.icon(
                      onPressed: _konumAl,
                      icon: Icon(Icons.location_on),
                      label: Text('Konum Ekle'),
                    ),
                    SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: _veriyiGonder,
                      child: Text('Gönder'),
                    ),
                  ],
                ),
              ),
      ),
    );
  }
}
