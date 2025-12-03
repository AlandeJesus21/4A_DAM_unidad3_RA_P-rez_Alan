import 'package:flutter/material.dart';
import 'package:staygo/models/propiedad.dart';
import 'package:staygo/models/bd.dart';
import 'package:staygo/theme/tema.dart';

class FormPropiedad extends StatefulWidget {
  @override
  _FormPropiedadState createState() => _FormPropiedadState();
}

class _FormPropiedadState extends State<FormPropiedad> {
  final TextEditingController _titulo = TextEditingController();
  final TextEditingController _direccion = TextEditingController();
  final TextEditingController _precio = TextEditingController();
  final TextEditingController _descripcion = TextEditingController();
  final TextEditingController _barrio = TextEditingController();
  final TextEditingController _calle = TextEditingController();
  final TextEditingController _numero = TextEditingController();
  final TextEditingController _servicios = TextEditingController();
  final TextEditingController _cercaniaHospitales = TextEditingController();
  final TextEditingController _cercaniaEscuelas = TextEditingController();

  String? _tipoPropiedadSeleccionado;
  String? _tipoPagoSeleccionado;

  final List<String> tiposPropiedad = ["Casa", "Departamento", "Cuarto"];
  final List<String> tiposPago = ["Mensual", "Semanal", "Diario"];

  Future<void> _guardar() async {
    final db = await Conect.conecta();
    final nueva = Propiedad(
      id: null,
      titulo: _titulo.text,
      direccion: _direccion.text,
      precio: _precio.text,
      descripcion: _descripcion.text,
      ocupado: 0,
      barrio: _barrio.text,
      calle: _calle.text,
      numero: _numero.text,
      tipoPropiedad: _tipoPropiedadSeleccionado ?? "",
      tipoPago: _tipoPagoSeleccionado ?? "",
      servicios: _servicios.text,
      cercaniaHospitales: _cercaniaHospitales.text,
      cercaniaEscuelas: _cercaniaEscuelas.text,
      imagenes: "",
    );
    await Conect.insertarPropiedad(db, nueva);

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text("Propiedad guardada correctamente")));

    Navigator.of(context).pushReplacementNamed('/inicioarren');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MiTema.fondo,
      appBar: AppBar(
        title: Text(
          "Nueva Propiedad",
          style: TextStyle(color: MiTema.textoNavbar),
        ),
        backgroundColor: MiTema.navbar,
        iconTheme: IconThemeData(color: MiTema.textoNavbar),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            _campo("Título", _titulo),
            _campo("Dirección", _direccion),
            _campo("Precio", _precio),
            _campo("Descripción", _descripcion),
            SizedBox(height: 20),
            Text(
              "Información de ubicación",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: MiTema.textoPrincipal,
              ),
            ),
            _campo("Barrio", _barrio),
            _campo("Calle", _calle),
            _campo("Número", _numero),
            SizedBox(height: 20),
            Text(
              "Detalles adicionales",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: MiTema.textoPrincipal,
              ),
            ),
            _dropdown(
              "Tipo de propiedad",
              tiposPropiedad,
              (value) => setState(() {
                _tipoPropiedadSeleccionado = value;
              }),
              _tipoPropiedadSeleccionado,
            ),
            _dropdown(
              "Tipo de pago",
              tiposPago,
              (value) => setState(() {
                _tipoPagoSeleccionado = value;
              }),
              _tipoPagoSeleccionado,
            ),
            _campo("Servicios incluidos", _servicios),
            _campo("Cercanía a hospitales", _cercaniaHospitales),
            _campo("Cercanía a escuelas", _cercaniaEscuelas),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: _guardar,
              style: ElevatedButton.styleFrom(
                backgroundColor: MiTema.botonPrincipal,
                padding: EdgeInsets.symmetric(horizontal: 40, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: Text(
                "Guardar",
                style: TextStyle(color: MiTema.blancoPuro),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _campo(String label, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          labelStyle: TextStyle(color: MiTema.textoPrincipal),
          filled: true,
          fillColor: MiTema.tarjetaClara,
          border: OutlineInputBorder(
            borderSide: BorderSide(color: MiTema.gris),
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: MiTema.gris),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: MiTema.botonPrincipal, width: 2),
          ),
        ),
        style: TextStyle(color: MiTema.textoPrincipal),
      ),
    );
  }

  Widget _dropdown(
    String label,
    List<String> items,
    Function(String?) onChanged,
    String? value, // <- valor actual del dropdown
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: DropdownButtonFormField<String>(
        value: items.contains(value) ? value : null,
        decoration: InputDecoration(
          labelText: label,
          labelStyle: TextStyle(color: MiTema.textoPrincipal),
          filled: true,
          fillColor: MiTema.tarjetaClara,
          border: OutlineInputBorder(
            borderSide: BorderSide(color: MiTema.gris),
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: MiTema.gris),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: MiTema.botonPrincipal, width: 2),
          ),
        ),
        items: items
            .map(
              (e) => DropdownMenuItem(
                value: e,
                child: Text(e, style: TextStyle(color: MiTema.textoPrincipal)),
              ),
            )
            .toList(),
        dropdownColor: MiTema.tarjetaClara,
        onChanged: onChanged,
      ),
    );
  }
}
