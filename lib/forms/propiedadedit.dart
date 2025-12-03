import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:staygo/models/propiedad.dart';
import 'package:staygo/models/bd.dart';
import 'package:permission_handler/permission_handler.dart';

class PropertyEditForm extends StatefulWidget {
  final Propiedad propiedad;
  final VoidCallback onClose;

  const PropertyEditForm({
    super.key,
    required this.propiedad,
    required this.onClose,
  });

  @override
  State<PropertyEditForm> createState() => _PropertyEditFormState();
}

class _PropertyEditFormState extends State<PropertyEditForm> {
  final ImagePicker _picker = ImagePicker();
  List<XFile> _imagenes = [];
  bool _isPickingImages = false; // Para evitar permisos simultáneos

  // CONTROLADORES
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

  // SELECTORES
  String? _tipoPagoSeleccionado;
  String? _tipoPropiedadSeleccionado;

  @override
  void initState() {
    super.initState();
    final p = widget.propiedad;

    _titulo.text = p.titulo;
    _direccion.text = p.direccion;
    _precio.text = p.precio;
    _descripcion.text = p.descripcion;
    _barrio.text = p.barrio;
    _calle.text = p.calle;
    _numero.text = p.numero;
    _servicios.text = p.servicios;
    _cercaniaHospitales.text = p.cercaniaHospitales;
    _cercaniaEscuelas.text = p.cercaniaEscuelas;

    _tipoPagoSeleccionado = p.tipoPago;
    _tipoPropiedadSeleccionado = p.tipoPropiedad;

    if (p.imagenes.isNotEmpty) {
      List<String> paths = p.imagenes.split(',');
      _imagenes = paths.map((e) => XFile(e)).toList();
    }
  }

  static const InputDecoration _inputDecoration = InputDecoration(
    border: OutlineInputBorder(
      borderRadius: BorderRadius.all(Radius.circular(8)),
      borderSide: BorderSide(color: Colors.black12),
    ),
    contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
    isDense: true,
  );

  Widget _buildField(String label, Widget field) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: Color(0xFF454545),
            ),
          ),
          const SizedBox(height: 6),
          field,
        ],
      ),
    );
  }

  // Función para seleccionar imágenes con permisos
  Future<void> _seleccionarImagenes() async {
    if (_isPickingImages) return;
    _isPickingImages = true;

    try {
      final status = await [
        Permission.camera,
        Permission.photos,
        Permission.storage,
      ].request();

      if (!status.values.any((s) => s.isGranted)) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              "No se otorgaron permisos para acceder a cámara o galería",
            ),
          ),
        );
        return;
      }

        final List<XFile> imgs = await _picker.pickMultiImage();
              if (imgs.isNotEmpty) {
                setState(() {
                  _imagenes.addAll(imgs);
                });
              }

    } catch (e) {
      debugPrint("Error al seleccionar imágenes: $e");
    } finally {
      _isPickingImages = false;
    }
  }

  Widget _buildImagePicker() {
    const Color c = Color(0xFF76453B);

    return _buildField(
      'Imágenes de la Propiedad',
      Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          OutlinedButton.icon(
            icon: const Icon(Icons.add_photo_alternate_outlined),
            label: const Text('Añadir fotos'),
            onPressed: _seleccionarImagenes,
            style: OutlinedButton.styleFrom(
              foregroundColor: c,
              side: const BorderSide(color: c, width: 1.5),
              padding: const EdgeInsets.symmetric(vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _imagenes.map((img) {
              return Stack(
                children: [
                  Container(
                    width: 85,
                    height: 85,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: c.withOpacity(0.4)),
                      image: DecorationImage(
                        image: FileImage(File(img.path)),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Positioned(
                    right: -6,
                    top: -6,
                    child: IconButton(
                      icon: const Icon(
                        Icons.close,
                        size: 20,
                        color: Colors.black87,
                      ),
                      onPressed: () {
                        setState(() {
                          _imagenes.remove(img);
                        });
                      },
                    ),
                  ),
                ],
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Future<void> _guardarCambios() async {
    final db = await Conect.conecta();
    final p = widget.propiedad;

    String imagenesString = _imagenes.map((e) => e.path).join(",");

    Propiedad actualizado = Propiedad(
      id: p.id,
      titulo: _titulo.text,
      direccion: _direccion.text,
      precio: _precio.text,
      descripcion: _descripcion.text,
      ocupado: p.ocupado,
      barrio: _barrio.text,
      calle: _calle.text,
      numero: _numero.text,
      tipoPropiedad: _tipoPropiedadSeleccionado ?? "",
      tipoPago: _tipoPagoSeleccionado ?? "",
      servicios: _servicios.text,
      cercaniaHospitales: _cercaniaHospitales.text,
      cercaniaEscuelas: _cercaniaEscuelas.text,
      imagenes: imagenesString,
    );

    await Conect.editarPropiedad(db, actualizado);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Cambios guardados correctamente")),
    );

    widget.onClose();
  }

  @override
  Widget build(BuildContext context) {
    const Color c = Color(0xFF76453B);

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: Card(
              elevation: 8,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Edición de Propiedad',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.close),
                          onPressed: widget.onClose,
                        ),
                      ],
                    ),
                    const Divider(height: 30, thickness: 1.5),

                    _buildField(
                      'Título',
                      TextField(
                        controller: _titulo,
                        decoration: _inputDecoration,
                      ),
                    ),
                    _buildField(
                      'Dirección',
                      TextField(
                        controller: _direccion,
                        decoration: _inputDecoration,
                      ),
                    ),
                    _buildField(
                      'Barrio',
                      TextField(
                        controller: _barrio,
                        decoration: _inputDecoration,
                      ),
                    ),
                    _buildField(
                      'Calle',
                      TextField(
                        controller: _calle,
                        decoration: _inputDecoration,
                      ),
                    ),
                    _buildField(
                      'Número',
                      TextField(
                        controller: _numero,
                        decoration: _inputDecoration,
                      ),
                    ),

                    // Dropdown corregido
                    _buildDropdown(
                      'Tipo de Propiedad',
                      ['Casa', 'Departamento', 'Habitación', 'Terreno'],
                      _tipoPropiedadSeleccionado,
                      (v) => setState(() => _tipoPropiedadSeleccionado = v),
                    ),
                    _buildDropdown(
                      'Tipo de Pago',
                      ['Mensual', 'Semanal', 'Diario'],
                      _tipoPagoSeleccionado,
                      (v) => setState(() => _tipoPagoSeleccionado = v),
                    ),

                    _buildField(
                      'Precio',
                      TextField(
                        controller: _precio,
                        decoration: _inputDecoration,
                        keyboardType: TextInputType.number,
                      ),
                    ),

                    _buildImagePicker(),

                    _buildField(
                      'Servicios',
                      TextField(
                        controller: _servicios,
                        decoration: _inputDecoration,
                      ),
                    ),
                    _buildField(
                      'Cercanía a Hospitales',
                      TextField(
                        controller: _cercaniaHospitales,
                        decoration: _inputDecoration,
                      ),
                    ),
                    _buildField(
                      'Cercanía a Escuelas',
                      TextField(
                        controller: _cercaniaEscuelas,
                        decoration: _inputDecoration,
                      ),
                    ),
                    _buildField(
                      'Descripción',
                      TextField(
                        controller: _descripcion,
                        decoration: _inputDecoration,
                        maxLines: 4,
                      ),
                    ),

                    const SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: _guardarCambios,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: c,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: const Text(
                        'Guardar Cambios',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDropdown(
    String label,
    List<String> items,
    String? selectedValue,
    Function(String?) onChanged,
  ) {
    return _buildField(
      label,
      DropdownButtonFormField<String>(
        value: items.contains(selectedValue) ? selectedValue : null,
        items: items
            .map((e) => DropdownMenuItem(value: e, child: Text(e)))
            .toList(),
        onChanged: onChanged,
      ),
    );
  }
}
