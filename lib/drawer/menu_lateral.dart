
import 'package:flutter/material.dart';

class MenuLateral extends StatelessWidget {
  const MenuLateral({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(color: Colors.blue),
            child: Text(
              'Menú de Opciones',
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
              ),
            ),
          ),

          ListTile(
            title: const Text('1. Perfil y Repositorio'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/pantalla1');
            },
          ),

          ListTile(
            title: const Text('2. Foto y Nombre'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/pantalla2');
            },
          ),

          ListTile(
            title: const Text('3. 3 Miniaturas en Columnas'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/pantalla3');
            },
          ),

          ListTile(
            title: const Text('4. 5 Iconos en Filas'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/pantalla4');
            },
          ),

          ListTile(
            title: const Text('5. 5 Imágenes en Columnas'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/pantalla5');
            },
          ),

          ListTile(
            title: const Text('6. 3 Filas con Textos'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/pantalla6');
            },
          ),

          ListTile(
            title: const Text('7. 3 Fotos'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/pantalla7');
            },
          ),

          ListTile(
            title: const Text('8. 6 Fotos Teléfono'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/pantalla8');
            },
          ),

          ListTile(
            title: const Text('9. Reto en el proyecto 1'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/pantalla9');
            },
          ),

          ListTile(
            title: const Text('10. Contador'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/pantalla10');
            },
          ),

          ListTile(
            title: const Text('11. Instagram'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/pantalla11');
            },
          ),

          ListTile(
            title: const Text('12. Pantalla12'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/pantalla12');
            },
          ),

          ListTile(
            title: const Text('13. Pantalla13'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/pantalla13');
            },
          ),
        ],
      ),
    );
  }
}
