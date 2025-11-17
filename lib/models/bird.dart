import 'pet.dart';
import '../interfaces/friendly.dart';
import '../mixins/flyable.dart';

class Bird extends Pet with Flyable implements Friendly {
  Bird(String name, int age) : super(name, age);

  @override
  String getInfo() => "Bird: $name";

  @override
  String makeSound() => "Chirp Chirp!";

  @override
  String beFriendly() => "Sings.";
}
