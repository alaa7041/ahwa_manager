This design applies SOLID principles to ensure modularity and flexibility.

* Single Responsibility Principle:
   - Order handles order details, AhwaManager manages operations, and SalesReport generates reports.

* Dependency Inversion Principle:
   - is applied by injecting a ReportGenerator into AhwaManager, allowing us to swap report implementations (e.g., daily, weekly) without modifying core logic.

* Interface Segregation Principle:
    - is reflected in the Drink abstraction, where each drink type implements only what it needs, ensuring extensibility without bloating the interface

* OOP concepts in this design:
    - Encapsulation is used in Order class, hiding internal state (isCompleted) behind a method.
    - Inheritance and polymorphism are applied in drink types (Shai, TurkishCoffee, HibiscusTea), allowing new drinks to be added without changing existing code.

