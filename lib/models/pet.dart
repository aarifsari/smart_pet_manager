abstract class Pet {
  static int totalPets = 0;

  final String name;
  final int age;

  Pet(this.name, this.age) {
    totalPets++;
  }

  String getInfo();
  String makeSound();
}
