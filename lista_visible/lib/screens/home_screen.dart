import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../entities/country.dart';
import '../providers/countries_provider.dart';
import '../providers/auth_provider.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final countries = ref.watch(countriesProvider);
    final user = ref.watch(authProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Países de Sudamérica"),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Cerrar sesión',
            onPressed: () {
              ref.read(authProvider.notifier).logout();

              context.go('/');
            },
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.push('/add');
        },
        child: const Icon(Icons.add),
      ),

      body: Column(
        children: [
          if (user != null)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(15),
              child: Text(
                'Bienvenido, ${user.name}',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

          Expanded(
            child: countries.isEmpty
                ? const Center(
                    child: Text(
                      'No hay países registrados',
                      style: TextStyle(fontSize: 18),
                    ),
                  )
                : ListView.builder(
                    itemCount: countries.length,
                    itemBuilder: (context, index) {
                      final Country country = countries[index];

                      return Card(
                        margin: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        child: ListTile(
                          leading: Image.network(
                            country.image,
                            width: 60,
                            height: 40,
                            fit: BoxFit.cover,
                            errorBuilder:
                                (context, error, stackTrace) {
                              return const Icon(
                                Icons.flag,
                                size: 40,
                              );
                            },
                          ),

                          title: Text(
                            country.name,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          subtitle: Text(
                            'Capital: ${country.capital}',
                          ),

                          trailing: const Icon(
                            Icons.arrow_forward_ios,
                          ),

                          onTap: () {
                            context.push(
                              '/detail',
                              extra: country,
                            );
                          },
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}