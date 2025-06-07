import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:widgets_app/presentation/providers/theme_provider.dart';

class ThemeChangerScreen extends ConsumerWidget {
  const ThemeChangerScreen({super.key});

  static const String name = 'theme-changer';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDarkMode = ref.watch(themeNotifierProvider).isDarkMode;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Theme changer'),
        actions: [
          IconButton(
            onPressed: () {
              // ref.read(isDarkModeProvider.notifier).update((state) => !state);
              ref.read(themeNotifierProvider.notifier).toggleDarkMode();
            },
            icon: isDarkMode
                ? const Icon(Icons.dark_mode_outlined)
                : const Icon(Icons.light_mode_outlined),
          )
        ],
      ),
      body: const _ThemeChangerView(),
    );
  }
}

class _ThemeChangerView extends ConsumerWidget {
  const _ThemeChangerView();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final List<Color> colorsList = ref.watch(colorListProvider);


    final int selectedColor = ref.watch(themeNotifierProvider).selectedColor;
    return ListView.builder(
      itemCount: colorsList.length,
      itemBuilder: (context, index) {
        final Color color = colorsList[index];
        return RadioListTile(
            value: index,
            title: Text('Este color', style: TextStyle(color: color)),
            activeColor: color,
            subtitle: Text('#${color.value}'),
            groupValue: selectedColor,
            onChanged: (value) {
              // ref.read(selectedColorProvider.notifier).update((state) => index); //Op2
              ref.read(themeNotifierProvider.notifier).changeColorIndex(index); //Op1
            });
      },
    );
  }
}
