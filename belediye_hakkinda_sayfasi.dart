import 'package:flutter/material.dart';

class BelediyeHakkindaSayfasi extends StatelessWidget {
  final String bilgiMetni = '''
Tokat Belediyesi, 1870 yılında Osmanlı döneminde kurulan belediye teşkilatlarından biridir. O dönemde belediye meclisi; bir başkan, beş mümeyyiz ve bir kâtipten oluşuyordu. Belediye başkanı ise mutasarrıf tarafından hükümet memurları arasından fahri olarak atanıyordu.

Günümüzde Tokat Belediye Başkanı, 31 Mart 2024 yerel seçimlerinde Milliyetçi Hareket Partisi'nden (MHP) seçilen Mehmet Kemal Yazıcıoğlu'dur. Kendisi, halk arasında "Süper Vali" olarak tanınan merhum Recep Yazıcıoğlu'nun oğludur. 1982 yılında Çorum'un Alaca ilçesinde doğan Yazıcıoğlu, Bilkent Üniversitesi ve Anadolu Üniversitesi'nde eğitim almıştır. Siyasete atılmadan önce iş dünyasında faaliyet göstermiştir.

Başkan Yazıcıoğlu, göreve geldiği günden itibaren Tokat'ta çeşitli projeleri hayata geçirmiştir. Bunlar arasında TOKBÜS seferlerinin başlatılması, çocuk parklarının açılması, altyapı ve trafik düzenlemeleri gibi çalışmalar bulunmaktadır.
''';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Belediye Hakkında")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Text(
            bilgiMetni,
            style: TextStyle(fontSize: 16),
            textAlign: TextAlign.justify,
          ),
        ),
      ),
    );
  }
}
