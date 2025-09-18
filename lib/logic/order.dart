abstract class Order {
  String custmorName = "";
  String orderType = "";
  bool isFinished = false;
  Order(this.custmorName, this.orderType);
}

class SpecialOrder extends Order {
  List<String> specialAdds = [];
  SpecialOrder(super.custmorName, super.orderType, this.specialAdds);
}

class NormalOrder extends Order {
  NormalOrder(super.custmorName, super.orderType);
}
