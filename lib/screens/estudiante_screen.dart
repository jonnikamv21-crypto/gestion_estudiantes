
import 'package:flutter/material.dart';

import '../controllers/estudiante_controller.dart';
import '../models/estudiante.dart';
import 'registrar_screen.dart';
import 'editar_screen.dart';

class EstudianteScreen extends StatefulWidget {
  const EstudianteScreen({super.key});

  @override
  State<EstudianteScreen> createState() => _EstudianteScreenState();
}

class _EstudianteScreenState extends State<EstudianteScreen> {
  final EstudianteController controller = EstudianteController();

  final TextEditingController buscarController =
      TextEditingController();

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.cargarEstudiantes();
    });
  }

  @override
  void dispose() {
    buscarController.dispose();
    controller.dispose();
    super.dispose();
  }

  Future<void> abrirRegistro() async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const RegistrarScreen(),
      ),
    );

    await controller.cargarEstudiantes();
  }

  Future<void> abrirEdicion(Estudiante estudiante) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => EditarScreen(
          estudiante: estudiante,
        ),
      ),
    );

    await controller.cargarEstudiantes();
  }

  Future<void> confirmarEliminacion(Estudiante estudiante) async {
    final confirmar = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Eliminar estudiante'),
          content: Text(
            '¿Deseas eliminar a ${estudiante.nombresApellidos}?',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Cancelar'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(context, true),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              child: const Text('Eliminar'),
            ),
          ],
        );
      },
    );

    if (confirmar == true && estudiante.codigo != null) {
      final resultado = await controller.eliminarEstudiante(
        estudiante.codigo!,
      );

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            resultado
                ? 'Estudiante eliminado correctamente'
                : 'No se pudo eliminar el estudiante',
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Gestión de Estudiantes'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: buscarController,
              decoration: InputDecoration(
                labelText: 'Buscar por nombre o código',
                prefixIcon: const Icon(Icons.search),
                border: const OutlineInputBorder(),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () {
                    buscarController.clear();
                    controller.buscarEstudiante('');
                  },
                ),
              ),
              onChanged: (texto) {
                controller.buscarEstudiante(texto);
              },
            ),
          ),

          Expanded(
            child: ListenableBuilder(
              listenable: controller,
              builder: (context, child) {
                if (controller.cargando) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }

                if (controller.mensaje.isNotEmpty) {
                  return Center(
                    child: Text(controller.mensaje),
                  );
                }

                if (controller.estudiantes.isEmpty) {
                  return const Center(
                    child: Text('No hay estudiantes registrados'),
                  );
                }

                return ListView.builder(
                  padding: const EdgeInsets.all(12),
                  itemCount: controller.estudiantes.length,
                  itemBuilder: (context, index) {
                    final estudiante =
                        controller.estudiantes[index];

                    return Card(
                      margin: const EdgeInsets.only(bottom: 12),
                      child: ListTile(
                        leading: CircleAvatar(
                          child: Text(
                            '${estudiante.codigo}',
                          ),
                        ),
                        title: Text(
                          estudiante.nombresApellidos,
                        ),
                        subtitle: Text(
                          'Edad: ${estudiante.edad}\n'
                          'Carrera: ${estudiante.carrera}\n'
                          'Celular: ${estudiante.celular}',
                        ),
                        isThreeLine: true,
                        trailing: PopupMenuButton<String>(
                          onSelected: (opcion) {
                            if (opcion == 'editar') {
                              abrirEdicion(estudiante);
                            } else if (opcion == 'eliminar') {
                              confirmarEliminacion(estudiante);
                            }
                          },
                          itemBuilder: (context) => [
                            const PopupMenuItem(
                              value: 'editar',
                              child: Text('Editar'),
                            ),
                            const PopupMenuItem(
                              value: 'eliminar',
                              child: Text('Eliminar'),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: abrirRegistro,
        icon: const Icon(Icons.person_add),
        label: const Text('Registrar'),
      ),
    );
  }
}
