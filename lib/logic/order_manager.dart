import 'package:smart_ahwa/logic/order.dart';

abstract class OrderManager {
  void getOrder(Order order);
}

class PendingOrders extends OrderManager {
  List<Order> pendingOrderslist = [];

  void addOrder(Order order) {
    pendingOrderslist.add(order);
    print("pending Orders added");
  }

  @override
  void getOrder(Order order) {
    print("the next order is ${pendingOrderslist[0]}");
  }
}

class FinishedOrders extends OrderManager {
  List<Order> finishedOrderslist = [];

  void addOrder(Order order) {
    finishedOrderslist.add(order);
    print("finished order added");
  }

  @override
  void getOrder(Order order) {
    print(
      "the last order is ${finishedOrderslist[finishedOrderslist.length - 1]}",
    );
  }
}
