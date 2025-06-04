import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SlideInfo {
  final String title;
  final String caption;
  final String imageUrl;

  SlideInfo(this.imageUrl, {required this.title, required this.caption});
}

final slides = <SlideInfo>[
  SlideInfo('assets/1.png',
      title: 'Busca la comida',
      caption: 'Enim sint ea deserunt deserunt velit.'),
  SlideInfo('assets/2.png',
      title: 'Entrega rapida',
      caption:
          'Mollit sint Lorem laborum velit reprehenderit adipisicing nulla qui.'),
  SlideInfo('assets/3.png',
      title: 'Disfruta la comida',
      caption: 'Lorem est esse reprehenderit pariatur quis.'),
];

class AppTutorialScreen extends StatefulWidget {
  static const name = 'tutorial_screen';
  const AppTutorialScreen({super.key});

  @override
  State<AppTutorialScreen> createState() => _AppTutorialScreenState();
}

class _AppTutorialScreenState extends State<AppTutorialScreen> {
  final PageController pageViewController =
      PageController(); //Si lo inicializamos al declarar la variable nos ahorramos ponerle a la variable el late
  bool endReached = false;
  @override
  void initState() {
    super.initState();

    pageViewController.addListener(
      () {
        final page = pageViewController.page ??
            0; //Controlamos el null safety asignando el valor inicial siempre en 0
        // print('page ${pageViewController.page}');
        if (!endReached && page >= (slides.length - 1.5)) {
          setState(() {
            endReached = true;
          });
        }
      },
    );
  }

  @override
  void dispose() {
    pageViewController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          PageView(
            controller: pageViewController,
            physics: const BouncingScrollPhysics(),
            children: slides
                .map((slideData) => _Slide(
                    slideData.title, slideData.caption, slideData.imageUrl))
                .toList(),
          ),
          Positioned(
              right: 20,
              top: 50,
              child: TextButton(
                child: const Text('Salir'),
                onPressed: () => context.pop(),
              )),
          endReached
              ? Positioned(
                  bottom: 40,
                  right: 30,
                  child: FadeInRight(
                    from: 15,
                    delay: const Duration(milliseconds: 500),
                    child: FilledButton(
                      onPressed: () {},
                      child: const Text('Comenzar'),
                    ),
                  ))
              : const SizedBox()
        ],
      ),
    );
  }
}

class _Slide extends StatelessWidget {
  final String title;
  final String caption;
  final String imageURL;

  const _Slide(this.title, this.caption, this.imageURL);

  @override
  Widget build(BuildContext context) {
    final titleStyle = Theme.of(context).textTheme.titleLarge;
    final captionStyle = Theme.of(context).textTheme.bodySmall;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image(image: AssetImage(imageURL)),
            const SizedBox(height: 20),
            Text(title, style: titleStyle),
            const SizedBox(height: 20),
            Text(caption, style: captionStyle)
          ],
        ),
      ),
    );
  }
}
