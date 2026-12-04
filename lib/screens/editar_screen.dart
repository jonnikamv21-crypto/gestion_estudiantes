
import 'package:flutter/material.dart';

import '../controllers/estudiante_controller.dart';
import '../models/estudiante.dart';

class EditarScreen extends StatefulWidget {
  final Estudiante estudiante;

  const EditarScreen({
    super.key,
    required this.estudiante,
  });

  @override
  State<EditarScreen> createState() => _EditarScreenState();
}

class _EditarScreenState extends State<EditarScreen> {
  final EstudianteController controller = EstudianteController();

  final nombresController = TextEditingController();
  final edadController = TextEditingController();
  final celularController = TextEditingController();

  final List<String> carreras = [
    'Desarrollo de Sistemas de Información',
    'Enfermería Técnica',
    'Producción Agropecuaria',
    'Construcción Civil',
    'Contabilidad',
  ];

  String? carreraSeleccionada;
  bool guardando = false;

  @override
  void initState() {
    super.initState();

    nombresController.text = widget.estudiante.nombresApellidos;
    edadController.text = widget.estudiante.edad.toString();
    celularController.text = widget.estudiante.celular;
    carreraSeleccionada = widget.estudiante.carrera;
  }

  Future<void> actualizarEstudiante() async {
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

    if (!RegExp(r'^[0-9]{9}$').hasMatch(celular)) {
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

    final estudianteActualizado = Estudiante(
      codigo: widget.estudiante.codigo,
      nombresApellidos: nombres,
      edad: edad,
      carrera: carreraSeleccionada!,
      celular: celular,
    );

    final resultado = await controller.actualizarEstudiante(
      estudianteActualizado,
    );

    if (!mounted) return;

    setState(() {
      guardando = false;
    });

    if (resultado) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Estudiante actualizado correctamente'),
        ),
      );

      Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(controller.mensaje)),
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
        title: const Text('Editar estudiante'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Código: ${widget.estudiante.codigo}',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),

            TextField(
              controller: nombresController,
              decoration: const InputDecoration(
                labelText: 'Nombres y apellidos',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.person),
              ),
            ),

            const SizedBox(height: 16),

            TextField(
              controller: edadController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Edad',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.cake),
              ),
            ),

            const SizedBox(height: 16),

            DropdownButtonFormField<String>(
              initialValue: carreraSeleccionada,
              decoration: const InputDecoration(
                labelText: 'Carrera profesional',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.school),
              ),
              items: carreras.map((carrera) {
                return DropdownMenuItem<String>(
                  value: carrera,
                  child: Text(carrera),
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
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.phone),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton.icon(
              onPressed: guardando ? null : actualizarEstudiante,
              icon: const Icon(Icons.save),
              label: Text(
                guardando ? 'Actualizando...' : 'Guardar cambios',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
