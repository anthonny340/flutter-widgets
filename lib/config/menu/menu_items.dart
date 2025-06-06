import 'package:flutter/material.dart';

class MenuItem {
  final String title;
  final String subTitle;
  final String link;
  final IconData icon;

  const MenuItem({
    required this.title,
    required this.subTitle,
    required this.link,
    required this.icon,
  });
}

const appMenuItems = <MenuItem>[
  MenuItem(
    title: 'RiverPod Counter ',
    subTitle: 'Introduccion a RiverPod',
    icon: Icons.add,
    link: '/counter_screen',
  ),
  MenuItem(
    title: 'Botones',
    subTitle: 'Varios botones en Flutter',
    icon: Icons.smart_button_outlined,
    link: '/buttons',
  ),
  MenuItem(
    title: 'Tarjetas',
    subTitle: 'Un contenedor estilizado',
    icon: Icons.credit_card,
    link: '/cards',
  ),
  MenuItem(
    title: 'Progress Indicators',
    subTitle: 'Generales y controlados',
    icon: Icons.refresh_rounded,
    link: '/progress',
  ),
  MenuItem(
    title: 'SnackBars y dialogos',
    subTitle: 'Indicadores en pantalla',
    icon: Icons.info_outline,
    link: '/snackbars',
  ),
  MenuItem(
    title: 'Animated container',
    subTitle: 'Statefull widget animado',
    icon: Icons.check_box_outline_blank,
    link: '/animated',
  ),
  MenuItem(
    title: 'UI Controls + Tiles',
    subTitle: 'Una serie de controles de Flutter',
    icon: Icons.car_rental_rounded,
    link: '/ui-controls',
  ),
  MenuItem(
    title: 'Introduccion a la aplicacion',
    subTitle: 'Un tutorial introductorio',
    icon: Icons.account_box_sharp,
    link: '/tutorial',
  ),
  MenuItem(
    title: 'InfiniteScroll y pull',
    subTitle: 'Listas infinitas y pull to refresh',
    icon: Icons.list_alt_rounded,
    link: '/infinite',
  ),
  MenuItem(
    title: 'Theme Changer',
    subTitle: 'Cambiar el tema con RiverPod',
    icon: Icons.color_lens_rounded,
    link: '/theme-changer',
  ),
];
