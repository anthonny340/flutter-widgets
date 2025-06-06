import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:widgets_app/config/theme/app_theme.dart';

//Un simple boolean
final isDarkModeProvider = StateProvider<bool>((ref) => false);

///Es una lista inmutable y en todos los lugares donde tengamos ref podemos tener acceso
/// a dicha lista 'colorList' ///
final colorListProvider = Provider((ref) => colorList);

//Un simple int
final selectedColorProvider = StateProvider<int>((ref) => 0);