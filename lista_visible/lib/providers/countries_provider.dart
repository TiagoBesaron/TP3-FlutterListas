import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../entities/country.dart';

class CountriesNotifier extends Notifier<List<Country>> {
  @override
  List<Country> build() {
    return [
      Country(
        id: 1,
        name: "Argentina",
        description: "País ubicado en el extremo sur de América del Sur.",
        image: "https://flagcdn.com/w320/ar.png",
        capital: "Buenos Aires",
        poblacion: 47000000,
        superficie: 2780400,
      ),
      Country(
        id: 2,
        name: "Brasil",
        description: "Es el país más grande de América del Sur.",
        image: "https://flagcdn.com/w320/br.png",
        capital: "Brasilia",
        poblacion: 212000000,
        superficie: 8515767,
      ),
      Country(
        id: 3,
        name: "Chile",
        description:
            "País largo y angosto ubicado sobre la costa del Pacífico.",
        image: "https://flagcdn.com/w320/cl.png",
        capital: "Santiago",
        poblacion: 19600000,
        superficie: 756102,
      ),
      Country(
        id: 4,
        name: "Uruguay",
        description: "País ubicado entre Argentina y Brasil.",
        image: "https://flagcdn.com/w320/uy.png",
        capital: "Montevideo",
        poblacion: 3500000,
        superficie: 176215,
      ),
      Country(
        id: 5,
        name: "Paraguay",
        description:
            "País de América del Sur que no posee salida al mar.",
        image: "https://flagcdn.com/w320/py.png",
        capital: "Asunción",
        poblacion: 6800000,
        superficie: 406752,
      ),
      Country(
        id: 6,
        name: "Bolivia",
        description: "País sudamericano sin salida al mar.",
        image: "https://flagcdn.com/w320/bo.png",
        capital: "La Paz",
        poblacion: 12400000,
        superficie: 1098581,
      ),
      Country(
        id: 7,
        name: "Perú",
        description:
            "País ubicado en la costa occidental de América del Sur.",
        image: "https://flagcdn.com/w320/pe.png",
        capital: "Lima",
        poblacion: 34000000,
        superficie: 1285216,
      ),
      Country(
        id: 8,
        name: "Ecuador",
        description: "País ubicado sobre la línea del Ecuador.",
        image: "https://flagcdn.com/w320/ec.png",
        capital: "Quito",
        poblacion: 18000000,
        superficie: 256370,
      ),
      Country(
        id: 9,
        name: "Colombia",
        description:
            "País ubicado en el extremo norte de América del Sur.",
        image: "https://flagcdn.com/w320/co.png",
        capital: "Bogotá",
        poblacion: 53000000,
        superficie: 1141748,
      ),
      Country(
        id: 10,
        name: "Venezuela",
        description: "País ubicado al norte de América del Sur.",
        image: "https://flagcdn.com/w320/ve.png",
        capital: "Caracas",
        poblacion: 28000000,
        superficie: 916445,
      ),
      Country(
        id: 11,
        name: "Guyana",
        description:
            "País ubicado en la costa norte de América del Sur.",
        image: "https://flagcdn.com/w320/gy.png",
        capital: "Georgetown",
        poblacion: 820000,
        superficie: 214969,
      ),
      Country(
        id: 12,
        name: "Surinam",
        description:
            "País ubicado en la costa noreste de América del Sur.",
        image: "https://flagcdn.com/w320/sr.png",
        capital: "Paramaribo",
        poblacion: 630000,
        superficie: 163820,
      ),
    ];
  }

  // ALTA
  void agregarPais(Country country) {
    state = [...state, country];
  }

  // BAJA
  void eliminarPais(int id) {
    state = state
        .where((country) => country.id != id)
        .toList();
  }

  // MODIFICACIÓN
  void modificarPais(Country country) {
    state = [
      for (final actual in state)
        if (actual.id == country.id)
          country
        else
          actual,
    ];
  }

  // Obtener un ID nuevo
  int obtenerNuevoId() {
    if (state.isEmpty) {
      return 1;
    }

    return state
            .map((country) => country.id)
            .reduce((a, b) => a > b ? a : b) +
        1;
  }
}

// Provider compatible con Riverpod 3
final countriesProvider =
    NotifierProvider<CountriesNotifier, List<Country>>(
  CountriesNotifier.new,
);