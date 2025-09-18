import 'Tturkish_coffee.dart';
import 'hibiscus_tea.dart';
import 'order.dart';
import 'report_generator.dart';
import 'sales_report.dart';
import 'shai.dart';

class AhwaManager {
  final List<Order> _orders = [];
  final ReportGenerator reportGenerator;

  AhwaManager(this.reportGenerator);

  void addOrder(Order order) => _orders.add(order);

  void completeOrder(int index) {
    _orders[index].markCompleted();
  }

  void showPendingOrders() {
    for (var order in _orders.where((o) => !o.isCompleted)) {
      print("Pending: ${order.customerName} - ${order.drink.name}");
    }
  }

  void generateDailyReport() {
    reportGenerator.generateReport(_orders);
  }
}

void main() {
  final manager = AhwaManager(SalesReport());

  manager.addOrder(Order(
    customerName: "Sahar",
    drink: Shai(),
    instructions: "Extra mint, ya rais",
  ));

  manager.addOrder(Order(
    customerName: "Mona",
    drink: TurkishCoffee(),
  ));

  manager.addOrder(Order(
    customerName: "Alaa",
    drink: HibiscusTea(),
  ));

  manager.showPendingOrders();

  manager.completeOrder(0);

  print("\nAfter completing Sahar's order:");
  manager.showPendingOrders();

  print("\n--- Daily Report ---");
  manager.generateDailyReport();
}
