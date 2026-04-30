import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class LoginPantalla extends StatefulWidget {
  const LoginPantalla({super.key});

  @override
  State<LoginPantalla> createState() => _LoginPantallaState();
}

class _LoginPantallaState extends State<LoginPantalla> {
  // CONTROLADORES PARA LEER EL TEXTO
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();

  Future<void> iniciarSesion() async {
    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: _emailCtrl.text.trim(),
        password: _passCtrl.text.trim(),
      );
      if (mounted) Navigator.pushNamed(context, '/lista');
    } on FirebaseAuthException catch (e) {
      String error = "Error de acceso";
      if (e.code == 'user-not-found') error = "Usuario no existe";
      if (e.code == 'wrong-password') error = "Contraseña incorrecta";
      
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(error), backgroundColor: Colors.red),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.yellow[50],
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Card(
              elevation: 10,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              color: Colors.white,
              child: Padding(
                padding: const EdgeInsets.all(30),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.network(
                      'https://raw.githubusercontent.com/OsvaldoArellano/Imagenes-para-flutter-6-J-11-febrero-2026/refs/heads/main/logo-removebg-preview.png', 
                      height: 180,
                    ),
                    const SizedBox(height: 20),
                    Text(
                      "La Casita de Papel", 
                      style: TextStyle(
                        fontSize: 30, 
                        fontWeight: FontWeight.w900, 
                        color: Colors.red[900],
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 30),
                    TextField(
                      controller: _emailCtrl, 
                      keyboardType: TextInputType.emailAddress,
                      decoration: InputDecoration(
                        labelText: "Correo electrónico",
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                        prefixIcon: Icon(Icons.email, color: Colors.red[900]),
                      ),
                    ),
                    const SizedBox(height: 15),
                    TextField(
                      controller: _passCtrl, 
                      obscureText: true, 
                      decoration: InputDecoration(
                        labelText: "Contraseña",
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                        prefixIcon: Icon(Icons.lock, color: Colors.red[900]),
                      ),
                    ),
                    const SizedBox(height: 30),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red[900], 
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        minimumSize: const Size(double.infinity, 60),
                        elevation: 5,
                      ),
                      onPressed: iniciarSesion,
                      child: const Text(
                        "GESTIONAR PRODUCTOS", 
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
