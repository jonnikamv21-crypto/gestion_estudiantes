
import 'package:flutter/material.dart';
import '../controllers/datos_personales_controller.dart';

class ScreenDatosPersonales extends StatefulWidget {
  final DatosPersonalesController controller;

  const ScreenDatosPersonales({
    super.key,
    required this.controller,
  });

  @override
  State<ScreenDatosPersonales> createState() =>
      _ScreenDatosPersonalesState();
}

class _ScreenDatosPersonalesState
    extends State<ScreenDatosPersonales> {

  final nombreController = TextEditingController();
  final edadController = TextEditingController();

  @override
  void initState() {
  super.initState();

  WidgetsBinding.instance.addPostFrameCallback((_) {
    cargarInformacion();
  });
  }

  Future<void> cargarInformacion() async {
    await widget.controller.cargarDatos();

    if (!mounted) return;

    nombreController.text = widget.controller.nombre;
    edadController.text = widget.controller.edad == 0
        ? ''
        : widget.controller.edad.toString();
  }

  Future<void> guardar() async {
    final nombre = nombreController.text.trim();
    final edad = int.tryParse(edadController.text);
    final carrera = widget.controller.carrera;

    if (nombre.isEmpty ||
        edad == null ||
        edad <= 0 ||
        carrera == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Complete todos los campos correctamente'),
        ),
      );
      return;
    }

    await widget.controller.guardarDatos(
      nombre: nombre,
      edad: edad,
      carrera: carrera,
    );

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Datos guardados correctamente'),
      ),
    );
  }

  Future<void> eliminar() async {
    await widget.controller.eliminarDatos();

    nombreController.clear();
    edadController.clear();

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Datos eliminados correctamente'),
      ),
    );
  }

  @override
  void dispose() {
    nombreController.dispose();
    edadController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Datos personales'),
        centerTitle: true,
      ),
      body: ListenableBuilder(
        listenable: widget.controller,
        builder: (context, child) {
          if (widget.controller.cargando) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Icon(Icons.person, size: 80),
                const SizedBox(height: 20),

                TextField(
                  controller: nombreController,
                  decoration: const InputDecoration(
                    labelText: 'Nombre del estudiante',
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
                  initialValue: widget.controller.carrera,
                  decoration: const InputDecoration(
                    labelText: 'Carrera profesional',
                    border: OutlineInputBorder(),
                  ),
                  items: widget.controller.carreras.map((carrera) {
                    return DropdownMenuItem<String>(
                      value: carrera,
                      child: Text(carrera),
                    );
                  }).toList(),
                  onChanged: (valor) {
                    widget.controller.seleccionarCarrera(valor);
                  },
                ),

                const SizedBox(height: 20),

                ElevatedButton.icon(
                  onPressed: guardar,
                  icon: const Icon(Icons.save),
                  label: const Text('Guardar datos'),
                ),

                const SizedBox(height: 10),

                ElevatedButton.icon(
                  onPressed: eliminar,
                  icon: const Icon(Icons.delete),
                  label: const Text('Eliminar datos'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.white,
                  ),
                ),

                const Divider(height: 35),

                SwitchListTile(
                  title: const Text('Modo oscuro'),
                  value: widget.controller.modoOscuro,
                  onChanged: (valor) {
                    widget.controller.cambiarModoOscuro(valor);
                  },
                ),

                const Divider(height: 25),

                const Text(
                  'Información registrada',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 12),

                if (widget.controller.nombre.isNotEmpty) ...[
                  Text('Nombre: ${widget.controller.nombre}'),
                  Text('Edad: ${widget.controller.edad} años'),
                  Text('Carrera: ${widget.controller.carrera}'),
                ] else
                  const Text('Todavía no hay datos registrados.'),
              ],
            ),
          );
        },
      ),
    );
  }
}
