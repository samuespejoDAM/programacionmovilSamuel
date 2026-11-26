import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import '../drawer/menu_lateral.dart';

class Pantalla13 extends StatefulWidget {
  const Pantalla13({super.key});

  @override
  State<Pantalla13> createState() => _Pantalla13State();
}

class _Pantalla13State extends State<Pantalla13> {
  final Random _random = Random();
  Timer? _temporizador;
  int _puntos = 0;
  int _segundos = 30;
  double _x = 0.35;
  double _y = 0.35;
  bool _fin = false;

  void _nuevaPosicion() {
    _x = _random.nextDouble() * 0.78;
    _y = _random.nextDouble() * 0.72;
  }

  void _iniciarRelojSiHaceFalta() {
    // Cada objetivo dispone de dos segundos para ser pulsado.
    _temporizador?.cancel();
    _temporizador = Timer(const Duration(seconds: 2), () {
      if (!mounted || _fin) return;
      setState(() {
        _puntos -= 2;
        _nuevaPosicion();
      });
      _iniciarRelojSiHaceFalta();
    });
  }

  void _pulsarImagen() {
    if (_fin) return;
    _temporizador?.cancel();
    setState(() {
      _puntos++;
      _nuevaPosicion();
    });
    _iniciarRelojSiHaceFalta();
  }

  void _iniciarPartida() {
    _temporizador?.cancel();
    setState(() {
      _puntos = 0;
      _segundos = 30;
      _fin = false;
      _nuevaPosicion();
    });
    _iniciarRelojSiHaceFalta();
    Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted || _fin) {
        timer.cancel();
        return;
      }
      if (_segundos <= 1) {
        timer.cancel();
        _temporizador?.cancel();
        setState(() {
          _segundos = 0;
          _fin = true;
        });
      } else {
        setState(() => _segundos--);
      }
    });
  }

  @override
  void dispose() {
    _temporizador?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const MenuLateral(),
      appBar: AppBar(title: const Text('13. Pulsa la imagen')),
      body: Column(
        children: [
          const SizedBox(height: 12),
          Text('Puntos: $_puntos', style: Theme.of(context).textTheme.titleLarge),
          Text('Tiempo: $_segundos segundos'),
          Expanded(
            child: LayoutBuilder(builder: (context, constraints) {
              return Stack(children: [
                Positioned(
                  left: _x * (constraints.maxWidth - 76),
                  top: _y * (constraints.maxHeight - 76),
                  child: GestureDetector(
                    onTap: _pulsarImagen,
                    child: Image.asset(
                      'assets/images/objetivo.png',
                      width: 76,
                      height: 76,
                      errorBuilder: (context, error, stackTrace) => const Icon(Icons.touch_app, size: 76, color: Colors.deepPurple),
                    ),
                  ),
                ),
                if (_fin)
                  Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
                    const Text('¡Fin de la partida!', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                    ElevatedButton(onPressed: _iniciarPartida, child: const Text('Volver a jugar')),
                  ])),
              ]);
            }),
          ),
          if (_segundos == 30 && _puntos == 0)
            Padding(padding: const EdgeInsets.all(12), child: ElevatedButton(onPressed: _iniciarPartida, child: const Text('Empezar'))),
        ],
      ),
    );
  }
}
