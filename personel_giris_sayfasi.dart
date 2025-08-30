import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'personel_paneli_sayfasi.dart'; // Burada import ettim

class PersonelGirisSayfasi extends StatefulWidget {
  @override
  _PersonelGirisSayfasiState createState() => _PersonelGirisSayfasiState();
}

class _PersonelGirisSayfasiState extends State<PersonelGirisSayfasi> {
  final _auth = FirebaseAuth.instance;

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool isLoading = false;
  String errorMessage = '';

  void girisYap() async {
    setState(() {
      isLoading = true;
      errorMessage = '';
    });

    try {
      UserCredential userCredential = await _auth.signInWithEmailAndPassword(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );

      User? user = userCredential.user;

      if (user != null) {
        await user.reload(); // Kullanıcı bilgisini güncelleme
        user = _auth.currentUser;

        if (user!.emailVerified) {
          // E-posta doğrulanmışsa personel paneline yönlendir
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const PersonelPaneliSayfasi()),
          );
        } else {
          // E-posta doğrulanmamışsa uyarı göster
          setState(() {
            errorMessage = "Lütfen önce e-posta adresinizi doğrulayın.";
          });
          await _auth.signOut();
        }
      }
    } on FirebaseAuthException catch (e) {
      setState(() {
        errorMessage = e.message ?? 'Bir hata oluştu';
      });
    } catch (e) {
      setState(() {
        errorMessage = 'Bir hata oluştu';
      });
    }

    setState(() {
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Belediye Personeli Girişi")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: emailController,
              decoration: InputDecoration(labelText: "E-mail"),
            ),
            TextField(
              controller: passwordController,
              obscureText: true,
              decoration: InputDecoration(labelText: "Parola"),
            ),
            const SizedBox(height: 20),
            if (errorMessage.isNotEmpty)
              Text(errorMessage, style: TextStyle(color: Colors.red)),
            ElevatedButton(
              onPressed: isLoading ? null : girisYap,
              child: isLoading
                  ? CircularProgressIndicator(color: Colors.white)
                  : Text("Giriş Yap"),
            ),
            TextButton(
              onPressed: () {
                Navigator.pushNamed(context, '/personelKayit');
              },
              child: Text("Kayıt Ol"),
            ),
          ],
        ),
      ),
    );
  }
}
