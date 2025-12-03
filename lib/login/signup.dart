import 'package:flutter/material.dart';
import 'package:staygo/menu/menu.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final _formKey = GlobalKey<FormState>();
  String? _selectedRole;

  final Color fondo = const Color.fromARGB(255, 225, 217, 201);
  final Color navbar = const Color.fromARGB(255, 125, 135, 105);
  final Color botonPrincipal = const Color.fromARGB(255, 127, 75, 48);
  final Color botonSecundario = const Color.fromARGB(255, 150, 100, 65);
  final Color tarjeta = const Color.fromARGB(255, 250, 250, 250);
  final Color texto = const Color.fromARGB(255, 0, 0, 0);
  final Color blanco = const Color.fromARGB(255, 255, 255, 255);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: fondo,
      drawer: menu(context),
      body: Builder(
        builder: (innerContext) {
          return SingleChildScrollView(
            child: Column(
              children: [
                _buildCustomAppBar(innerContext),

                const Padding(
                  padding: EdgeInsets.only(top: 20.0, bottom: 20.0),
                  child: Text(
                    'Encuentra Tu Hogar, Vive\nUn Nuevo Comienzo...',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 25.0),
                  child: Card(
                    elevation: 4,
                    color: Color.fromARGB(255, 250, 250, 250),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            const Text(
                              'Signup de Usuario',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 20),

                            _buildBorderedTextField('Nombre Completo'),
                            _buildBorderedTextField('Nombre de Usuario'),
                            _buildBorderedTextField('Ocupación'),

                            _buildDropdownField(
                              'Rol',
                              ['Propietario', 'Inquilino', 'Agente'],
                              _selectedRole,
                              (String? v) => setState(() => _selectedRole = v),
                            ),

                            _buildFilePickerField('Foto de INE'),
                            _buildFilePickerField('Foto de perfil'),

                            _buildBorderedTextField(
                              'Teléfono',
                              keyboardType: TextInputType.phone,
                            ),
                            _buildBorderedTextField(
                              'Correo Electrónico',
                              keyboardType: TextInputType.emailAddress,
                            ),
                            _buildBorderedTextField(
                              'Contraseña',
                              obscureText: true,
                            ),

                            const SizedBox(height: 30),

                            ElevatedButton(
                              onPressed: () {
                                if (_formKey.currentState!.validate()) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text('Registrando usuario...'),
                                    ),
                                  );
                                }
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: botonPrincipal,
                                foregroundColor: blanco,
                                padding: const EdgeInsets.symmetric(
                                  vertical: 12,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                              child: const Text(
                                'Registrarse',
                                style: TextStyle(fontSize: 16),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 25.0),
                  child: Row(
                    children: [
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.only(right: 8.0),
                          child: ElevatedButton(
                            onPressed: () => Navigator.of(
                              context,
                            ).pushReplacementNamed('/login'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: botonSecundario,
                              foregroundColor: blanco,
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            child: const Text(
                              'Iniciar Sesión',
                              style: TextStyle(fontSize: 16),
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.only(left: 8.0),
                          child: ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              backgroundColor: botonSecundario,
                              foregroundColor: blanco,
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            child: const Text(
                              'Invitado',
                              style: TextStyle(fontSize: 16),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 40),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildCustomAppBar(BuildContext innerContext) {
    const logoPath = 'assets/Logo.png';

    return Container(
      padding: EdgeInsets.fromLTRB(
        16,
        MediaQuery.of(innerContext).padding.top + 10,
        16,
        10,
      ),
      color: navbar,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              GestureDetector(
                onTap: () => Scaffold.of(innerContext).openDrawer(),
                child: const Icon(Icons.menu, size: 28, color: Colors.white),
              ),
              const SizedBox(width: 15),
              Image.asset(
                logoPath,
                height: 30,
                width: 30,
                errorBuilder: (c, e, s) {
                  return const Icon(
                    Icons.house_siding,
                    size: 30,
                    color: Colors.white,
                  );
                },
              ),
              const SizedBox(width: 5),
              const Text(
                'STAYGO',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ],
          ),
          Row(
            children: [
              const Text(
                'Usuario',
                style: TextStyle(fontSize: 16, color: Colors.white),
              ),
              const SizedBox(width: 8),
              Container(
                width: 35,
                height: 35,
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.person, color: Colors.black, size: 25),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBorderedTextField(
    String labelText, {
    bool obscureText = false,
    TextInputType? keyboardType,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            labelText,
            style: const TextStyle(fontSize: 14, color: Colors.black54),
          ),
          const SizedBox(height: 4),
          TextFormField(
            obscureText: obscureText,
            keyboardType: keyboardType,
            decoration: InputDecoration(
              isDense: true,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 10,
                vertical: 12,
              ),
              enabledBorder: OutlineInputBorder(
                borderSide: const BorderSide(color: Colors.black87, width: 0.8),
                borderRadius: BorderRadius.circular(4),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: botonPrincipal, width: 1.5),
                borderRadius: BorderRadius.circular(4),
              ),
              filled: true,
              fillColor: tarjeta,
            ),
            validator: (value) =>
                value == null || value.isEmpty ? 'Campo requerido' : null,
          ),
        ],
      ),
    );
  }

  Widget _buildDropdownField(
    String labelText,
    List<String> items,
    String? selectedValue,
    ValueChanged<String?> onChanged,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            labelText,
            style: const TextStyle(fontSize: 14, color: Colors.black54),
          ),
          const SizedBox(height: 4),
          DropdownButtonFormField<String>(
            isExpanded: true,
            value: selectedValue,
            hint: const Text('Selecciona una opción'),
            decoration: InputDecoration(
              isDense: true,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 10,
                vertical: 12,
              ),
              enabledBorder: OutlineInputBorder(
                borderSide: const BorderSide(color: Colors.black87, width: 0.8),
                borderRadius: BorderRadius.circular(4),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: botonPrincipal, width: 1.5),
                borderRadius: BorderRadius.circular(4),
              ),
              filled: true,
              fillColor: tarjeta,
            ),
            items: items
                .map((v) => DropdownMenuItem(value: v, child: Text(v)))
                .toList(),
            onChanged: onChanged,
            validator: (value) =>
                value == null ? 'Por favor selecciona tu $labelText' : null,
          ),
        ],
      ),
    );
  }

  Widget _buildFilePickerField(String labelText) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            labelText,
            style: const TextStyle(fontSize: 14, color: Colors.black54),
          ),
          const SizedBox(height: 4),
          TextFormField(
            readOnly: true,
            decoration: InputDecoration(
              isDense: true,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 10,
                vertical: 12,
              ),
              suffixIcon: const Icon(
                Icons.arrow_drop_down,
                color: Colors.black87,
              ),
              enabledBorder: OutlineInputBorder(
                borderSide: const BorderSide(color: Colors.black87, width: 0.8),
                borderRadius: BorderRadius.circular(4),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: botonPrincipal, width: 1.5),
                borderRadius: BorderRadius.circular(4),
              ),
              filled: true,
              fillColor: tarjeta,
            ),
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Abriendo selector de $labelText...')),
              );
            },
          ),
        ],
      ),
    );
  }
}
