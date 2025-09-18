import 'package:smart_ahwa/logic/order_manager.dart';

abstract class Reports {
  final FinishedOrders finishedOrders;
  Reports(this.finishedOrders);
  void report();
}

class TotalSellingReport extends Reports {
  TotalSellingReport(super.finishedOrders);

  @override
  void report() {
    print(
      "Total servied orders is ${finishedOrders.finishedOrderslist.length}",
    );
  }
}

class TopSelling extends Reports {
  String mostFrequent = '';
  int maxCount = 0;
  Map<String, int> frequency = {};
  List finishedList = [];
  TopSelling(super.finishedOrders) {
    finishedList = finishedOrders.finishedOrderslist;
  }

  @override
  void report() {
    for (var item in finishedList) {
      String drink = item.drinkType;
      frequency[drink] = (frequency[drink] ?? 0) + 1;
    }
    frequency.forEach((drink, count) {
      if (count > maxCount) {
        mostFrequent = drink;
        maxCount = count;
      }
    });

    print(" The most frequent Drink is : $mostFrequent  $maxCount times !");
  }
}
