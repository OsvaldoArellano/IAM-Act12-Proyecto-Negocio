import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'registro_form.dart';
import 'lista_productos.dart';
import 'login_pantalla.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const LaCasitaApp());
}

class LaCasitaApp extends StatelessWidget {
  const LaCasitaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'La Casita de Papel',
      initialRoute: '/',
      routes: {
        '/': (context) => const LoginPantalla(),
        '/lista': (context) => const ListaProductos(),
        '/registro': (context) => const RegistroForm(),
      },
    );
  }
}