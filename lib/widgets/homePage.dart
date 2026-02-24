import 'package:flutter/material.dart';

///////////////////////////////////////////////////////////////
///  PANTALLA 3  (HOME PAPELERÍA)
///////////////////////////////////////////////////////////////

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    
    final List<String> imagenes = [
      "https://raw.githubusercontent.com/Alvarado-Ingrid-0456/Imagenes-para-Flutter-6to-I-Fecha-11-Feb-2026/refs/heads/main/impresiones.png",
      "https://raw.githubusercontent.com/Alvarado-Ingrid-0456/Imagenes-para-Flutter-6to-I-Fecha-11-Feb-2026/refs/heads/main/utiles.png",
      "https://raw.githubusercontent.com/Alvarado-Ingrid-0456/Imagenes-para-Flutter-6to-I-Fecha-11-Feb-2026/refs/heads/main/libreta.png",
      "https://raw.githubusercontent.com/Alvarado-Ingrid-0456/Imagenes-para-Flutter-6to-I-Fecha-11-Feb-2026/refs/heads/main/arte.png",
      "https://raw.githubusercontent.com/Alvarado-Ingrid-0456/Imagenes-para-Flutter-6to-I-Fecha-11-Feb-2026/refs/heads/main/manualidades.png",
      "https://raw.githubusercontent.com/Alvarado-Ingrid-0456/Imagenes-para-Flutter-6to-I-Fecha-11-Feb-2026/refs/heads/main/regalos.png",
    ];

    final List<String> nombres = [
      "Impresiones",
      "Útiles",
      "Libretas",
      "Arte",
      "Manualidades",
      "Regalos",
    ];
    
    return Scaffold(

      appBar: AppBar(
        backgroundColor: Colors.blue[900],
        centerTitle: true,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.network(
              "https://raw.githubusercontent.com/Alvarado-Ingrid-0456/Imagenes-para-Flutter-6to-I-Fecha-11-Feb-2026/refs/heads/main/logo.jpg",
              height: 40,
            ),
            const SizedBox(width: 8),
            const Text(
              "Papelería Cometa Alvarado 6°I",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ],
        ),
        leading: IconButton(
          icon: const Icon(Icons.menu, color: Colors.white),
          onPressed: () {},
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.purple,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white,
        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.home), label: "Inicio"),
          BottomNavigationBarItem(
              icon: Icon(Icons.arrow_back), label: "Regresar"),
        ],
        onTap: (index) {
          if (index == 0) {
            Navigator.pushNamed(context, "/");
          } else {
            Navigator.pop(context);
          }
        },
      ),
      
      backgroundColor: Colors.purple[100],

      body: SingleChildScrollView(
        child: Column(
          children: [

            const SizedBox(height: 20),

            Center(
              child: Container(
                width: 300,
                height: 300,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: Colors.purple, // ← borde morado
                    width: 4,             // ← grosor del borde
                  ),
                ),
                child: const Center(
                  child: Text(
                    "Jueves Libretas Escribe 100 Hojas Cuadrícula Al 2x1!!!",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        color: Colors.purple,
                        fontSize: 18,
                        fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 30),

            GridView.count(
              crossAxisCount: 3,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: List.generate(imagenes.length, (index) {
                return Column(
                  children: [
                    Image.network(
                      imagenes[index], // ← ahora cada imagen es diferente
                      height: 70,
                    ),
                    const SizedBox(height: 5),
                    Text(
                      nombres[index], // ← nombre diferente
                      style: const TextStyle(color: Colors.purple),
                    )
                  ],
                );
              }),
            )
          ],
        ),
      ),
    );
  }
}