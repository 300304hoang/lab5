import 'package:flutter/material.dart';
import '../controllers/pet_controller.dart';
import '../models/pet.dart';
import '../widgets/pet_card.dart';

class PetListView extends StatelessWidget {
  PetListView({super.key});

  final PetController controller = PetController();

  Widget buildPetList(
      BuildContext context,
      List<Pet> pets,
      ) {
    return ListView.builder(
      itemCount: pets.length,

      itemBuilder: (context, index) {
        final pet = pets[index];

        return PetCard(
          pet: pet,

          onTap: () {
            Navigator.pushNamed(
              context,
              '/details',
              arguments: pet,
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,

      child: Column(
        children: [
          Container(
            color: Colors.orange,

            child: const TabBar(
              labelColor: Colors.white,

              tabs: [
                Tab(
                  icon: Icon(Icons.pets),
                  text: 'Dogs',
                ),

                Tab(
                  icon: Icon(Icons.catching_pokemon),
                  text: 'Cats',
                ),
              ],
            ),
          ),

          Expanded(
            child: TabBarView(
              children: [
                buildPetList(
                  context,
                  controller.dogs,
                ),

                buildPetList(
                  context,
                  controller.cats,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}