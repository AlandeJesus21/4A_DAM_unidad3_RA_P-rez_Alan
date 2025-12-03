import 'package:flutter/material.dart';
import 'package:sqflite/sqflite.dart';
import 'package:staygo/arrendador/inicio.dart';
import 'package:staygo/inquilino/inicio.dart';
import 'package:staygo/login/recuperarcon.dart';
import 'package:staygo/login/recuperarcontrasena.dart';
import 'package:staygo/login/signup.dart';
import 'package:staygo/models/bd.dart';
import 'package:staygo/theme/tema.dart';
import 'package:staygo/login/login.dart';
import 'package:staygo/menu/menu.dart';
import 'package:staygo/views/acercadenos/acerca.dart';
import 'package:staygo/views/acercadenos/contactanos.dart';

// PERMISOS
import 'package:permission_handler/permission_handler.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'StayGo App',
      home: MainContent(title: 'Login'),
      theme: MiTema.temaApp(context),
      debugShowCheckedModeBanner: false,
      routes: {
        '/inicio': (context) => const MainContent(title: 'Login'),
        '/login': (context) => const Login(title: 'Login - page'),
        '/signup': (context) => const SignupPage(),
        '/contacta': (context) => VistaContactanos(title: 'Contactanos - page'),
        '/recu': (context) => RecuperarContrasenaScreen(),
        '/acerca': (context) => AcercaNosotrosPage(),
        '/recuperar': (context) => RecuperarconPage(),
        '/inicioinqui': (context) => Inquilino(),
        '/inicioarren': (context) => Arrendador(),
      },
    );
  }
}

class MainContent extends StatefulWidget {
  const MainContent({super.key, required this.title});
  final String title;

  @override
  State<MainContent> createState() => _MainContentScreen();
}

class _MainContentScreen extends State<MainContent> {
  _MainContentScreen();
  late Database bd;

  @override
  void initState() {
    super.initState();
    _conectaBD();
    pedirPermisoUbicacion();
  }

  void pedirPermisoUbicacion() async {
    await Permission.location.request();
  }

  void _conectaBD() async {
    bd = await Conect.conecta();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: menu(context),
      backgroundColor: MiTema.fondo,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Builder(
                builder: (innerContext) => Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          GestureDetector(
                            onTap: () {
                              Scaffold.of(innerContext).openDrawer();
                            },
                            child: Icon(
                              Icons.menu,
                              size: 30,
                              color: MiTema.textoPrincipal,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Row(
                            children: [
                              Image.asset('assets/logo.png', height: 60),
                              const SizedBox(width: 8),
                              Text(
                                'STAYGO',
                                style: TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: MiTema.textoPrincipal,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Text(
                            'Usuario',
                            style: TextStyle(
                              fontSize: 16,
                              color: MiTema.textoPrincipal,
                            ),
                          ),
                          const SizedBox(width: 8),
                          CircleAvatar(
                            backgroundColor: MiTema.botonPrincipal,
                            child: Icon(Icons.person, color: MiTema.blancoPuro),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildCircularImage(
                          context,
                          'assets/casa1.webp',
                          MiTema.botonPrincipal,
                        ),
                        _buildCircularImage(
                          context,
                          'assets/casa2.webp',
                          MiTema.gris,
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildCircularImage(
                          context,
                          'assets/casa3.webp',
                          MiTema.gris,
                        ),
                        _buildCircularImage(
                          context,
                          'assets/casa4.webp',
                          MiTema.botonPrincipal,
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 40),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32.0),
                child: Column(
                  children: [
                    Text(
                      'Encuentra Tu Hogar, Vive\nUn Nuevo Comienzo...',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: MiTema.textoPrincipal,
                      ),
                    ),
                    const SizedBox(height: 30),
                  ],
                ),
              ),

              _buildChecklistItem('Publicaciones claras y completas'),
              _buildChecklistItem('Sin necesidad de intermediarios'),
              _buildChecklistItem('Herramientas para rentar propiedades'),
              _buildChecklistItem('Publica o busca de forma sencilla'),

              const SizedBox(height: 40),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32.0),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.of(context).pushNamed('/signup');
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: MiTema.botonPrincipal,
                              padding: const EdgeInsets.symmetric(vertical: 15),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              elevation: 3,
                            ),
                            child: Text(
                              'Registrarse',
                              style: TextStyle(
                                fontSize: 18,
                                color: MiTema.blancoPuro,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.of(context).pushNamed('/login');
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: MiTema.botonPrincipal,
                              padding: const EdgeInsets.symmetric(vertical: 15),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              elevation: 3,
                            ),
                            child: Text(
                              'Iniciar Sesión',
                              style: TextStyle(
                                fontSize: 18,
                                color: MiTema.blancoPuro,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: MiTema.gris,
                          padding: const EdgeInsets.symmetric(vertical: 15),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          elevation: 3,
                        ),
                        child: Text(
                          'Invitado',
                          style: TextStyle(
                            fontSize: 18,
                            color: MiTema.blancoPuro,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCircularImage(
    BuildContext context,
    String imagePath,
    Color borderColor,
  ) {
    Widget imageWidget = Image.asset(
      imagePath,
      width: 150,
      height: 150,
      fit: BoxFit.cover,
    );

    return Container(
      width: 150,
      height: 150,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: borderColor, width: 4.0),
        boxShadow: [
          BoxShadow(
            color: MiTema.gris.withOpacity(0.4),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: ClipOval(child: imageWidget),
    );
  }

  Widget _buildChecklistItem(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0, left: 32, right: 32),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.check_circle, color: MiTema.botonPrincipal, size: 20),
          const SizedBox(width: 10),
          Flexible(
            child: Text(
              text,
              style: TextStyle(fontSize: 16, color: MiTema.textoPrincipal),
            ),
          ),
        ],
      ),
    );
  }
}
