import 'package:flutter/material.dart';
import 'package:smart_ahwa/logic/order_manager.dart';
import 'package:smart_ahwa/views/dashboard.dart';
import 'package:smart_ahwa/views/order_screan.dart';
import 'package:smart_ahwa/views/report_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: MyHomePage(),
      debugShowCheckedModeBanner: false,
      routes: {
        'home': (context) => MyHomePage(),
        '/order': (context) => OrderFormScreen(),
        '/report': (context) => ReportPage(),
        '/pendding': (context) => Pendding(),
      },
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  FinishedOrders finished = FinishedOrders();
  PendingOrders pendding = PendingOrders();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.brown,
      appBar: AppBar(
        title: Text(" Smart Ahwa ", style: TextStyle(fontSize: 30)),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 240, 183, 10),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton.icon(
              icon: Icon(Icons.add),
              label: Text('New Order'),
              onPressed: () => Navigator.pushNamed(context, '/order'),
              style: ElevatedButton.styleFrom(
                minimumSize: Size(double.infinity, 50),
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton.icon(
              icon: Icon(Icons.pending_actions),
              label: Text('Show Pending Orders'),
              onPressed: () => Navigator.pushNamed(context, '/pendding'),
              style: ElevatedButton.styleFrom(
                minimumSize: Size(double.infinity, 50),
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton.icon(
              icon: Icon(Icons.bar_chart),
              label: Text('Sales Reports'),
              onPressed: () => Navigator.pushNamed(context, '/report'),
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
