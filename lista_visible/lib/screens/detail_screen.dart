import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../entities/country.dart';
import '../providers/countries_provider.dart';

class DetailScreen extends ConsumerWidget {
  final Country country;

  const DetailScreen({
    super.key,
    required this.country,
  });

  void eliminarPais(
    BuildContext context,
    WidgetRef ref,
  ) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Eliminar país'),

          content: Text(
            '¿Querés eliminar ${country.name}?',
          ),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Cancelar'),
            ),

            ElevatedButton(
              onPressed: () {
                ref
                    .read(countriesProvider.notifier)
                    .eliminarPais(country.id);

                Navigator.pop(context);

                context.pop();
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
    return Scaffold(
      appBar: AppBar(
        title: Text(country.name),
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.network(
              country.image,
              width: double.infinity,
              height: 220,
              fit: BoxFit.contain,

              errorBuilder:
                  (context, error, stackTrace) {
                return const SizedBox(
                  height: 220,
                  child: Icon(
                    Icons.flag,
                    size: 100,
                  ),
                );
              },
            ),

            Padding(
              padding: const EdgeInsets.all(20),

              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,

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
                      fontSize: 16,
                      color: Colors.grey,
                    ),
                  ),

                  const SizedBox(height: 20),

                  Text(
                    country.description,
                    style: const TextStyle(
                      fontSize: 18,
                    ),
                  ),

                  const SizedBox(height: 25),

                  Text(
                    "Capital: ${country.capital}",
                    style: const TextStyle(
                      fontSize: 20,
                    ),
                  ),

                  const SizedBox(height: 15),

                  Text(
                    "Población: ${country.poblacion} habitantes",
                    style: const TextStyle(
                      fontSize: 20,
                    ),
                  ),

                  const SizedBox(height: 15),

                  Text(
                    "Superficie: ${country.superficie} km²",
                    style: const TextStyle(
                      fontSize: 20,
                    ),
                  ),

                  const SizedBox(height: 30),

                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () {
                            context.push(
                              '/edit',
                              extra: country,
                            );
                          },
                          icon: const Icon(Icons.edit),
                          label: const Text('Editar'),
                        ),
                      ),

                      const SizedBox(width: 10),

                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () {
                            eliminarPais(
                              context,
                              ref,
                            );
                          },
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
  }
}