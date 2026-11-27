import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../entities/country.dart';

final firestoreProvider = Provider<FirebaseFirestore>((ref) {
  return FirebaseFirestore.instance;
});

// Listado en tiempo real desde Cloud Firestore
final countriesProvider = StreamProvider<List<Country>>((ref) {
  final firestore = ref.watch(firestoreProvider);

  return firestore
      .collection('countries')
      .orderBy('name')
      .snapshots()
      .map(
        (snapshot) => snapshot.docs
            .map((doc) => Country.fromFirestore(doc))
            .toList(),
      );
});

class CountriesController extends Notifier<bool> {
  @override
  bool build() => false; // true = guardando/eliminando

  CollectionReference get _collection =>
      ref.read(firestoreProvider).collection('countries');

  // ALTA
  Future<void> agregarPais({
    required String name,
    required String description,
    required String image,
    required String capital,
    required int poblacion,
    required int superficie,
  }) async {
    state = true;
    try {
      await _collection.add({
        'name': name,
        'description': description,
        'image': image,
        'capital': capital,
        'poblacion': poblacion,
        'superficie': superficie,
      });
    } finally {
      state = false;
    }
  }

  // MODIFICACIÓN
  Future<void> modificarPais(Country country) async {
    state = true;
    try {
      await _collection.doc(country.id).update(country.toMap());
    } finally {
      state = false;
    }
  }

  // BAJA
  Future<void> eliminarPais(String id) async {
    state = true;
    try {
      await _collection.doc(id).delete();
    } finally {
      state = false;
    }
  }
}

final countriesControllerProvider =
    NotifierProvider<CountriesController, bool>(
  CountriesController.new,
);