import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ButtonsScreen extends StatelessWidget {
  static const String name = 'buttons_screen';
  const ButtonsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Buttons Screen"),
      ),
      body: const _ButtonsView(),
      floatingActionButton: FloatingActionButton(
          child: const Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: () {
            context.pop();
          }),
    );
  }
}

class _ButtonsView extends StatelessWidget {
  const _ButtonsView();

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return SizedBox(
      // padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
      width: double.infinity,
      child: Wrap(
        spacing: 10,
        alignment: WrapAlignment.center,
        children: [
          ElevatedButton(onPressed: () {}, child: const Text('ElevatedButton')),
          const ElevatedButton(
              onPressed: null, child: Text('ElevatedB. Disabled')),
          ElevatedButton.icon(
              label: const Text('ElevatedButton.icon'),
              icon: const Icon(Icons.alarm_rounded),
              onPressed: () {}),
          FilledButton(onPressed: () {}, child: const Text('Filled')),
          FilledButton.icon(
            onPressed: () {},
            label: const Text('Filled.icon'),
            icon: const Icon(Icons.account_box_rounded),
          ),
          OutlinedButton(onPressed: () {}, child: const Text('Outline')),
          OutlinedButton.icon(
            onPressed: () {},
            label: const Text('Outline.icon'),
            icon: const Icon(Icons.account_balance_rounded),
          ),
          TextButton(onPressed: () {}, child: const Text('TextButton')),
          TextButton.icon(
            onPressed: () {},
            label: const Text('TextButton'),
            icon: const Icon(Icons.abc_outlined),
          ),
          IconButton(
              onPressed: () {}, icon: const Icon(Icons.roller_skating_sharp)),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.roller_skating_sharp),
            style: ButtonStyle(
                backgroundColor: WidgetStatePropertyAll(colors.primary),
                iconColor: const WidgetStatePropertyAll(Colors.white)),
          ),
          const CustomButton(),
        ],
      ),
    );
  }
}

class CustomButton extends StatelessWidget {
  const CustomButton({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: Material(
        color: colors.primary,
        child: InkWell(
          onTap: () {},
          child: const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Text(
                'Hola Mundo',
                style: TextStyle(color: Colors.white),
              )),
        ),
      ),
    );
  }
}
