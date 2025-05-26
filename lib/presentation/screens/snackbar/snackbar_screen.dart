import 'package:flutter/material.dart';

///No olvidar de importar este paquete siempre que se quiera navegar por las pantallas
///y se use el widget go_router ///
import 'package:go_router/go_router.dart';

class SnackbarScreen extends StatelessWidget {
  static const name = 'snackbar_screen';
  const SnackbarScreen({super.key});

  void showCustomSnackbar(BuildContext context) {
    /// Esto sirve para cerrar una nueva peticion del snackbar cada que se toque el boton///
    ScaffoldMessenger.of(context).clearSnackBars();

    final snackBar = SnackBar(
      content: const Text('Hola Mundo'),
      action: SnackBarAction(
        label: 'OK',
        onPressed: () {},
      ),
      duration: const Duration(seconds: 2),
    );
    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }

  void openDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Text('Estas seguro?'),
        content: const Text(
            'Officia dolore exercitation eiusmod fugiat ad velit. Dolore officia cupidatat laborum esse occaecat occaecat. Cupidatat in proident occaecat id anim ea aliquip amet eiusmod adipisicing irure proident. Dolore nisi tempor excepteur sunt. Qui pariatur enim ipsum minim laboris ex. Ut esse sunt ullamco sint. Magna irure cupidatat excepteur cillum.'),
        actions: [
          TextButton(
              onPressed: () => context.pop(), child: const Text('Cancelar')),
          FilledButton(
              onPressed: () => context.pop(), child: const Text('Aceptar')),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SnacksBars y Dialogos'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FilledButton.tonal(
                onPressed: () {
                  showAboutDialog(context: context, children: [
                    const Text(
                        'Eiusmod sit eu consequat laboris fugiat ea esse ipsum laboris sunt cillum. Enim quis tempor irure duis dolor in magna sint Lorem deserunt veniam magna cillum dolore. Amet et ullamco eu sint tempor voluptate. Enim eiusmod minim enim non exercitation irure elit minim exercitation.')
                  ]);
                },
                child: const Text('Licencias usadas')),
            const SizedBox(
              height: 20,
            ),
            FilledButton.tonal(
                onPressed: () => openDialog(context),
                child: const Text('Mostrar dialogo de pantalla'))
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        label: const Text('Mostrar SnackBar'),
        icon: const Icon(Icons.remove_red_eye_outlined),
        onPressed: () => showCustomSnackbar(context),
      ),
    );
  }
}
