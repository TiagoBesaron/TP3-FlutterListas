import 'package:flutter/material.dart';
import '../entities/country.dart';

class DetailScreen extends StatelessWidget {
  final Country country;

  const DetailScreen({
    super.key,
    required this.country,
  });

  @override
  Widget build(BuildContext context) {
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
                  const SizedBox(height: 20),

                  Text(
                    "Capital: ${country.capital}",
                    style: const TextStyle(fontSize: 20),
                  ),
                  const SizedBox(height: 15),

                  Text(
                    "Población: ${country.poblacion} habitantes",
                    style: const TextStyle(fontSize: 20),
                  ),
                  const SizedBox(height: 15),

                  Text(
                    "Superficie: ${country.superficie} km²",
                    style: const TextStyle(fontSize: 20),
                  ),
                  const SizedBox(height: 15),

                  Text(
                    "Ranking FIFA: ${country.rankingFifa}",
                    style: const TextStyle(
                      fontSize: 20,
                    ),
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