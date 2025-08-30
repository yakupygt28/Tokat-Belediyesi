import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class YoneticiKayitSayfasi extends StatefulWidget {
  const YoneticiKayitSayfasi({super.key});

  @override
  State<YoneticiKayitSayfasi> createState() => _YoneticiKayitSayfasiState();
}

class _YoneticiKayitSayfasiState extends State<YoneticiKayitSayfasi> {
  final _formKey = GlobalKey<FormState>();
  final _tcController = TextEditingController();
  final _adController = TextEditingController();
  final _soyadController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  Future<bool> _tcVarmi(String tc) async {
    final query = await FirebaseFirestore.instance
        .collection('yoneticiler')
        .where('tc', isEqualTo: tc)
        .get();

    return query.docs.isNotEmpty; // TC varsa true döner
  }

  Future<void> _kayitOl() async {
    if (_formKey.currentState!.validate()) {
      final tc = _tcController.text.trim();

      bool tcVar = await _tcVarmi(tc);
      if (tcVar) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Bu TC Kimlik Numarası zaten kayıtlı!")),
        );
        return;
      }

      try {
        final UserCredential userCredential = await FirebaseAuth.instance
            .createUserWithEmailAndPassword(
          email: _emailController.text.trim(),
          password: _passwordController.text.trim(),
        );

        await FirebaseFirestore.instance
            .collection('yoneticiler')
            .doc(userCredential.user!.uid)
            .set({
          'tc': tc,
          'ad': _adController.text.trim(),
          'soyad': _soyadController.text.trim(),
          'email': _emailController.text.trim(),
          'uid': userCredential.user!.uid,
          'kayitTarihi': FieldValue.serverTimestamp(),
        });

        if (!userCredential.user!.emailVerified) {
          await userCredential.user!.sendEmailVerification();
        }

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
              content: Text(
                  "Kayıt başarılı! Lütfen e-posta adresinizi doğrulayın.")),
        );

        Navigator.pop(context);

      } on FirebaseAuthException catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Hata: ${e.message}")),
        );
      }
    }
  }

  @override
  void dispose() {
    _tcController.dispose();
    _adController.dispose();
    _soyadController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Yönetici Kayıt")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _tcController,
                decoration: const InputDecoration(labelText: "TC Kimlik No"),
                keyboardType: TextInputType.number,
                maxLength: 11,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "TC Kimlik No giriniz";
                  } else if (value.length != 11 ||
                      !RegExp(r'^[0-9]+$').hasMatch(value)) {
                    return "TC Kimlik No 11 haneli rakam olmalı";
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: _adController,
                decoration: const InputDecoration(labelText: "Ad"),
                validator: (value) => value!.isEmpty ? "Ad giriniz" : null,
              ),
              TextFormField(
                controller: _soyadController,
                decoration: const InputDecoration(labelText: "Soyad"),
                validator: (value) => value!.isEmpty ? "Soyad giriniz" : null,
              ),
              TextFormField(
                controller: _emailController,
                decoration: const InputDecoration(labelText: "E-posta"),
                validator: (value) =>
                    value!.isEmpty ? "E-posta giriniz" : null,
              ),
              TextFormField(
                controller: _passwordController,
                decoration: const InputDecoration(labelText: "Parola"),
                obscureText: true,
                validator: (value) =>
                    value!.length < 6 ? "En az 6 karakter" : null,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _kayitOl,
                child: const Text("Kayıt Ol"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
