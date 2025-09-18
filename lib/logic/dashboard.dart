import 'package:smart_ahwa/logic/order_manager.dart';

class OrderDashboard {
  final FinishedOrders finhished;
  final PendingOrders pendding;
  OrderDashboard(this.finhished, this.pendding);

  void showFinished() {
    for (var order in finhished.finishedOrderslist) {
      print("finished orders : ${order.custmorName} ,${order.orderType}");
    }
  }

  void showPendding() {
    for (var order in pendding.pendingOrderslist) {
      print("Pindding orders : ${order.custmorName} ,${order.orderType}");
    }
  }
}
