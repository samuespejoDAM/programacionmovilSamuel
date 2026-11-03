
import 'package:flutter/material.dart';

class Pantalla10 extends StatefulWidget {
  const Pantalla10({super.key});

  @override
  State<Pantalla10> createState() => _Pantalla10State();
}

class _Pantalla10State extends State<Pantalla10> {
  int contador = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ejercicio 10 - Contador'),
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Contador:',
              style: TextStyle(fontSize: 25),
            ),

            Text(
              '$contador',
              style: const TextStyle(fontSize: 50),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                setState(() {
                  contador++;
                });
              },
              child: const Text('Aumentar'),
            ),

            ElevatedButton(
              onPressed: () {
                setState(() {
                  contador--;
                });
              },
              child: const Text('Disminuir'),
            ),

            ElevatedButton(
              onPressed: () {
                setState(() {
                  contador = 0;
                });
              },
              child: const Text('Reiniciar'),
            ),
          ],
        ),
      ),
    );
  }
}
