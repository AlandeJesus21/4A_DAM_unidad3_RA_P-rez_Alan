import 'package:flutter/material.dart';
import 'package:staygo/menu/menu.dart';
import 'package:staygo/theme/tema.dart';

class AcercaNosotrosPage extends StatelessWidget {
  const AcercaNosotrosPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MiTema.fondo,
      appBar: AppBar(
        backgroundColor: MiTema.navbar,
        elevation: 2,
        title: Row(
          children: [
            Image.asset('assets/logo.png', height: 60),
            Text(
              'STAYGO',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: MiTema.textoNavbar,
              ),
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 15),
            child: Icon(Icons.account_circle, color: MiTema.textoNavbar),
          ),
        ],
      ),
      drawer: menu(context),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
        child: Card(
          color: MiTema.tarjetaClara,
          elevation: 10,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Icon(Icons.info, color: MiTema.textoPrincipal, size: 40),
              Text(
                'Acerca de Nosotros',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: MiTema.textoPrincipal,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 15),
              Text(
                'Bienvenidos a STAYGO, la principal plataforma de rentas de bienes inmuebles',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: MiTema.textoPrincipal,
                ),
              ),
              const SizedBox(height: 20),
              _imagencircu('assets/casa.webp'),
              Text(
                'Nacimos con la convicción de que encontrar el lugar perfecto para vivir es esencial...',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 15, color: MiTema.textoPrincipal),
              ),
              const SizedBox(height: 30),
              Text(
                'Nuestra Misión',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: MiTema.textoPrincipal,
                ),
              ),
              _mision(),
              const SizedBox(height: 15),
              Text(
                'Facilitar la búsqueda de cuartos, casas, departamentos...',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 15, color: MiTema.textoPrincipal),
              ),
              const SizedBox(height: 20),
              _imagencircu('assets/manos.webp'),
              Text(
                '¿Por qué elegirnos?',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: MiTema.textoPrincipal,
                ),
              ),
              _motivos(),
              const SizedBox(height: 20),
              Text(
                'Nuestro Compromiso',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: MiTema.textoPrincipal,
                ),
              ),
              _compromiso(),
              const SizedBox(height: 20),
              _imagencircu('assets/devalopers.webp'),
              Text(
                'Tu próximo hogar te espera. Comienza a explorarlo con nosotros.',
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.w800,
                  color: MiTema.textoPrincipal,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _mision() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 15),
        Text(
          'Facilitar la búsqueda de cuartos, casas, departamentos y fraccionamientos...',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 15, color: MiTema.textoPrincipal),
        ),
      ],
    );
  }

  Widget _motivos() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 15),
        Text(
          'Variedad Centralizada: Concentramos una amplia gama de propiedades...\n\nConfianza y Seguridad: Garantizamos que todos los anuncios son verificados...',
          textAlign: TextAlign.center,
          style: TextStyle(color: MiTema.textoPrincipal),
        ),
      ],
    );
  }

  Widget _compromiso() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 15),
        Text(
          'Facilitar tu camino hacia un nuevo comienzo...',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 15, color: MiTema.textoPrincipal),
        ),
      ],
    );
  }

  Widget _imagencircu(String imagen) {
    return ClipOval(
      child: Image.asset(imagen, width: 180, height: 180, fit: BoxFit.cover),
    );
  }
}
