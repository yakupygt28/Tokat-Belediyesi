import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';

class DuyurularSayfasi extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Duyurular')),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('duyurular')
            .orderBy('tarih', descending: true)
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }

          final duyurular = snapshot.data?.docs ?? [];

          if (duyurular.isEmpty) {
            return Center(child: Text("Henüz duyuru bulunmamaktadır."));
          }

          return ListView.builder(
            itemCount: duyurular.length,
            itemBuilder: (context, index) {
              final duyuru = duyurular[index];
              final baslik = duyuru['baslik'] ?? '';
              final icerik = duyuru['icerik'] ?? '';
              final tarih = (duyuru['tarih'] as Timestamp).toDate();
              final formattedDate = DateFormat('dd.MM.yyyy').format(tarih);

              return Card(
                margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                elevation: 4,
                child: ListTile(
                  title: Text(baslik, style: TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 4),
                      Text(icerik),
                      SizedBox(height: 8),
                      Text('Tarih: $formattedDate', style: TextStyle(color: Colors.grey)),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
