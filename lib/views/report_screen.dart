import 'package:flutter/material.dart';
import 'package:smart_ahwa/logic/order_manager.dart';
import 'package:smart_ahwa/logic/selling_report.dart';

class ReportPage extends StatefulWidget {
  const ReportPage({super.key});

  @override
  State<ReportPage> createState() => _ReportPageState();
}

class _ReportPageState extends State<ReportPage> {
  FinishedOrders finishedOrders = FinishedOrders();

  int total = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.brown,
      appBar: AppBar(
        title: Text(" Smart Ahwa reports", style: TextStyle(fontSize: 30)),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 240, 183, 10),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton.icon(
              icon: Icon(Icons.star),
              label: Text('Top Selling'),
              onPressed: () {
                TopSelling top = TopSelling(finishedOrders);
                showDialog(
                  context: context,
                  builder: (_) => AlertDialog(
                    title: Text('Total  orders '),
                    content: Text(
                      'the  top-selling drink  is ${top.mostFrequent}',
                    ),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                minimumSize: Size(double.infinity, 50),
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton.icon(
              icon: Icon(Icons.format_list_numbered),
              label: Text('Total Orders'),
              onPressed: () {
                total = finishedOrders.finishedOrderslist.length;
                showDialog(
                  context: context,
                  builder: (_) => AlertDialog(
                    title: Text('Total  orders '),
                    content: Text('the total is $total'),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                minimumSize: Size(double.infinity, 50),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
