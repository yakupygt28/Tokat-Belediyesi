import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'yonetici_kayit_sayfasi.dart';
import 'yonetici_paneli_sayfasi.dart';

class YoneticiGirisSayfasi extends StatefulWidget {
  @override
  _YoneticiGirisSayfasiState createState() => _YoneticiGirisSayfasiState();
}

class _YoneticiGirisSayfasiState extends State<YoneticiGirisSayfasi> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _sifreController = TextEditingController();

  final FirebaseAuth _auth = FirebaseAuth.instance;

  void _girisYap() async {
    try {
      UserCredential userCredential = await _auth.signInWithEmailAndPassword(
        email: _emailController.text.trim(),
        password: _sifreController.text.trim(),
      );

      // Kullanıcının e-posta doğrulama durumu
      if (userCredential.user != null && !userCredential.user!.emailVerified) {
        await _auth.signOut(); // Kullanıcıyı çıkış yap
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              "E-posta adresiniz doğrulanmamış. Lütfen e-postanızı kontrol edin ve doğrulama yapın.",
            ),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Giriş başarılı")),
      );

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => YoneticiPaneliSayfasi()),
      );
    } on FirebaseAuthException catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Giriş başarısız: ${e.message}")),
      );
    }
  }

  void _kayitSayfasinaGit() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => YoneticiKayitSayfasi()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Yönetici Giriş")),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            TextField(
              controller: _emailController,
              decoration: InputDecoration(labelText: "Email"),
              keyboardType: TextInputType.emailAddress,
            ),
            TextField(
              controller: _sifreController,
              decoration: InputDecoration(labelText: "Parola"),
              obscureText: true,
            ),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: _girisYap, child: Text("Giriş Yap")),
            TextButton(onPressed: _kayitSayfasinaGit, child: Text("Kayıt Ol")),
          ],
        ),
      ),
    );
  }
}
