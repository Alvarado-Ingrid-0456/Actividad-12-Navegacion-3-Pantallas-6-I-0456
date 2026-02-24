import 'package:flutter/material.dart';
import 'package:myapp/widgets/homePage.dart';
import 'package:myapp/widgets/loginPage.dart';
import 'package:myapp/widgets/pantallaInicio.dart';

void main() {
  runApp(const MiCelular());
}

class MiCelular extends StatelessWidget {
  const MiCelular({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: "/",
      routes: {
        "/": (context) => const PantallaInicio(),
        "/login": (context) => const LoginPage(),
        "/home": (context) => const HomePage(),
      },
    );
  }
}