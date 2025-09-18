import 'package:flutter/material.dart';
import 'package:smart_ahwa/logic/order.dart';

class OrderFormScreen extends StatefulWidget {
  @override
  _OrderFormScreenState createState() => _OrderFormScreenState();
}

class _OrderFormScreenState extends State<OrderFormScreen> {
  final _formKey = GlobalKey<FormState>();
  String customerName = '';
  String selectedDrink = '';
  Map<String, bool> extras = {'suger': false, 'milk': false, 'ment': false};

  List<String> drinks = ['tea', ' Turkish coffee', 'Hibiscus tea'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.brown,
      appBar: AppBar(
        title: Text('Drink order'),
        centerTitle: true,
        backgroundColor: Colors.amber,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                decoration: InputDecoration(
                  labelText: 'Custmor name',
                  fillColor: Colors.white,
                  filled: true,
                ),
                validator: (value) =>
                    value!.isEmpty ? 'please enter name' : null,
                onSaved: (value) => customerName = value!, //
              ),

              SizedBox(height: 20),

              DropdownButtonFormField<String>(
                decoration: InputDecoration(
                  fillColor: Colors.white,
                  filled: true,
                  labelText: 'Select your favorite Drink',
                ),
                items: drinks
                    .map(
                      (drink) =>
                          DropdownMenuItem(value: drink, child: Text(drink)),
                    )
                    .toList(),
                onChanged: (value) => selectedDrink = value!, //
                validator: (value) =>
                    value == null ? 'Select your favorite Drink' : null,
              ),

              SizedBox(height: 20),

              Text(
                'Extras',
                style: TextStyle(fontSize: 16, color: Colors.white),
              ),
              ...extras.keys.map((extra) {
                return CheckboxListTile(
                  title: Text(extra, style: TextStyle(color: Colors.white)),
                  value: extras[extra],
                  onChanged: (value) {
                    setState(() {
                      extras[extra] = value!;
                    });
                  },
                );
              }).toList(),

              SizedBox(height: 30),

              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    _formKey.currentState!.save();

                    List<String> selectedExtras = extras.entries
                        .where((entry) => entry.value)
                        .map((entry) => entry.key)
                        .toList();
                    if (selectedExtras.isEmpty) {
                      Order newOrder = NormalOrder(customerName, selectedDrink);
                      print("normal order created ");
                    } else {
                      Order newOrder = SpecialOrder(
                        customerName,
                        selectedDrink,
                        selectedExtras,
                      );
                      print("special order created ");
                    }
                    showDialog(
                      context: context,
                      builder: (_) => AlertDialog(
                        title: Text('  order sent'),
                        content: Text(
                          'name: $customerName\n'
                          'drink: $selectedDrink\n'
                          'extra: ${selectedExtras.join(", ")}',
                        ),
                      ),
                    );
                  }
                },
                child: Text('order'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
