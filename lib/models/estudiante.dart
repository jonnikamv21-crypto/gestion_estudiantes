
class Estudiante {
  final int? codigo;
  final String nombresApellidos;
  final int edad;
  final String carrera;
  final String celular;

  Estudiante({
    this.codigo,
    required this.nombresApellidos,
    required this.edad,
    required this.carrera,
    required this.celular,
  });

  // Convierte el objeto Estudiante en un mapa.
  Map<String, dynamic> toMap() {
    return {
      'codigo': codigo,
      'nombres_apellidos': nombresApellidos,
      'edad': edad,
      'carrera': carrera,
      'celular': celular,
    };
  }

  // Convierte un mapa de SQLite en un objeto Estudiante.
  factory Estudiante.fromMap(Map<String, dynamic> map) {
    return Estudiante(
      codigo: map['codigo'] as int?,
      nombresApellidos: map['nombres_apellidos'] as String,
      edad: map['edad'] as int,
      carrera: map['carrera'] as String,
      celular: map['celular'] as String,
    );
  }
}
