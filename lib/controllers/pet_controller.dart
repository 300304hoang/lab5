import '../models/pet.dart';

class PetController {
  final List<Pet> _pets = [
    // DOGS
    Pet(
      id: '1',
      name: 'Buddy',
      type: 'Dog',
      breed: 'Golden Retriever',
      age: 2,
      price: 1200,
      imageUrl:
      'https://images.unsplash.com/photo-1552053831-71594a27632d',
      description: 'Friendly and energetic dog.',
    ),

    Pet(
      id: '2',
      name: 'Max',
      type: 'Dog',
      breed: 'Husky',
      age: 3,
      price: 1500,
      imageUrl:
      'https://images.unsplash.com/photo-1517849845537-4d257902454a',
      description: 'Strong and intelligent husky.',
    ),

    // CATS
    Pet(
      id: '3',
      name: 'Luna',
      type: 'Cat',
      breed: 'British Shorthair',
      age: 1,
      price: 900,
      imageUrl:
      'https://images.unsplash.com/photo-1519052537078-e6302a4968d4',
      description: 'Cute and calm cat.',
    ),

    Pet(
      id: '4',
      name: 'Milo',
      type: 'Cat',
      breed: 'Persian Cat',
      age: 2,
      price: 1100,
      imageUrl:
      'https://images.unsplash.com/photo-1574158622682-e40e69881006',
      description: 'Beautiful Persian cat.',
    ),
  ];

  List<Pet> get dogs =>
      _pets.where((pet) => pet.type == 'Dog').toList();

  List<Pet> get cats =>
      _pets.where((pet) => pet.type == 'Cat').toList();
}