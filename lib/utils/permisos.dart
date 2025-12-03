import 'package:permission_handler/permission_handler.dart';

Future<Map<String, bool>> pedirPermisosNecesarios() async {
  final location = await Permission.location.request();
  final camera = await Permission.camera.request();
  final photos = await Permission.photos.request();

  return {
    "ubicacion": location.isGranted,
    "camara": camera.isGranted,
    "galeria": photos.isGranted,
  };
}
