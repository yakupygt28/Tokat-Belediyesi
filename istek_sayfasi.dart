import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';  // Firestore paketini ekledik

class IstekSayfasi extends StatefulWidget {
  @override
  _IstekSayfasiState createState() => _IstekSayfasiState();
}

class _IstekSayfasiState extends State<IstekSayfasi> {
  final _formKey = GlobalKey<FormState>();

  String isim = '';
  String soyisim = '';
  String istek = '';

  Future<void> _gonder() async {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();

      try {
        // Firestore 'istekler' koleksiyonuna kayıt ekle
        await FirebaseFirestore.instance.collection('istekler').add({
          'isim': isim,
          'soyisim': soyisim,
          'istek': istek,
          'tarih': FieldValue.serverTimestamp(),
        });

        // Başarılı mesajı göster
        showDialog(
          context: context,
          builder: (_) => AlertDialog(
            title: Text("İstek Gönderildi"),
            content: Text("Teşekkür ederiz, isteğiniz alınmıştır."),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                  _formKey.currentState!.reset(); // Formu sıfırla
                },
                child: Text("Tamam"),
              ),
            ],
          ),
        );
      } catch (e) {
        // Hata durumunda kullanıcıya mesaj göster
        showDialog(
          context: context,
          builder: (_) => AlertDialog(
            title: Text("Hata"),
            content: Text("İstek gönderilirken hata oluştu: $e"),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text("Tamam"),
              ),
            ],
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("İstek Bildir")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                decoration: InputDecoration(labelText: "İsim"),
                validator: (value) => value!.isEmpty ? "İsim giriniz" : null,
                onSaved: (value) => isim = value!,
              ),
              TextFormField(
                decoration: InputDecoration(labelText: "Soyisim"),
                validator: (value) => value!.isEmpty ? "Soyisim giriniz" : null,
                onSaved: (value) => soyisim = value!,
              ),
              TextFormField(
                decoration: InputDecoration(labelText: "İstek"),
                maxLines: 3,
                validator: (value) => value!.isEmpty ? "İstek giriniz" : null,
                onSaved: (value) => istek = value!,
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: _gonder,
                child: Text("Gönder"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
