import 'package:flutter/material.dart';

class RecuperarconPage extends StatefulWidget {
  const RecuperarconPage({super.key});

  @override
  State<RecuperarconPage> createState() => _RecuperarconPageState();
}

class _RecuperarconPageState extends State<RecuperarconPage> {
  final TextEditingController _ctrl1 = TextEditingController();
  final TextEditingController _ctrl2 = TextEditingController();

  @override
  void dispose() {
    _ctrl1.dispose();
    _ctrl2.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Recuperar Contraseña')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 155),
        child: Card(
          elevation: 8,
          margin: const EdgeInsets.all(16),

          color: Colors.white,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Text(
                  'Encuentra Tu Hogar, Vive Un Nuevo Comienzo...',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),
                const Text(
                  'Cambiar tu contraseña',
                  style: TextStyle(fontSize: 20),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 15),
                _password(),
                const SizedBox(height: 15),
                _pass(),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    final password = _ctrl1.text.trim();
                    if (password.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Ingresa tu password')),
                      );
                      return;
                    }
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Contraseña cambiada')),
                    );
                  },
                  style: ButtonStyle( backgroundColor: WidgetStateProperty.all(Colors.blue)),
                  child: const Text(
                    'Enviar',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.black),
                  ),
                  
                ),
                  
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _password() {
    return TextField(
      controller: _ctrl1,
      obscureText: true,
      keyboardType: TextInputType.emailAddress,
      decoration: InputDecoration(
        labelText: 'contraseña',
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  Widget _pass() {
    return TextField(
      controller: _ctrl2,
      obscureText: true,
      decoration: InputDecoration(
        labelText: 'confirmar Contraseña',
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }
}
