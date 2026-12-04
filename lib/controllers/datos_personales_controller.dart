
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class DatosPersonalesController extends ChangeNotifier {
  String nombre = '';
  int edad = 0;
  String? carrera;
  bool modoOscuro = false;

  bool cargando = false;

  final List<String> carreras = [
    'Desarrollo de Sistemas de Información',
    'Enfermería Técnica',
    'Producción Agropecuaria',
    'Construcción Civil',
    'Contabilidad',
  ];

  // CARGAR DATOS GUARDADOS
  Future<void> cargarDatos() async {
    cargando = true;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();

    nombre = prefs.getString('nombre') ?? '';
    edad = prefs.getInt('edad') ?? 0;
    carrera = prefs.getString('carrera');
    modoOscuro = prefs.getBool('modoOscuro') ?? false;

    cargando = false;
    notifyListeners();
  }

  // GUARDAR DATOS PERSONALES
  Future<void> guardarDatos({
    required String nombre,
    required int edad,
    required String carrera,
  }) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString('nombre', nombre);
    await prefs.setInt('edad', edad);
    await prefs.setString('carrera', carrera);

    this.nombre = nombre;
    this.edad = edad;
    this.carrera = carrera;

    notifyListeners();
  }

  // ELIMINAR DATOS PERSONALES
  Future<void> eliminarDatos() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.remove('nombre');
    await prefs.remove('edad');
    await prefs.remove('carrera');

    nombre = '';
    edad = 0;
    carrera = null;

    notifyListeners();
  }

  // CAMBIAR MODO OSCURO
  Future<void> cambiarModoOscuro(bool valor) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setBool('modoOscuro', valor);

    modoOscuro = valor;
    notifyListeners();
  }
  void seleccionarCarrera(String? valor) {
  carrera = valor;
  notifyListeners();
}
}
