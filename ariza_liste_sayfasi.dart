import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:url_launcher/url_launcher.dart';

class ArizaListeSayfasi extends StatelessWidget {
  Future<void> _konumuAc(BuildContext context, double enlem, double boylam) async {
    final geoUri = Uri.parse('geo:$enlem,$boylam?q=$enlem,$boylam(Arıza Konumu)');
    final webUri = Uri.parse('https://www.google.com/maps/search/?api=1&query=$enlem,$boylam');

    if (await canLaunchUrl(geoUri)) {
      await launchUrl(geoUri);
    } else if (await canLaunchUrl(webUri)) {
      await launchUrl(webUri, mode: LaunchMode.externalApplication);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Harita açılamıyor.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Arıza Listesi")),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('arizalar')
            .orderBy('tarih', descending: true)
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(child: Text('Henüz arıza bildirimi yok.'));
          }

          final arizalar = snapshot.data!.docs;

          return ListView.builder(
            itemCount: arizalar.length,
            itemBuilder: (context, index) {
              final ariza = arizalar[index];
              final data = ariza.data() as Map<String, dynamic>;

              final konum = data['konum'];
              final double? enlem = konum != null ? konum['enlem']?.toDouble() : null;
              final double? boylam = konum != null ? konum['boylam']?.toDouble() : null;
              final bool yapildi = data['yapildi'] ?? false;

              return Card(
                margin: const EdgeInsets.all(10),
                child: ListTile(
                  title: Text(data['ad'] ?? 'Ad yok'),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(data['aciklama'] ?? ''),
                      if (enlem != null && boylam != null)
                        GestureDetector(
                          onTap: () => _konumuAc(context, enlem, boylam),
                          child: Text(
                            'Konum: $enlem, $boylam',
                            style: const TextStyle(
                              color: Colors.blue,
                              decoration: TextDecoration.underline,
                            ),
                          ),
                        ),
                      const SizedBox(height: 6),
                      Text(
                        'Durum: ${yapildi ? "Yapıldı" : "Yapılmadı"}',
                        style: TextStyle(
                          color: yapildi ? Colors.green : Colors.red,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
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
