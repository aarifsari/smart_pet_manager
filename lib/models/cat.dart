import 'pet.dart';
import '../interfaces/friendly.dart';

class Cat extends Pet implements Friendly {
  Cat(String name, int age) : super(name, age);

  @override
  String getInfo() => "Cat: $name";

  @override
  String makeSound() => "Meow!";

  @override
  String beFriendly() => "Purrs.";
}
