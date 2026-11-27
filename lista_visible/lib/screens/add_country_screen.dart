import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../providers/countries_provider.dart';

class AddCountryScreen extends ConsumerStatefulWidget {
  const AddCountryScreen({super.key});

  @override
  ConsumerState<AddCountryScreen> createState() => _AddCountryScreenState();
}

class _AddCountryScreenState extends ConsumerState<AddCountryScreen> {
  final nameController = TextEditingController();
  final descriptionController = TextEditingController();
  final imageController = TextEditingController();
  final capitalController = TextEditingController();
  final poblacionController = TextEditingController();
  final superficieController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    descriptionController.dispose();
    imageController.dispose();
    capitalController.dispose();
    poblacionController.dispose();
    superficieController.dispose();
    super.dispose();
  }

  Future<void> agregarPais() async {
    final name = nameController.text.trim();
    final description = descriptionController.text.trim();
    final image = imageController.text.trim();
    final capital = capitalController.text.trim();
    final poblacion = int.tryParse(poblacionController.text.trim());
    final superficie = int.tryParse(superficieController.text.trim());

    if (name.isEmpty ||
        description.isEmpty ||
        image.isEmpty ||
        capital.isEmpty ||
        poblacion == null ||
        superficie == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Completá correctamente todos los campos'),
        ),
      );
      return;
    }

    try {
      await ref.read(countriesControllerProvider.notifier).agregarPais(
            name: name,
            description: description,
            image: image,
            capital: capital,
            poblacion: poblacion,
            superficie: superficie,
          );

      if (mounted) {
        context.pop();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error al guardar: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isSaving = ref.watch(countriesControllerProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Agregar país')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: 'Nombre',
                prefixIcon: Icon(Icons.flag),
              ),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: descriptionController,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Descripción',
                prefixIcon: Icon(Icons.description),
              ),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: imageController,
              decoration: const InputDecoration(
                labelText: 'URL de la imagen',
                prefixIcon: Icon(Icons.image),
              ),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: capitalController,
              decoration: const InputDecoration(
                labelText: 'Capital',
                prefixIcon: Icon(Icons.location_city),
              ),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: poblacionController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Población',
                prefixIcon: Icon(Icons.people),
              ),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: superficieController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Superficie (km²)',
                prefixIcon: Icon(Icons.square_foot),
              ),
            ),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: isSaving ? null : agregarPais,
                icon: const Icon(Icons.add),
                label: Text(isSaving ? 'Guardando...' : 'Agregar país'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}