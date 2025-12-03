import 'package:flutter/material.dart';
import 'package:staygo/Menu/menu.dart';
import 'package:staygo/theme/tema.dart';

class VistaContactanos extends StatelessWidget {
  const VistaContactanos({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MiTema.fondo,
      drawer: menu(context),
      appBar: AppBar(
        backgroundColor: MiTema.navbar,
        leading: Builder(
          builder: (context) => IconButton(
            icon: Icon(Icons.menu, color: MiTema.textoNavbar),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
        title: Text('StayGO', style: TextStyle(color: MiTema.textoNavbar)),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0, left: 8.0),
            child: Row(
              children: [
                Text('Usuario', style: TextStyle(color: MiTema.textoNavbar)),
                const SizedBox(width: 8),
                Icon(Icons.account_circle, color: MiTema.textoNavbar),
              ],
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Card(
          color: MiTema.tarjetaClara,
          elevation: 10,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 25),
            child: Column(
              children: [
                Text(
                  'Contáctanos',
                  textAlign: TextAlign.left,
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: MiTema.textoPrincipal,
                  ),
                ),
                const SizedBox(height: 30),
                Text(
                  'Bienvenidos a StayGO, la principal\nplataforma de rentas de bienes\ninmuebles',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: MiTema.textoPrincipal,
                  ),
                ),
                const SizedBox(height: 40),
                Text(
                  'Contáctanos',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: MiTema.textoPrincipal,
                  ),
                ),
                const SizedBox(height: 30),
                Text(
                  'En StayGo estamos dedicados a hacer\nque tu experiencia de renta sea sencilla\ny exitosa, sin importar donde te\nencuentres. Ya seas un viajero en busca\nde su lugar temporal ideal o un\npropietario que desea maximizar su\ninversión, estamos listos para ayudarte.\n',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 15, color: MiTema.textoPrincipal),
                ),
                const SizedBox(height: 20),
                Text(
                  'Escríbenos',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: MiTema.textoPrincipal,
                  ),
                ),
                const SizedBox(height: 30),
                Text(
                  'Nuestro correo electrónico es:\nhello@staygo.com\nNuestro número telefónico es:\n9192552200',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 15, color: MiTema.textoPrincipal),
                ),
                const SizedBox(height: 20),
                Text(
                  'Contáctate con nosotros',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: MiTema.textoPrincipal,
                  ),
                ),
                const SizedBox(height: 30),
                Text(
                  'Síguenos en nuestras redes sociales\npara estar al día con nuevas\npropiedades destacadas y consejos\nde vida.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 15, color: MiTema.textoPrincipal),
                ),
                const SizedBox(height: 20),
                _socialmedia(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _socialmedia() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.asset('assets/facebook.jpg', width: 50, height: 50),
        const SizedBox(width: 20),
        Image.asset('assets/tiktok.jpeg', width: 50, height: 50),
        const SizedBox(width: 20),
        Image.asset('assets/instagram.png', width: 50, height: 50),
        const SizedBox(width: 20),
        Image.asset('assets/x.jpg', width: 50, height: 50),
      ],
    );
  }
}
