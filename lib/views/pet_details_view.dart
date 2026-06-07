import 'package:flutter/material.dart';
import '../models/pet.dart';

class PetDetailsView extends StatelessWidget {
  const PetDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    final Pet pet =
    ModalRoute.of(context)!.settings.arguments
    as Pet;

    return Scaffold(
      appBar: AppBar(
        title: Text(pet.name),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),

          child: Column(
            crossAxisAlignment:
            CrossAxisAlignment.start,

            children: [
              ClipRRect(
                borderRadius:
                BorderRadius.circular(16),

                child: Image.network(
                  pet.imageUrl,
                  height: 250,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),

              const SizedBox(height: 20),

              Text(
                pet.name,
                style: const TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              Text(
                pet.breed,
                style: const TextStyle(
                  fontSize: 22,
                ),
              ),

              const SizedBox(height: 10),

              Text(
                'Age: ${pet.age} years',
                style: const TextStyle(
                  fontSize: 18,
                ),
              ),

              const SizedBox(height: 10),

              Text(
                '\$${pet.price}',
                style: const TextStyle(
                  fontSize: 28,
                  color: Colors.orange,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              Text(
                pet.description,
                style: const TextStyle(
                  fontSize: 18,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}