
import 'package:flutter/material.dart';

class InformacionPerfil extends StatelessWidget {
  const InformacionPerfil({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Row(
            children: [

              Container(
                width: 85,
                height: 85,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Colors.pink,
                    width: 3,
                  ),
                ),
                child: const CircleAvatar(
                  backgroundColor: Color(0xFFE8B9F5),
                  child: Text(
                    'SF',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              const SizedBox(width: 20),

              const Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [

                    Column(
                      children: [
                        Text('123',
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 17)),
                        Text('Publicaciones'),
                      ],
                    ),

                    Column(
                      children: [
                        Text('1.907',
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 17)),
                        Text('Seguidores'),
                      ],
                    ),

                    Column(
                      children: [
                        Text('54',
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 17)),
                        Text('Siguiendo'),
                      ],
                    ),

                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 15),

          const Text(
            'Samu Flutter',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),

          const Text(
            'Java/Flutter',
            style: TextStyle(color: Colors.grey),
          ),

          const SizedBox(height: 5),

          const Text('Made in Málaga'),
          const Text('IES Picasso'),
          const Text(
            '#flutter',
            style: TextStyle(color: Colors.blue),
          ),

          const Text(
            'Programa cada día',
            style: TextStyle(fontSize: 13),
          ),

          const SizedBox(height: 5),

          const Text(
            'Followed by Francis  ',
            style: TextStyle(fontSize: 12),
          ),
        ],
      ),
    );
  }
}
