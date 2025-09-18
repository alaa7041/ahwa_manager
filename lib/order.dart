// Order encapsulates customer + drink
import 'drink.dart';

class Order {
  final String customerName;
  final Drink drink;
  final String instructions;
  bool isCompleted = false;

  Order({
    required this.customerName,
    required this.drink,
    this.instructions = '',
  });

  void markCompleted() {
    isCompleted = true;
  }
}