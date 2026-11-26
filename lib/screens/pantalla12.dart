import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import '../drawer/menu_lateral.dart';

class Pantalla12 extends StatefulWidget {
  const Pantalla12({super.key});

  @override
  State<Pantalla12> createState() => _Pantalla12State();
}

class _Pantalla12State extends State<Pantalla12> {
  final Random _random = Random();
  final List<String> _nombres = ['azul', 'verde', 'naranja'];
  final List<Color> _colores = [Colors.blue, Colors.green, Colors.orange];
  int _indiceColor = 0;
  int _indiceNombre = 0;
  int _puntos = 0;
  int _segundos = 30;
  Timer? _temporizador;
  Timer? _temporizadorCambio;

  @override
  void initState() {
    super.initState();
    _iniciarTemporizadores();
  }

  void _iniciarTemporizadores() {
    _temporizador?.cancel();
    _temporizadorCambio?.cancel();

    _nuevoTurno();

    _temporizador = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_segundos <= 1) {
        timer.cancel();
        _temporizadorCambio?.cancel();
        setState(() => _segundos = 0);
      } else {
        setState(() => _segundos--);
      }
    });

    _temporizadorCambio = Timer.periodic(
      const Duration(milliseconds: 1200),
      (timer) {
        if (_segundos <= 0) {
          timer.cancel();
          return;
        }
        setState(() {
          _nuevoTurno();
        });
      },
    );
  }

  void _nuevoTurno() {
    _indiceColor = _random.nextInt(_colores.length);
    _indiceNombre = _random.nextInt(_nombres.length);
  }

  void _comprobar() {
    if (_segundos == 0) return;
    setState(() {
      if (_indiceColor == _indiceNombre) {
        _puntos++;
      } else {
        _puntos--;
      }
      _nuevoTurno();
    });
  }

  void _reiniciar() {
    setState(() {
      _puntos = 0;
      _segundos = 30;
    });
    _iniciarTemporizadores();
  }

  @override
  void dispose() {
    _temporizador?.cancel();
    _temporizadorCambio?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const MenuLateral(),
      appBar: AppBar(title: const Text('12. Colores aleatorios')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Puntos: $_puntos', style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 8),
              Text('Tiempo: $_segundos segundos'),
              const SizedBox(height: 30),
              GestureDetector(
                onTap: _comprobar,
                child: Container(
                  width: 230,
                  height: 160,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: _colores[_indiceColor],
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Text(
                    _nombres[_indiceNombre],
                    style: const TextStyle(color: Colors.white, fontSize: 30, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              const SizedBox(height: 18),
              const Text('Pulsa cuando el nombre coincida con el color.'),
              if (_segundos == 0) ...[
                const SizedBox(height: 20),
                const Text('¡Se acabó el tiempo!', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                ElevatedButton(onPressed: _reiniciar, child: const Text('Volver a jugar')),
              ],
            ],
          ),
        ),
      ),
    );
  }
}