import 'package:flutter/material.dart';

ThemeData themeData = ThemeData(
  drawerTheme: DrawerThemeData(backgroundColor: Colors.white),
  popupMenuTheme: PopupMenuThemeData(color: Colors.white),
  bottomAppBarTheme: BottomAppBarTheme(color: Colors.white),
  dialogTheme: DialogTheme(backgroundColor: Colors.white),
  dropdownMenuTheme: DropdownMenuThemeData(
    menuStyle: MenuStyle(
      backgroundColor: WidgetStatePropertyAll<Color>(Colors.white),
    ),
  ),
  bottomSheetTheme: BottomSheetThemeData(backgroundColor: Colors.white),
  scaffoldBackgroundColor: Colors.white,
  appBarTheme: AppBarTheme(
    backgroundColor: Colors.white,
    surfaceTintColor: Colors.white,
  ),
  cardTheme: CardTheme(color: Colors.white, elevation: 10),
);
