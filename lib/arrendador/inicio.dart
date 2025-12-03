import 'package:flutter/material.dart';
import 'package:staygo/menu/menu.dart';
import 'package:staygo/models/bd.dart';
import 'package:staygo/theme/tema.dart';

import '/forms/propiedadform.dart';
import '/forms/propiedadedit.dart';

import 'package:staygo/models/propiedad.dart';

class Arrendador extends StatefulWidget {
  const Arrendador({super.key});

  @override
  State<Arrendador> createState() => _ArrendadorState();
}

class _ArrendadorState extends State<Arrendador> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  int _selectedIndex = 0;

  Map<String, dynamic>? _propiedadAEditar;

  List<Propiedad> propiedadesDB = [];
  bool cargando = true;

  // --------- CARGAR PROPIEDADES ---------
  Future<void> cargarPropiedades() async {
    final db = await Conect.conecta();
    final lista = await Conect.obtenerPropiedades(db);

    setState(() {
      propiedadesDB = lista;
      cargando = false;
    });
  }

  @override
  void initState() {
    super.initState();
    cargarPropiedades();
  }

  // --------- CAMBIO EN NAVBAR ---------
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
      if (index != 1) _propiedadAEditar = null;
    });
  }

  // --------- INICIAR EDICIÓN ---------
  void _startEditing(Propiedad propiedad) {
    setState(() {
      _propiedadAEditar = propiedad.toMap();
      _selectedIndex = 1;
    });
  }

  // --------- BOTÓN DE ESTADO ---------
  Widget _buildStateButton({
    required String label,
    required Color color,
    required bool isSelected,
    required VoidCallback onPressed,
  }) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: isSelected ? color : Colors.grey[300],
        foregroundColor: isSelected ? Colors.white : Colors.black,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
        minimumSize: Size.zero,
        elevation: 0,
      ),
      child: Text(label, style: const TextStyle(fontSize: 12)),
    );
  }

  // --------- TARJETA DE PROPIEDAD ---------
  Widget _buildStayGoCard(Propiedad p) {
    final bool isOcupado = p.ocupado == 1;

    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Título + editar
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      p.titulo,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      p.direccion,
                      style: const TextStyle(fontSize: 14, color: Colors.grey),
                    ),
                  ],
                ),
                IconButton(
                  icon: const Icon(Icons.edit, size: 20),
                  onPressed: () => _startEditing(p),
                ),
              ],
            ),

            const SizedBox(height: 6),

            // Imagen
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: SizedBox(
                width: double.infinity,
                height: 90,
                child: Image.asset(
                  'assets/casa1.webp',
                  fit: BoxFit.cover,
                  errorBuilder: (context, e, stack) => Container(
                    color: Colors.grey[300],
                    alignment: Alignment.center,
                    child: const Icon(Icons.image_not_supported),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 6),

            // Eliminar + estados
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // ELIMINAR
                IconButton(
                  icon: const Icon(Icons.delete_outline, color: Colors.black),
                  onPressed: () async {
                    final db = await Conect.conecta();
                    await Conect.eliminarPropiedad(db, p.id!);
                    cargarPropiedades();
                  },
                ),

                // ESTADOS
                Row(
                  children: [
                    _buildStateButton(
                      label: 'Desocupado',
                      color: Colors.green,
                      isSelected: !isOcupado,
                      onPressed: () async {
                        final db = await Conect.conecta();
                        p.ocupado = 0;
                        await Conect.editarPropiedad(db, p);
                        cargarPropiedades();
                      },
                    ),
                    const SizedBox(width: 6),
                    _buildStateButton(
                      label: 'Ocupado',
                      color: Colors.red,
                      isSelected: isOcupado,
                      onPressed: () async {
                        final db = await Conect.conecta();
                        p.ocupado = 1;
                        await Conect.editarPropiedad(db, p);
                        cargarPropiedades();
                      },
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // --------- VISTA PRINCIPAL ---------
  Widget _buildHomeView() {
    if (cargando) {
      return const Center(child: CircularProgressIndicator());
    }

    if (propiedadesDB.isEmpty) {
      return const Center(child: Text("No hay propiedades registradas"));
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: Text(
            'Propiedades Disponibles',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
        ),

        SizedBox(
          height: 280,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: propiedadesDB.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: EdgeInsets.only(
                  left: 10,
                  right: index == propiedadesDB.length - 1 ? 10 : 0,
                  top: 5,
                  bottom: 5,
                ),
                child: SizedBox(
                  width: 300,
                  child: _buildStayGoCard(propiedadesDB[index]),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  // --------- FORMULARIOS ---------
  Widget _buildFormView() {
    if (_propiedadAEditar != null) {
      return PropertyEditForm(
        propiedad: Propiedad.fromMap(_propiedadAEditar!),
        onClose: () {
          cargarPropiedades();
          _onItemTapped(0);
        },
      );
    } else {
      return FormPropiedad();
    }
  }

  // --------- BUILD PRINCIPAL ---------
  @override
  Widget build(BuildContext context) {
    Widget currentBody = (_selectedIndex == 1)
        ? _buildFormView()
        : _buildHomeView();

    return Scaffold(
      key: _scaffoldKey,
      appBar: AppBar(
        title: const Text(
          'StayGO',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.menu),
          onPressed: () => _scaffoldKey.currentState?.openDrawer(),
        ),
      ),

      drawer: menu(context),

      body: currentBody,

      bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: ''),
          BottomNavigationBarItem(
            icon: Icon(Icons.add_circle_outline),
            label: '',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: ''),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: MiTema.blancoPuro,
        unselectedItemColor: MiTema.gris,
        onTap: _onItemTapped,
        backgroundColor: MiTema.negroPuro,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        type: BottomNavigationBarType.fixed,
      ),
    );
  }
}
