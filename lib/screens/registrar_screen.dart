
import 'package:flutter/material.dart';

import '../controllers/estudiante_controller.dart';
import '../models/estudiante.dart';

class RegistrarScreen extends StatefulWidget {
  const RegistrarScreen({super.key});

  @override
  State<RegistrarScreen> createState() => _RegistrarScreenState();
}

class _RegistrarScreenState extends State<RegistrarScreen> {
  final EstudianteController controller = EstudianteController();

  final nombresController = TextEditingController();
  final edadController = TextEditingController();
  final celularController = TextEditingController();

  String? carreraSeleccionada;

  final List<String> carreras = [
    'Desarrollo de Sistemas de Información',
    'Enfermería Técnica',
    'Producción Agropecuaria',
    'Construcción Civil',
    'Contabilidad',
  ];

  bool guardando = false;

  Future<void> guardarEstudiante() async {
    final nombres = nombresController.text.trim();
    final edad = int.tryParse(edadController.text);
    final celular = celularController.text.trim();

    if (nombres.isEmpty ||
        edad == null ||
        edad <= 0 ||
        carreraSeleccionada == null ||
        celular.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Complete todos los campos correctamente'),
        ),
      );
      return;
    }

    if (celular.length != 9 ||
        !RegExp(r'^[0-9]{9}$').hasMatch(celular)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Ingrese un celular válido de 9 dígitos'),
        ),
      );
      return;
    }

    setState(() {
      guardando = true;
    });

    final estudiante = Estudiante(
      nombresApellidos: nombres,
      edad: edad,
      carrera: carreraSeleccionada!,
      celular: celular,
    );

    final resultado =
        await controller.registrarEstudiante(estudiante);

    if (!mounted) return;

    setState(() {
      guardando = false;
    });

    if (resultado) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Estudiante registrado correctamente'),
        ),
      );

      Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(controller.mensaje),
        ),
      );
    }
  }

  @override
  void dispose() {
    nombresController.dispose();
    edadController.dispose();
    celularController.dispose();
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Registrar estudiante'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Icon(
              Icons.person_add_alt_1,
              size: 75,
            ),
            const SizedBox(height: 20),

            TextField(
              controller: nombresController,
              decoration: const InputDecoration(
                labelText: 'Nombres y apellidos',
                prefixIcon: Icon(Icons.person),
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 16),

            TextField(
              controller: edadController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Edad',
                prefixIcon: Icon(Icons.cake),
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 16),

            DropdownButtonFormField<String>(
  initialValue: carreraSeleccionada,
  isExpanded: true,
  menuMaxHeight: 300,
  decoration: const InputDecoration(
    labelText: 'Carrera profesional',
    prefixIcon: Icon(Icons.school),
    border: OutlineInputBorder(),
  ),
  items: carreras.map((carrera) {
    return DropdownMenuItem<String>(
      value: carrera,
      child: Text(
        carrera,
        overflow: TextOverflow.ellipsis,
        maxLines: 1,
      ),
    );
  }).toList(),
  onChanged: (valor) {
    setState(() {
      carreraSeleccionada = valor;
    });
  },
),

            const SizedBox(height: 16),

            TextField(
              controller: celularController,
              keyboardType: TextInputType.phone,
              maxLength: 9,
              decoration: const InputDecoration(
                labelText: 'Número de celular',
                prefixIcon: Icon(Icons.phone),
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton.icon(
              onPressed: guardando ? null : guardarEstudiante,
              icon: const Icon(Icons.save),
              label: Text(
                guardando ? 'Guardando...' : 'Guardar estudiante',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
