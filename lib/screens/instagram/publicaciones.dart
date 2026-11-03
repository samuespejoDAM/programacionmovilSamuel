
import 'package:flutter/material.dart';

class Publicaciones extends StatelessWidget {
  const Publicaciones({super.key});

  final List<String> imagenes = const [
    'https://images.unsplash.com/photo-1522335789203-aabd1fc54bc9?w=400',
    'https://images.unsplash.com/photo-1524250502761-1ac6f2e30d43?w=400',
    'https://images.unsplash.com/photo-1596462502278-27bfdc403348?w=400',
    'https://images.unsplash.com/photo-1586495777744-4413f21062fa?w=400',
    'https://images.unsplash.com/photo-1512496015851-a90fb38ba796?w=400',
    'https://images.unsplash.com/photo-1601049541289-9b1b7bbbfe19?w=400',
    'https://images.unsplash.com/photo-1529139574466-a303027c1d8b?w=400',
    'https://images.unsplash.com/photo-1611930022073-b7a4ba5fcccd?w=400',
    'https://images.unsplash.com/photo-1596704017254-9b121068ec31?w=400',
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: imagenes.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 2,
        mainAxisSpacing: 2,
        childAspectRatio: 0.85,
      ),
      itemBuilder: (context, index) {
        return Image.network(
          imagenes[index],
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return Container(
              color: Colors.purple[100],
              child: const Icon(Icons.image, size: 35),
            );
          },
        );
      },
    );
  }
}
