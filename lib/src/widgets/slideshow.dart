import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Slideshow extends StatelessWidget {

  final List<Widget> slides;
  final bool puntosarriba;
  final Color colorPrimario;
  final Color colorSecundario;
  final double bulletPrimario;
  final double bulletSecundario;

  const Slideshow({
    super.key,
    required this.slides,
    this.puntosarriba = false,
    this.colorPrimario = Colors.blue,
    this.colorSecundario = Colors.grey,
    this.bulletPrimario = 12.0,
    this.bulletSecundario = 12.0,
  });

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => _SlideshowModel(),
      child: SafeArea(
        child: Center(
            child: Builder(
              builder: (BuildContext context) {
                Provider.of<_SlideshowModel>(context, listen: false).colorPrimario = colorPrimario;
                Provider.of<_SlideshowModel>(context, listen: false).colorSecundario = colorSecundario;
                Provider.of<_SlideshowModel>(context, listen: false).bulletPrimario = bulletPrimario;
                Provider.of<_SlideshowModel>(context, listen: false).bulletSecundario = bulletSecundario;
                return _CrearEstructuraSlideshow(
                  puntosarriba: puntosarriba,
                  slides: slides,
                );
              },
            )
          ),
      ), 
    );
  }

}

class _CrearEstructuraSlideshow extends StatelessWidget {
  const _CrearEstructuraSlideshow({
    super.key,
    required this.puntosarriba,
    required this.slides,
  });

  final bool puntosarriba;
  final List<Widget> slides;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        SizedBox( height: 20 ),  
        if (puntosarriba) _Dots( slides.length),
        if (puntosarriba) const SizedBox( height: 20 ),
        Expanded(child: _Slides( slides )),  
        if (!puntosarriba) const SizedBox( height: 20 ),  
        if (!puntosarriba) _Dots( slides.length ),
        SizedBox( height: 20 ),  
      ],
    );
  }
}


class _Slides extends StatefulWidget {

  final List<Widget> slides;

  const _Slides(
    this.slides
  );

  @override
  State<_Slides> createState() => _SlidesState();
}

class _SlidesState extends State<_Slides> {

  final pageViewController = PageController();

  @override
  void initState() {
    super.initState();
    pageViewController.addListener(() {
      Provider.of<_SlideshowModel>(context, listen: false).currentPage = pageViewController.page!;
    });
  }

  @override
  void dispose() {
    pageViewController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      child: PageView(
        controller: pageViewController,
        children: widget.slides.map( (slide) => _Slide( slide ) ).toList(),
      ),
    );
  }
}

class _Slide extends StatelessWidget {
  final Widget slide;

  const _Slide(this.slide);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 30),
      child: slide,
    );
  }
}

class _Dots extends StatelessWidget {
  final int totalSlides;

  const _Dots(
    this.totalSlides
  );

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 70,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(totalSlides, (index) => _Dot(index)),
      ),
    );
  }
}

class _Dot extends StatelessWidget {
  final int index;
 
  const _Dot(
    this.index,
  );

  @override
  Widget build(BuildContext context) {

    final ssModel = Provider.of<_SlideshowModel>(context);

    double size = 0;
    Color color;

    if(ssModel.currentPage >= index - 0.5 && ssModel.currentPage < index + 0.5) {
      size = ssModel.bulletPrimario;
      color = ssModel.colorPrimario;
    } else {
      size = ssModel.bulletSecundario;
      color = ssModel.colorSecundario;
    }



    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      width: size,
      height: size,
      margin: const EdgeInsets.symmetric(horizontal: 5),
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
      ),
    );
  }
}

class _SlideshowModel with ChangeNotifier {
  double _currentPage = 0;
  Color _colorPrimario = Colors.blue;
  Color _colorSecundario = Colors.grey;
  double _bulletPrimario = 12;
  double _bulletSecundario = 12;

  double get currentPage => _currentPage;

  set currentPage(double currentPage) {
    _currentPage = currentPage;
    notifyListeners();
  }

  Color get colorPrimario => _colorPrimario;

  set colorPrimario(Color color) {
    _colorPrimario = color;
  }

  Color get colorSecundario => _colorSecundario;

  set colorSecundario(Color color) {
    _colorSecundario = color;
  }

  double get bulletPrimario => _bulletPrimario;

  set bulletPrimario(double size) {
    _bulletPrimario = size;
  }

  double get bulletSecundario => _bulletSecundario;

  set bulletSecundario(double size) {
    _bulletSecundario = size;
  }

}
