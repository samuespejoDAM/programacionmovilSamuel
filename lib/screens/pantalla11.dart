
import 'package:flutter/material.dart';
import 'instagram/perfil.dart';
import 'instagram/botones_perfil.dart';
import 'instagram/historias.dart';
import 'instagram/publicaciones.dart';

class Pantalla11 extends StatelessWidget {
  const Pantalla11({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: Row(
          children: const [
            Text(
              'samuflutter',
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
                fontSize: 17,
              ),
            ),
            SizedBox(width: 5),
            Icon(Icons.verified, color: Colors.blue, size: 17),
          ],
        ),
        actions: const [
          Icon(Icons.more_horiz, color: Colors.black, size: 27),
          SizedBox(width: 15),
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [

            InformacionPerfil(),

            BotonesPerfil(),

            Historias(),

            SizedBox(height: 15),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Icon(Icons.grid_on, size: 27),
                Icon(Icons.video_library_outlined, size: 27),
                Icon(Icons.person_pin_outlined, size: 27),
              ],
            ),

            Divider(),

            Publicaciones(),
          ],
        ),
      ),

      bottomNavigationBar: Container(
        height: 55,
        decoration: const BoxDecoration(
          border: Border(
            top: BorderSide(color: Colors.black12),
          ),
        ),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Icon(Icons.home_outlined, size: 27),
            Icon(Icons.search, size: 27),
            Icon(Icons.add_box_outlined, size: 27),
            Icon(Icons.video_collection_outlined, size: 27),
            Icon(Icons.person_outline, size: 27),
          ],
        ),
      ),
    );
  }
}
