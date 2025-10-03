import 'dart:math' as Match;

import 'package:flutter/material.dart';

class AnimacionesPage extends StatelessWidget {
  const AnimacionesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: CuadradoAnimado(),
      ),
    );
  }
}

class CuadradoAnimado extends StatefulWidget {
  @override
  State<CuadradoAnimado> createState() => _CuadradoAnimadoState();
}

class _CuadradoAnimadoState extends State<CuadradoAnimado> with SingleTickerProviderStateMixin {

  AnimationController? controller;
  Animation<double>? rotacion;
  Animation<double>? opacidad;
  Animation<double>? opacidadOut;
  Animation<double>? moverDerecha;
  Animation<double>? agrandar;

  @override
  void initState() {

    controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 4000),
    );

    rotacion = Tween<double>(begin: 0, end: 2 * Match.pi ).animate(
      CurvedAnimation(parent: controller!, curve: Curves.easeOut)
    );

    opacidad = Tween<double>(begin: 0.1, end: 1.0).animate(
      CurvedAnimation(parent: controller!, curve: Interval(0, 0.25, curve: Curves.easeOut))
    );

    moverDerecha = Tween<double>(begin: 0.0, end: 200.0).animate(
      CurvedAnimation(parent: controller!, curve: Curves.easeOut)
    );

    agrandar = Tween<double>(begin: 0.0, end: 2.0).animate(
      CurvedAnimation(parent: controller!, curve: Curves.easeOut)
    );

    opacidadOut = Tween<double>(begin: 1.0, end: 0.0).animate(
      CurvedAnimation(parent: controller!, curve: Interval(0.75, 1.0, curve: Curves.easeOut))
    );

    controller?.addListener(() {
      //print('Status: ${controller?.status}');
      if ( controller?.status == AnimationStatus.completed ) {
        //controller?.repeat();
        controller?.reset();
        //controller?.reverse();
      } /* else if ( controller?.status == AnimationStatus.dismissed ) {
        controller?.forward();
      } */
    });

    super.initState();
  }

  @override
  void dispose() {
    controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    controller?.forward();

    return AnimatedBuilder(
      animation: controller!,
      child: _Rectangulo(),
      builder: (BuildContext context, Widget? child) {
        return Transform.translate(
          offset: Offset(moverDerecha!.value, 0),
          child: Transform.rotate(
            angle: rotacion!.value,
            child: Opacity(
              opacity: opacidad!.value,
              child: Transform.scale(
                scale: agrandar!.value,
                child: Opacity(
                  opacity: opacidadOut!.value,
                  child: child,
                ),
              ),
            ),
          ),
        ); 
      },
    );
  }
}

class _Rectangulo extends StatelessWidget {
  @override
  Widget build( BuildContext context ) {
    return Container(
      width: 70,
      height: 70,
      decoration: BoxDecoration(
        color: Colors.blue
      ),
    );
  }
}