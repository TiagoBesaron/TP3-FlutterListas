import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../entities/country.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Country> countries = [
      Country(
        name: "Argentina",
        image: "https://flagcdn.com/w320/ar.png",
        capital: "Buenos Aires",
        poblacion: 47000000,
        superficie: 2780400,
        rankingFifa: 1,
      ),
      Country(
        name: "Brasil",
        image: "https://flagcdn.com/w320/br.png",
        capital: "Brasilia",
        poblacion: 212000000,
        superficie: 8515767,
        rankingFifa: 5,
      ),
      Country(
        name: "Chile",
        image: "https://flagcdn.com/w320/cl.png",
        capital: "Santiago",
        poblacion: 19600000,
        superficie: 756102,
        rankingFifa: 20,
      ),
      Country(
        name: "Uruguay",
        image: "https://flagcdn.com/w320/uy.png",
        capital: "Montevideo",
        poblacion: 3500000,
        superficie: 176215,
        rankingFifa: 13,
      ),
      Country(
        name: "Paraguay",
        image: "https://flagcdn.com/w320/py.png",
        capital: "Asunción",
        poblacion: 6800000,
        superficie: 406752,
        rankingFifa: 48,
      ),
      Country(
        name: "Bolivia",
        image: "https://flagcdn.com/w320/bo.png",
        capital: "La Paz",
        poblacion: 12400000,
        superficie: 1098581,
        rankingFifa: 80,
      ),
      Country(
        name: "Perú",
        image: "https://flagcdn.com/w320/pe.png",
        capital: "Lima",
        poblacion: 34000000,
        superficie: 1285216,
        rankingFifa: 42,
      ),
      Country(
        name: "Ecuador",
        image: "https://flagcdn.com/w320/ec.png",
        capital: "Quito",
        poblacion: 18000000,
        superficie: 256370,
        rankingFifa: 24,
      ),
      Country(
        name: "Colombia",
        image: "https://flagcdn.com/w320/co.png",
        capital: "Bogotá",
        poblacion: 53000000,
        superficie: 1141748,
        rankingFifa: 14,
      ),
      Country(
        name: "Venezuela",
        image: "https://flagcdn.com/w320/ve.png",
        capital: "Caracas",
        poblacion: 28000000,
        superficie: 916445,
        rankingFifa: 47,
      ),
      Country(
        name: "Guyana",
        image: "https://flagcdn.com/w320/gy.png",
        capital: "Georgetown",
        poblacion: 820000,
        superficie: 214969,
        rankingFifa: 154,
      ),
      Country(
        name: "Surinam",
        image: "https://flagcdn.com/w320/sr.png",
        capital: "Paramaribo",
        poblacion: 630000,
        superficie: 163820,
        rankingFifa: 137,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Países de Sudamérica"),
      ),
      body: ListView.builder(
        itemCount: countries.length,
        itemBuilder: (context, index) {
          final country = countries[index];

          return Card(
            margin: const EdgeInsets.all(10),
            child: ListTile(
              leading: Image.network(
                country.image,
                width: 60,
                height: 40,
                fit: BoxFit.cover,
              ),
              title: Text(country.name),
              subtitle: Text("Capital: ${country.capital}"),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                context.push('/detail', extra: country);
              },
            ),
          );
        },
      ),
    );
  }
}