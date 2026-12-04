
import 'package:flutter/material.dart';

import '../models/estudiante.dart';
import '../repositories/estudiante_repository.dart';

class EstudianteController extends ChangeNotifier {
  final EstudianteRepository repository = EstudianteRepository();

  List<Estudiante> estudiantes = [];

  bool cargando = false;
  String mensaje = '';
  String textoBusqueda = '';

  // Obtener todos los estudiantes
  Future<void> cargarEstudiantes() async {
    cargando = true;
    notifyListeners();

    try {
      estudiantes = await repository.listar();
      mensaje = '';
    } catch (e) {
      mensaje = 'Error al cargar estudiantes: $e';
    }

    cargando = false;
    notifyListeners();
  }

  // Registrar estudiante
  Future<bool> registrarEstudiante(Estudiante estudiante) async {
    try {
      await repository.registrar(estudiante);
      await buscarEstudiante(textoBusqueda);
      return true;
    } catch (e) {
      mensaje = 'Error al registrar estudiante: $e';
      notifyListeners();
      return false;
    }
  }

  // Buscar estudiante
  Future<void> buscarEstudiante(String texto) async {
    textoBusqueda = texto;

    cargando = true;
    notifyListeners();

    try {
      estudiantes = texto.trim().isEmpty
          ? await repository.listar()
          : await repository.buscar(texto.trim());

      mensaje = '';
    } catch (e) {
      mensaje = 'Error al buscar estudiante: $e';
    }

    cargando = false;
    notifyListeners();
  }

  // Actualizar estudiante
  Future<bool> actualizarEstudiante(Estudiante estudiante) async {
    try {
      await repository.actualizar(estudiante);
      await buscarEstudiante(textoBusqueda);
      return true;
    } catch (e) {
      mensaje = 'Error al actualizar estudiante: $e';
      notifyListeners();
      return false;
    }
  }

  // Eliminar estudiante
  Future<bool> eliminarEstudiante(int codigo) async {
    try {
      final filasEliminadas = await repository.eliminar(codigo);

      if (filasEliminadas == 0) {
        mensaje = 'No se encontró el estudiante para eliminar';
        notifyListeners();
        return false;
      }

      await buscarEstudiante(textoBusqueda);
      return true;
    } catch (e) {
      mensaje = 'Error al eliminar estudiante: $e';
      notifyListeners();
      return false;
    }
  }
}
