import 'package:flutter/material.dart';
import 'package:transparent_image/transparent_image.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    const String title = 'Fade in Images';

    return MaterialApp(
      title: title,
      home: Scaffold(
        appBar: AppBar(
          title: const Text(title),
        ),
        body: Center(
          // FadeInImage usa una imagen de placeholder mientras carga la imagen de la red.
          child: FadeInImage.memoryNetwork(
            // kTransparentImage es una constante del paquete que nos da una imagen
            // transparente de 1x1 pixel.
            placeholder: kTransparentImage,

            // Esta es la URL de la imagen que queremos mostrar.
            image: 'https://picsum.photos/250?image=9',

            // Opcional: puedes definir el alto y ancho para evitar saltos de diseño.
            height: 250,
            width: 250,
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }
}
