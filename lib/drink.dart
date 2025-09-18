// 1. Abstraction & Interface Segregation
abstract class Drink {
  String name;
  Drink(this.name);
  double get price;
}