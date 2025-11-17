import 'pet.dart';
import '../interfaces/friendly.dart';

class Dog extends Pet implements Friendly {
  Dog(String name, int age) : super(name, age);

  @override
  String getInfo() => "Dog: $name";

  @override
  String makeSound() => "Woof Woof!";

  @override
  String beFriendly() => "Wags tail.";
}
