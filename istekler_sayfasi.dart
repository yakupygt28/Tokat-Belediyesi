import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class IsteklerSayfasi extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("İstekler")),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance.collection('istekler').snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return Center(child: Text("Henüz bir istek bulunmuyor."));
          }

          final istekler = snapshot.data!.docs;

          return ListView.builder(
            itemCount: istekler.length,
            itemBuilder: (context, index) {
              final data = istekler[index].data() as Map<String, dynamic>;
              final isim = data['isim'] ?? '';
              final soyisim = data['soyisim'] ?? '';
              final istek = data['istek'] ?? '';

              return Card(
                margin: EdgeInsets.all(10),
                child: ListTile(
                  title: Text("$isim $soyisim"),
                  subtitle: Text(istek),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
