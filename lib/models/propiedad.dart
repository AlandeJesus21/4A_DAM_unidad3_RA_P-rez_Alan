class Propiedad {
  int? id;
  String titulo;
  String direccion;
  String precio;
  String descripcion;
  int ocupado;

  String barrio;
  String calle;
  String numero;
  String tipoPropiedad;
  String tipoPago;
  String servicios;
  String cercaniaHospitales;
  String cercaniaEscuelas;
  String imagenes; // guardado como texto "img1.jpg,img2.jpg,..."

  Propiedad({
    this.id,
    required this.titulo,
    required this.direccion,
    required this.precio,
    required this.descripcion,
    required this.ocupado,
    required this.barrio,
    required this.calle,
    required this.numero,
    required this.tipoPropiedad,
    required this.tipoPago,
    required this.servicios,
    required this.cercaniaHospitales,
    required this.cercaniaEscuelas,
    required this.imagenes,
  });

  Map<String, dynamic> toMap() => {
    'id': id,
    'Titulo': titulo,
    'Direccion': direccion,
    'precio': precio,
    'Descripcion': descripcion,
    'ocupado': ocupado,
    'barrio': barrio,
    'calle': calle,
    'numero': numero,
    'tipoPropiedad': tipoPropiedad,
    'tipoPago': tipoPago,
    'servicios': servicios,
    'cercaniaHospitales': cercaniaHospitales,
    'cercaniaEscuelas': cercaniaEscuelas,
    'imagenes': imagenes,
  };

  factory Propiedad.fromMap(Map<String, dynamic> map) => Propiedad(
    id: map['id'],
    titulo: map['Titulo'],
    direccion: map['Direccion'],
    precio: map['precio'],
    descripcion: map['Descripcion'],
    ocupado: map['ocupado'],
    barrio: map['barrio'],
    calle: map['calle'],
    numero: map['numero'],
    tipoPropiedad: map['tipoPropiedad'],
    tipoPago: map['tipoPago'],
    servicios: map['servicios'],
    cercaniaHospitales: map['cercaniaHospitales'],
    cercaniaEscuelas: map['cercaniaEscuelas'],
    imagenes: map['imagenes'],
  );
}
