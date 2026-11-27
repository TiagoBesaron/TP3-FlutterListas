import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../entities/country.dart';
import '../providers/countries_provider.dart';

class DetailScreen extends ConsumerWidget {
  final String countryId;

  const DetailScreen({
    super.key,
    required this.countryId,
  });

  void eliminarPais(BuildContext context, WidgetRef ref, Country country) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Eliminar país'),
          content: Text('¿Querés eliminar ${country.name}?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cancelar'),
            ),
            ElevatedButton(
              onPressed: () async {
                Navigator.pop(dialogContext);
                await ref
                    .read(countriesControllerProvider.notifier)
                    .eliminarPais(country.id);
                if (context.mounted) {
                  context.pop();
                }
              },
              child: const Text('Eliminar'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final countriesAsync = ref.watch(countriesProvider);

    return countriesAsync.when(
      loading: () => const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      ),
      error: (error, _) => Scaffold(
        appBar: AppBar(title: const Text('Error')),
        body: Center(child: Text('Error: $error')),
      ),
      data: (countries) {
        final matches = countries.where((c) => c.id == countryId);
        if (matches.isEmpty) {
          return Scaffold(
            appBar: AppBar(title: const Text('País no encontrado')),
            body: const Center(
              child: Text('El elemento ya no existe.'),
            ),
          );
        }

        final country = matches.first;

        return Scaffold(
          appBar: AppBar(title: Text(country.name)),
          body: SingleChildScrollView(
            child: Column(
              children: [
                Image.network(
                  country.image,
                  width: double.infinity,
                  height: 220,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) {
                    return const SizedBox(
                      height: 220,
                      child: Icon(Icons.flag, size: 100),
                    );
                  },
                ),
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        country.name,
                        style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'ID: ${country.id}',
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.grey,
                        ),
                      ),
                      const SizedBox(height: 20),
                      Text(
                        country.description,
                        style: const TextStyle(fontSize: 18),
                      ),
                      const SizedBox(height: 25),
                      Text(
                        'Capital: ${country.capital}',
                        style: const TextStyle(fontSize: 20),
                      ),
                      const SizedBox(height: 15),
                      Text(
                        'Población: ${country.poblacion} habitantes',
                        style: const TextStyle(fontSize: 20),
                      ),
                      const SizedBox(height: 15),
                      Text(
                        'Superficie: ${country.superficie} km²',
                        style: const TextStyle(fontSize: 20),
                      ),
                      const SizedBox(height: 30),
                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButton.icon(
                              onPressed: () =>
                                  context.push('/edit', extra: country),
                              icon: const Icon(Icons.edit),
                              label: const Text('Editar'),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: ElevatedButton.icon(
                              onPressed: () =>
                                  eliminarPais(context, ref, country),
                              icon: const Icon(Icons.delete),
                              label: const Text('Eliminar'),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}