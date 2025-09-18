import 'package:assinment/order.dart';

import 'report_generator.dart';

class SalesReport implements ReportGenerator {
  @override
  void generateReport(List<Order> orders) {
    int totalOrders = orders.length;
    Map<String, int> drinkCount = {};

    for (var order in orders) {
      drinkCount[order.drink.name] =
          (drinkCount[order.drink.name] ?? 0) + 1;
    }

    print("Daily Report:");
    print("Total Orders: $totalOrders");
    drinkCount.forEach((drink, count) {
      print("$drink sold: $count");
    });
  }
}