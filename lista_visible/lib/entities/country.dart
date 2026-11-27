import 'package:cloud_firestore/cloud_firestore.dart';

class Country {
  final String id;
  final String name;
  final String description;
  final String image;
  final String capital;
  final int poblacion;
  final int superficie;

  const Country({
    required this.id,
    required this.name,
    required this.description,
    required this.image,
    required this.capital,
    required this.poblacion,
    required this.superficie,
  });

  factory Country.fromFirestore(DocumentSnapshot doc) {
    final data = (doc.data() as Map?) ?? {};
    return Country(
      id: doc.id,
      name: (data['name'] ?? '') as String,
      description: (data['description'] ?? '') as String,
      image: (data['image'] ?? '') as String,
      capital: (data['capital'] ?? '') as String,
      poblacion: (data['poblacion'] as num?)?.toInt() ?? 0,
      superficie: (data['superficie'] as num?)?.toInt() ?? 0,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'description': description,
      'image': image,
      'capital': capital,
      'poblacion': poblacion,
      'superficie': superficie,
    };
  }
}
