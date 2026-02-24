# myapp

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

# WEB
<img width="1226" height="744" alt="image" src="https://github.com/user-attachments/assets/d5d58583-77f4-43a8-b86a-7c72663179d7" />
<img width="1226" height="792" alt="image" src="https://github.com/user-attachments/assets/0d0d8212-2ba0-4394-8da1-50297a5c9538" />
<img width="1221" height="795" alt="image" src="https://github.com/user-attachments/assets/40124f4d-6aa3-4b55-917c-5ef7de609fd5" />

# MÓVIL
<img width="480" height="783" alt="image" src="https://github.com/user-attachments/assets/7758c9bf-94a0-4ec8-bfc7-97ef95cdff6c" />
<img width="467" height="800" alt="image" src="https://github.com/user-attachments/assets/46465e91-7b43-46bf-a7ef-d21b20943f29" />
<img width="472" height="793" alt="image" src="https://github.com/user-attachments/assets/93712cdd-9abf-4b29-b2fa-c69a2162e932" />


# Prompt



Por favor:

Lenguaje Dart Flutter, Nivel principiante. 

Ejemplo de navegación entre 3 páginas, utilizando rutas nombradas, desde main llamar a la página 1, en la página 1 mostrar el siguiente código:
import 'package:flutter/material.dart';

void main() {
  runApp(const MiCelular());
}

class MiCelular extends StatelessWidget {
  const MiCelular({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: PantallaInicio(),
    );
  }
}

class PantallaInicio extends StatelessWidget {
  const PantallaInicio({super.key});

  final String fondoUrl =
      "https://raw.githubusercontent.com/Alvarado-Ingrid-0456/Imagenes-para-Flutter-6to-I-Fecha-11-Feb-2026/refs/heads/main/fondo.jpg";

  final String logoCometaUrl =
      "https://raw.githubusercontent.com/Alvarado-Ingrid-0456/Imagenes-para-Flutter-6to-I-Fecha-11-Feb-2026/refs/heads/main/logo.jpg";

  @override
  Widget build(BuildContext context) {
    double ancho = MediaQuery.of(context).size.width;
    double tamanoIcono = ancho > 600 ? 50 : 35;

    return Scaffold(
      body: Stack(
        children: [

          /// Fondo
          Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: NetworkImage(fondoUrl),
                fit: BoxFit.cover,
              ),
            ),
          ),

          SafeArea(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [

                    /// FILA 1
                    Row(
                      children: [

                        /// Clima
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.all(15),
                            decoration: BoxDecoration(
                              color: Colors.black54,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Row(
                              children: [
                                Icon(Icons.nightlight_round,
                                    color: Colors.white,
                                    size: tamanoIcono),
                                const SizedBox(width: 10),
                                const Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "7°",
                                      style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 22),
                                    ),
                                    Text(
                                      "Nublado",
                                      style:
                                          TextStyle(color: Colors.white70),
                                    ),
                                  ],
                                )
                              ],
                            ),
                          ),
                        ),

                        const SizedBox(width: 20),

                        iconoApp(Icons.shop, "Play Store", tamanoIcono),
                      ],
                    ),

                    const SizedBox(height: 40),

                    /// FILA 2
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        iconoApp(Icons.photo, "Galería", tamanoIcono),
                        iconoApp(Icons.calendar_month, "Calendario", tamanoIcono),
                        iconoApp(Icons.settings, "Ajustes", tamanoIcono),
                      ],
                    ),

                    const SizedBox(height: 40),

                    /// FILA 3
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        iconoApp(Icons.access_time, "Reloj", tamanoIcono),
                        iconoApp(Icons.image_search, "Pinterest", tamanoIcono),
                        iconoApp(Icons.sports_esports, "Play Juegos", tamanoIcono),
                      ],
                    ),

                    const SizedBox(height: 40),

                    /// FILA 4
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [

                        iconoApp(Icons.shopping_cart, "Amazon", tamanoIcono),

                        Column(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(15),
                              child: Image.network(
                                logoCometaUrl,
                                height: tamanoIcono + 10,
                                width: tamanoIcono + 10,
                                fit: BoxFit.cover,
                              ),
                            ),
                            const SizedBox(height: 5),
                            const Text(
                              "Papelería Cometa",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget iconoApp(IconData icono, String nombre, double tamano) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.black45,
            borderRadius: BorderRadius.circular(15),
          ),
          child: Icon(
            icono,
            size: tamano,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          nombre,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 12,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
, más un botón para ir a la segunda página, que sería la aplicación ‘Papelería Cometa’, en la segunda página sería un inicio de sesión con título en grande, letras moradas, fondo morado clarito, ‘INICIA SESIÓN’, la página debe tener, o solicitar un correo electrónico y la contraseña, así mismo, tener la opción de registrarse en caso de no tener cuenta, sería un texto que diga ‘¿No tienes cuenta? Registrate’, el espacio restante debe tener un dibujo de un cometa, subido desde la red, y en la esquina inferior derecha un boton que diga ‘Iniciar Sesión como Admin’, con letras de color blanco, fondo morado oscuro, más un botón para ir a la tercera página, que sería el botón que diga ‘Iniciar Sesión’, letras de color blanco, fondo del mismo morado que el otro botón, este boton debera estar abajo de la casilla que te pide tu contraseña y arriba de la leyenda ‘¿No tienes cuenta? Registrate’, así mismo, debe tener una barra de navegación inferior, que tenga dos iconos, en el lado izquierdo sera una casita, y en el lado derecho una flecha, que nos permita regresar a la pantalla anterior, ambos iconos seran de color blanco y la barra de navegación sera del mismo color que la barra de navegación de la tercera página, en la tercera página se debera mostrar el siguiente código para la barra de navegación:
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
              "Papelería Cometa Alvarado",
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
La página es una página de inicio, en el body debe tener un container de texto, que sea un cuadrado, de un tamaño de 300 x 300, con la leyenda ‘Jueves Libretas Escribe 100 Hojas Cuadrícula Al 2x1!!!’, este container debe estar centrado y en la parte superior del body, letra de color morado oscuro con fondo blanco, también debe ser adaptable a web, debajo de este se harán dos filas con 3 columnas, cada uno deberá tener una imagen que será subida desde la web, que será como un cuadradito, así como si fuera una aplicación, tendra la imagen y un texto abajo, de texto de color morado oscuro, así mismo, debe tener una barra de navegación inferior, que tenga dos iconos, en el lado izquierdo sera una casita, y en el lado derecho una flecha, que nos permita regresar a la pantalla anterior, ambos iconos seran de color blanco y la barra de navegación sera del mismo color que la barra de navegación.
