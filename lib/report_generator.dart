
// 3. Single Responsibility & Dependency Inversion
import 'order.dart';

abstract class ReportGenerator {
  void generateReport(List<Order> orders);
}
