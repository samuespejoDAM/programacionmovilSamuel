
import 'package:flutter/material.dart';

class Historias extends StatelessWidget {
  const Historias({super.key});

  final List<Map<String, String>> historias = const [
    {
      'nombre': 'Maquillaje',
      'imagen': 'https://images.unsplash.com/photo-1522335789203-aabd1fc54bc9?w=200'
    },
    {
      'nombre': 'Netflix',
      'imagen': 'https://images.unsplash.com/photo-1611162617474-5b21e879e113?w=200'
    },
    {
      'nombre': 'Pinta labios',
      'imagen': 'https://images.unsplash.com/photo-1586495777744-4413f21062fa?w=200'
    },
    {
      'nombre': 'Pinceles',
      'imagen': 'https://images.unsplash.com/photo-1596462502278-27bfdc403348?w=200'
    },
    {
      'nombre': 'Foto',
      'imagen': 'https://images.unsplash.com/photo-1524250502761-1ac6f2e30d43?w=200'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 115,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: historias.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Column(
              children: [

                Container(
                  width: 65,
                  height: 65,
                  padding: const EdgeInsets.all(3),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: Colors.purple,
                      width: 2,
                    ),
                  ),
                  child: ClipOval(
                    child: Image.network(
                      historias[index]['imagen']!,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return const ColoredBox(
                          color: Color(0xFFE8B9F5),
                          child: Icon(Icons.image, color: Colors.white),
                        );
                      },
                    ),
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  historias[index]['nombre']!,
                  style: const TextStyle(fontSize: 10),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
