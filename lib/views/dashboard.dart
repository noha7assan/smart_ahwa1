import 'package:flutter/material.dart';
import 'package:smart_ahwa/logic/order_manager.dart';

class Pendding extends StatefulWidget {
  const Pendding({super.key});

  @override
  State<Pendding> createState() => _PenddingState();
}

class _PenddingState extends State<Pendding> {
  FinishedOrders finished = FinishedOrders();
  PendingOrders pendding = PendingOrders();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.brown,
      appBar: AppBar(
        title: Text('Dashboard'),
        centerTitle: true,
        backgroundColor: Colors.amber,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(
              "The finished orders  ${finished.finishedOrderslist.toString()}",
              style: TextStyle(fontSize: 20, color: Colors.white),
            ),
            SizedBox(height: 50),
            Text(
              "The pendding orders  ${pendding.pendingOrderslist.toString()}",
              style: TextStyle(fontSize: 20, color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}
