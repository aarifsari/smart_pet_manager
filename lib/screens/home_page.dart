import 'package:flutter/material.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart'; // eklendi
import '../models/pet.dart';
import '../models/dog.dart';
import '../models/cat.dart';
import '../models/bird.dart';
import '../interfaces/friendly.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Pet> pets = [Dog("Buddy", 3), Cat("Mia", 2), Bird("Tweety", 1)];

    return Scaffold(
      appBar: AppBar(title: const Text("Smart Pet Manager")),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        itemCount: pets.length,
        itemBuilder: (context, index) {
          final Pet pet = pets[index];
          return Card(
            elevation: 2.5,
            margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: ListTile(
              leading: _buildIcon(pet),
              title: Text(
                pet.getInfo(),
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              subtitle: Text(pet.makeSound()),
              onTap: () {
                final msg = _interactionMessage(pet);
                if (msg.isEmpty) return;
                ScaffoldMessenger.of(context)
                  ..hideCurrentSnackBar()
                  ..showSnackBar(SnackBar(content: Text(msg)));
              },
            ),
          );
        },
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.fromLTRB(16, 10, 16, 20),
        child: Text(
          "Total Pets: ${Pet.totalPets}",
          style: const TextStyle(fontSize: 16),
        ),
      ),
    );
  }

  Widget _buildIcon(Pet pet) {
    IconData icon;
    if (pet is Dog) {
      icon = Icons.pets;
    } else if (pet is Cat) {
      icon = MdiIcons.cat;
    } else {
      icon = MdiIcons.bird;
    }
    return CircleAvatar(
      backgroundColor: Colors.grey.shade200,
      child: Icon(icon, color: Colors.black87),
    );
  }

  String _interactionMessage(Pet pet) {
    final parts = <String>[];
    if (pet is Friendly) {
      parts.add((pet as Friendly).beFriendly());
    }
    if (pet is Bird) {
      parts.add(pet.fly());
    }
    return parts.join(' ');
  }
}
