import 'package:flutter/material.dart';

const colorList = <Color>[
  Colors.blue,
  Colors.orange,
  Colors.teal,
  Colors.red,
  Colors.amber,
  Colors.purple,
  Colors.pink
];

class AppTheme {
  final int selectedColor;
  final bool isDarkMode;

  AppTheme({this.isDarkMode = false, this.selectedColor = 0})
      : assert(selectedColor >= 0, "Selected color must be grater than 0"),
        assert(selectedColor < colorList.length,
            "Selected color must be equal o less than ${colorList.length - 1}");
  ThemeData getTheme() => ThemeData(
      useMaterial3: true,
      brightness: isDarkMode ? Brightness.dark : Brightness.light,
      colorSchemeSeed: colorList[selectedColor],
      appBarTheme: const AppBarTheme(
        centerTitle: true,
      ));

//Creamos un metodo llamado copyWith que regresa una nueva instancia del AppTheme()
  AppTheme copyWith({
    int? selectedColor,
    bool? isDarkMode}
  ) => AppTheme(
    selectedColor: selectedColor ?? this.selectedColor,
    isDarkMode: isDarkMode ?? this.isDarkMode
  );
}
