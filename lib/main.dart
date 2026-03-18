import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.grey[200], // Fondo ligero para que resalten las tarjetas
        appBar: AppBar(title: const Text('STUDIO MOCHI 22PX')),
        body: const Padding(
          padding: EdgeInsets.all(12.0),
          child: ListadoTarjetas(),
        ),
      ),
    );
  }
}

class ListadoTarjetas extends StatelessWidget {
  const ListadoTarjetas({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Aquí llamamos a nuestra función personalizada 5 veces
        tarjetaEstudio('Ana Mochi', 'STUDIO MOCHI 22PX', 'https://raw.githubusercontent.com/valeria4c/imagenes/refs/heads/main/6d68af227fb0593af272060494a0bf16.jpg'),
        tarjetaEstudio('Servicios de Retrato', 'Familia y Niños', 'https://raw.githubusercontent.com/valeria4c/imagenes/refs/heads/main/7580f0b909a9a75bf1e2a57e686f147b.jpg'),
        tarjetaEstudio('Fotografía de Producto', 'E-commerce', 'https://raw.githubusercontent.com/valeria4c/imagenes/refs/heads/main/FOTO1.jpg'),
        tarjetaEstudio('Cobertura de Eventos', 'Bodas y XV Años', 'https://raw.githubusercontent.com/valeria4c/imagenes/refs/heads/main/BODA1.jpg'),
        tarjetaEstudio('Soluciones Digitales', 'Impresión y Soporte', 'https://raw.githubusercontent.com/valeria4c/imagenes/refs/heads/main/CUMPLEA%C3%91OS.jpg'),
      ],
    );
  }

  // Widget personalizado para las tarjetas
  Widget tarjetaEstudio(String titulo, String subtitulo, String imageUrl) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12), // Espacio entre tarjetas
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // Espacio para la imagen o icono (Simulando el cuadro de la izquierda)
          Container(
            width: 100,
            height: 80,
            child: ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(8),
                bottomLeft: Radius.circular(8),
              ),
              child: Image.network(
                imageUrl,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return const Icon(Icons.error);
                },
              ),
            ),
          ),
          const SizedBox(width: 16),
          // Textos
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                titulo,
                style: const TextStyle(fontSize: 18, color: Colors.black54),
              ),
              Text(
                subtitulo,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
