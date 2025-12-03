import 'package:sqflite/sqflite.dart';
import 'package:staygo/models/bd.dart';
import 'package:staygo/models/user.dart';
import 'package:staygo/theme/tema.dart';
import 'package:flutter/material.dart';
import 'package:staygo/Menu/menu.dart';
import 'package:staygo/login/signup.dart';
import 'package:staygo/login/recuperarcon.dart';
import 'package:staygo/views/acercadenos/acerca.dart';
import 'package:staygo/views/acercadenos/contactanos.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'StayGO',
      theme: MiTema.temaApp(context),
      debugShowCheckedModeBanner: false,
      home: const Login(title: 'StayGO'),
      routes: {
        '/signup': (context) => const SignupPage(),
        '/recuperarcon': (context) => RecuperarconPage(),
        '/acerca': (context) => AcercaNosotrosPage(),
        '/contacta': (context) => VistaContactanos(title: 'Contáctanos'),
      },
    );
  }
}

class Login extends StatefulWidget {
  const Login({super.key, required this.title});
  final String title;

  @override
  State<Login> createState() => _Login();
}

class _Login extends State<Login> {
  final TextEditingController _ctrl1 = TextEditingController();
  final TextEditingController _ctrl2 = TextEditingController();
  late Database bd;

  @override
  void initState() {
    _conectaBD();
    super.initState();
  }

  void _conectaBD() async {
    bd = await Conect.conecta();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: menu(context),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 110),
        child: _columna(),
      ),
    );
  }

  Widget _columna() {
    return Card(
      color: MiTema.tarjetaClara,
      elevation: 10,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Builder(
                builder: (context) => IconButton(
                  icon: Icon(Icons.menu, color: MiTema.textoPrincipal),
                  onPressed: () => Scaffold.of(context).openDrawer(),
                ),
              ),
              Text(
                'STAYGO',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: MiTema.botonPrincipal,
                ),
              ),
              CircleAvatar(
                backgroundColor: MiTema.gris,
                child: Icon(Icons.person, color: MiTema.textoPrincipal),
              ),
            ],
          ),
          const SizedBox(height: 60),
          Text(
            'Encuentra Tu Hogar, Vive\nUn Nuevo Comienzo...',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: MiTema.botonPrincipal,
            ),
          ),
          const SizedBox(height: 40),
          Text(
            'Inicio de sesión',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w500,
              color: MiTema.botonPrincipal,
            ),
          ),
          const SizedBox(height: 20),
          _buildInputField("Correo Electrónico", _ctrl1, false),
          const SizedBox(height: 15),
          _buildInputField("Contraseña", _ctrl2, true),
          const SizedBox(height: 10),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: () => Navigator.of(context).pushNamed('/recuperarcon'),
              child: Text(
                'Si olvidaste tu contraseña',
                style: TextStyle(
                  color: MiTema.botonPrincipal,
                  decoration: TextDecoration.underline,
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),
          _botonIniciarSesion(),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _botonSecundario('Registrarse', () {
                Navigator.of(context).pushNamed('/signup');
              }),
              _botonSecundario('Invitado', () {
                Navigator.of(context).pushReplacementNamed('/inicioinqui');
              }),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildInputField(
    String label,
    TextEditingController controller,
    bool isPassword,
  ) {
    return Container(
      width: MediaQuery.of(context).size.width * 0.80,
      decoration: BoxDecoration(
        border: Border.all(color: MiTema.textoPrincipal, width: 1),
        borderRadius: BorderRadius.circular(4),
      ),
      child: TextField(
        controller: controller,
        obscureText: isPassword,
        decoration: InputDecoration(
          labelText: label,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 20,
          ),
          border: InputBorder.none,
          labelStyle: TextStyle(color: MiTema.botonPrincipal),
        ),
      ),
    );
  }

  Widget _botonIniciarSesion() {
    return SizedBox(
      width: MediaQuery.of(context).size.width * 0.85,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: MiTema.botonPrincipal,
          padding: const EdgeInsets.symmetric(vertical: 15),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
        onPressed: _ingresar,
        child: Text(
          'Iniciar Sesión',
          style: TextStyle(
            color: MiTema.blancoPuro,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget _botonSecundario(String texto, VoidCallback onPressed) {
    return SizedBox(
      width: MediaQuery.of(context).size.width * 0.4,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: MiTema.gris,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
        onPressed: onPressed,
        child: Text(
          texto,
          style: TextStyle(
            color: MiTema.textoPrincipal,
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  void _ingresar() async {
    String txt = 'Usuario y/o contraseña incorrectos';
    final user = await User.validarUsuario(_ctrl1.text, _ctrl2.text, bd);

    if (user != null) {
      txt = 'Bienvenido';
      Navigator.of(context).pushReplacementNamed('/inicioarren');
    }

    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(txt)));
  }
}
