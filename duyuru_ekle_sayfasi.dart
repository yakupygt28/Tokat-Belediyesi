import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class DuyuruEkleSayfasi extends StatefulWidget {
  @override
  _DuyuruEkleSayfasiState createState() => _DuyuruEkleSayfasiState();
}

class _DuyuruEkleSayfasiState extends State<DuyuruEkleSayfasi> {
  final _formKey = GlobalKey<FormState>();
  String _baslik = '';
  String _icerik = '';
  DateTime _tarih = DateTime.now();

  Future<void> _duyuruEkle() async {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();

      await FirebaseFirestore.instance.collection('duyurular').add({
        'baslik': _baslik,
        'icerik': _icerik,
        'tarih': Timestamp.fromDate(_tarih),
      });

      _formKey.currentState!.reset();

      setState(() {
        _tarih = DateTime.now();
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Duyuru başarıyla eklendi.")),
      );
    }
  }

  Future<void> _tarihSec(BuildContext context) async {
    final secilen = await showDatePicker(
      context: context,
      initialDate: _tarih,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );
    if (secilen != null) {
      setState(() {
        _tarih = secilen;
      });
    }
  }

  Future<void> _duyuruSil(String docId) async {
    await FirebaseFirestore.instance.collection('duyurular').doc(docId).delete();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Duyuru silindi.")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Duyuru Ekle / Sil")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Form(
              key: _formKey,
              child: Column(
                children: [
                  TextFormField(
                    decoration: InputDecoration(labelText: "Başlık"),
                    validator: (value) =>
                        value!.isEmpty ? "Başlık giriniz" : null,
                    onSaved: (value) => _baslik = value!,
                  ),
                  TextFormField(
                    decoration: InputDecoration(labelText: "İçerik"),
                    maxLines: 3,
                    validator: (value) =>
                        value!.isEmpty ? "İçerik giriniz" : null,
                    onSaved: (value) => _icerik = value!,
                  ),
                  SizedBox(height: 20),
                  Row(
                    children: [
                      Text("Tarih: ${_tarih.toLocal().toString().split(' ')[0]}"),
                      Spacer(),
                      TextButton(
                        onPressed: () => _tarihSec(context),
                        child: Text("Tarih Seç"),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: _duyuruEkle,
                    child: Text("Duyuruyu Kaydet"),
                  ),
                  Divider(height: 40),
                ],
              ),
            ),
            Text("Mevcut Duyurular", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 10),
            StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance
                  .collection('duyurular')
                  .orderBy('tarih', descending: true)
                  .snapshots(),
              builder: (context, snapshot) {
                if (snapshot.hasError) return Text("Hata oluştu.");
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return CircularProgressIndicator();
                }

                final duyurular = snapshot.data!.docs;

                if (duyurular.isEmpty) {
                  return Text("Henüz duyuru yok.");
                }

                return ListView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: duyurular.length,
                  itemBuilder: (context, index) {
                    final duyuru = duyurular[index];
                    final data = duyuru.data() as Map<String, dynamic>;
                    final baslik = data['baslik'] ?? '';
                    final icerik = data['icerik'] ?? '';
                    final tarih = (data['tarih'] as Timestamp).toDate();

                    return Card(
                      margin: EdgeInsets.symmetric(vertical: 8),
                      child: ListTile(
                        title: Text(baslik),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(icerik),
                            Text("Tarih: ${tarih.toLocal().toString().split(' ')[0]}",
                                style: TextStyle(fontSize: 12, color: Colors.grey)),
                          ],
                        ),
                        trailing: IconButton(
                          icon: Icon(Icons.delete, color: Colors.red),
                          onPressed: () => _duyuruSil(duyuru.id),
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
