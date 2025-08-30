import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
//import 'package:firebase_auth/firebase_auth.dart';
import 'main.dart'; // AnaEkran sınıfı buradaysa bunu import et

class PersonelPaneliSayfasi extends StatefulWidget {
  const PersonelPaneliSayfasi({Key? key}) : super(key: key);

  @override
  _PersonelPaneliSayfasiState createState() => _PersonelPaneliSayfasiState();
}

class _PersonelPaneliSayfasiState extends State<PersonelPaneliSayfasi> {
  Future<void> _arizaYapildiOlarakIsaretle(String docId, bool yapildiMi) async {
    await FirebaseFirestore.instance
        .collection('arizalar')
        .doc(docId)
        .update({'yapildi': yapildiMi});
  }

  Future<bool> _onWillPop() async {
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
      return false; // bu sayfada kalmasın diye false döndür
    }

    return false;
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: _onWillPop,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Personel Paneli'),
        ),
        body: StreamBuilder<QuerySnapshot>(
          stream: FirebaseFirestore.instance.collection('arizalar').snapshots(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }

            if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
              return const Center(child: Text('Hiç arıza bulunamadı.'));
            }

            final arizalar = snapshot.data!.docs;

            return ListView.builder(
              itemCount: arizalar.length,
              itemBuilder: (context, index) {
                final data = arizalar[index].data() as Map<String, dynamic>;
                final yapildi = data['yapildi'] ?? false;

                return Card(
                  margin: const EdgeInsets.all(8),
                  child: ListTile(
                    title: Text(data['aciklama'] ?? 'Açıklama yok'),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('İsim: ${data['isim'] ?? ''}'),
                        Text('Soyisim: ${data['soyisim'] ?? ''}'),
                        Row(
                          children: [
                            const Text('Yapıldı mı?'),
                            Checkbox(
                              value: yapildi,
                              onChanged: (value) {
                                if (value != null) {
                                  _arizaYapildiOlarakIsaretle(arizalar[index].id, value);
                                }
                              },
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
