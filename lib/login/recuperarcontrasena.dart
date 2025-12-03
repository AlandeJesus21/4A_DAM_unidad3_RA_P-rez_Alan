import 'package:flutter/material.dart';
import 'package:staygo/Menu/menu.dart';
import 'package:staygo/theme/tema.dart';

class RecuperarContrasenaScreen extends StatelessWidget {
  const RecuperarContrasenaScreen({Key? key}) : super(key: key);

  // Colores y textos de ejemplo
  static const Color primaryColor = Color(0xFF1B5E20); 
  static const Color accentColor = Color(0xFF42A5F5); 
  static const String appName = 'STAYGO';
  static const String email = 'alex##########@gmail.com';
  static const String phone = '919#######23';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: menu(context),
      appBar: AppBar(
        automaticallyImplyLeading: false, 
        backgroundColor: Colors.white,
        elevation: 0,
        toolbarHeight: 60,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
          Builder(
            builder: (context) => IconButton(
            icon: const Icon(Icons.menu),
            onPressed: () {
              Scaffold.of(context).openDrawer();
              },
            ),
          ),
            
            
            Row(
              children: [
              Image.asset('assets/logo.png', width: 90,),
                Container(
                  width: 30, 
                  height: 30, 
                  decoration: BoxDecoration(
                    color: primaryColor.withOpacity(0.2), 
                    border: Border.all(color: primaryColor),
                    borderRadius: BorderRadius.circular(5),
                  ),
                  alignment: Alignment.center,
                  
                  
                ),
                
                const SizedBox(width: 5),
                const Text(
                  appName,
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),
              ],
            ),

            
            Row(
              children: [
                const Text(
                  'Usuario',
                  style: TextStyle(color: Colors.black, fontSize: 16),
                ),
                const SizedBox(width: 8),
                const CircleAvatar(
                  backgroundColor: Colors.black,
                  child: Icon(Icons.person, color: Colors.white),
                ),
              ],
            ),
          ],
        ),
      ),
      
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0), 
        child: Card(
          color: MiTema.blancoPuro, 
          elevation: 5, 
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15), 
          ),
          child: Padding(
            padding: const EdgeInsets.all(30.0), 
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisSize: MainAxisSize.min, 
              children: <Widget>[
                
                const Text(
                  'Encuentra Tu Hogar, Vive Un Nuevo Comienzo...',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 40),

                
                const Text(
                  'Le llegará una liga en su correo y un mensaje en su teléfono',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 30),

                
                _buildInfoRow('Correo Electronico es:', email),
                const SizedBox(height: 15),

                
                _buildInfoRow('Numero es:', phone),
                const SizedBox(height: 30),

                
                const Text(
                  'Ingrese los dígitos que le llego',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 10),

                
                const TextField(
                  keyboardType: TextInputType.number,
                  textAlign: TextAlign.center,
                  decoration: InputDecoration(
                    contentPadding: EdgeInsets.symmetric(vertical: 10),
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 40),

                
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () {
                      
                      print('Botón Confirmar presionado.'); 
                      
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: accentColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text(
                      'Confirmar',
                      style: TextStyle(fontSize: 18, color: Colors.white),
                    ),
                  ),
                ),
                const SizedBox(height: 15),

                
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context); 
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: accentColor.withOpacity(0.8),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text(
                      'Cancelar',
                      style: TextStyle(fontSize: 18, color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  
  Widget _buildInfoRow(String label, String value) {
    return Column(
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          value,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.blue,
          ),
        ),
      ],
    );
  }
}