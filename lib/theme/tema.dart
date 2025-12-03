import 'package:flutter/material.dart';

class MiTema {
  static Color navbar = const Color(0xFF0A2D52);
  static Color textoNavbar = Colors.white;
  static Color fondo = const Color(0xFFF2F4F7);
  static Color tarjetaClara = Colors.white;
  static Color textoPrincipal = const Color.fromARGB(255, 26, 26, 26);
  static Color blancoPuro = Colors.white;
  static Color botonPrincipal = const Color.fromARGB(255, 127, 75, 48);
  static Color negroPuro = const Color.fromARGB(0,0,0,0);
  static Color gris = const Color.fromARGB(255, 117, 117, 117);

  static ThemeData temaApp(BuildContext context) {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.light(
        primary: navbar,
        surface: tarjetaClara,
        background: fondo,
        onPrimary: textoNavbar,
        onSurface: textoPrincipal,
      ),
      drawerTheme: const DrawerThemeData(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
      ),
      listTileTheme: const ListTileThemeData(
        iconColor: Colors.black87,
        textColor: Colors.black87,
        titleTextStyle: TextStyle(
          fontSize: 18,
          color: Colors.black87,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
