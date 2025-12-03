import 'package:flutter/material.dart';
import 'package:staygo/theme/tema.dart';

Drawer menu(BuildContext context) {
  return Drawer(
    backgroundColor: MiTema.blancoPuro,
    child: Column(
      children: [
        _headerListIcon(),
        _opcion(Icons.info_outline, 'Acerca de nosotros', () {
          Navigator.of(context).pushNamed('/acerca');
        }),
        _opcion(Icons.language, 'Contáctanos', () {
          Navigator.of(context).pushNamed('/contacta');
        }),
        _opcion(Icons.home, 'Inicio', () {
          Navigator.of(context).pushNamed('/');
        }),
        const Spacer(),
        _opcion(Icons.exit_to_app, 'Salir', () {
          Navigator.of(context).pushNamed('/login');
        }),
      ],
    ),
  );
}

Widget _headerListIcon() {
  return SafeArea(
    child: Container(
      padding: const EdgeInsets.only(top: 24, left: 16, bottom: 24),
      child: const Row(
        children: [Icon(Icons.list, size: 30, color: Colors.black87)],
      ),
    ),
  );
}

Widget _opcion(IconData icono, String texto, Function() accion) {
  return ListTile(
    leading: Icon(icono, color: Colors.black87),
    title: Text(texto),
    onTap: accion,
  );
}
