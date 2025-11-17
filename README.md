# Smart Pet Manager

Smart Pet Manager is a Flutter application designed to demonstrate core Object-Oriented Programming concepts.  
The app presents different types of pets and allows users to explore their basic behaviors.

---

##  Project Overview

The application displays a list of pets such as **Dog**, **Cat**, and **Bird**, each represented as a class with its own properties and methods.

The UI includes:

- A scrollable list of pet cards  
- Pet details (name, age, type)  
- Actions such as making sound or friendly behavior  
- A footer showing the **total number of pets**, retrieved via a static variable

---

##  Key Features & OOP Concepts

| Feature | Description |
|--------|-------------|
| **Class Structure** | `Pet`, `Dog`, `Cat`, and `Bird` classes implemented. |
| **Object Creation** | Multiple pet objects created in the app. |
| **Constructors** | Demonstrates default and named constructors. |
| **Inheritance** | All animal classes extend the abstract `Pet` class. |
| **Abstraction** | `Pet` is an abstract class with at least one abstract method (e.g., `makeSound()`). |
| **Interface** | Includes a `Friendly` interface implemented by relevant pets. |
| **Mixin Usage** | A `Flyable` mixin is created and applied to the `Bird` class. |
| **Dart Keywords** | Uses `static`, `super`, and `this` appropriately. |

---

##  User Interface

- Card-based layout  
- Icons for pet types  
- Clean and minimal design  
- Bottom text showing total pet count

---

##  Technologies Used

- **Flutter**  
- **Dart**  
- Material Design Components  

---

##  How to Run

```bash
flutter pub get
flutter run
