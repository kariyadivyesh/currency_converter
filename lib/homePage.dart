import 'package:flutter/material.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  String fromCurrency = 'INR';
  String toCurrency = 'USD';
  List<String> currencies = ['INR', 'USD', 'YEN', 'EURO'];
  double result = 0.0;
  var amountController = TextEditingController();

  void convertCurrency() {
    double amount = double.tryParse(amountController.text) ?? 0.0;

    if (amount <= 0) {
      setState(() {
        result = 0.0;
      });
      return;
    }

    if (fromCurrency == toCurrency) {
      result = amount;
    } else if (fromCurrency == 'INR' && toCurrency == 'USD') {
      result = amount * 0.0121;
    } else if (fromCurrency == 'INR' && toCurrency == 'YEN') {
      result = amount * 1.75;
    } else if (fromCurrency == 'INR' && toCurrency == 'EURO') {
      result = amount * 0.011;
    } else if (fromCurrency == 'USD' && toCurrency == 'INR') {
      result = amount * 82.64;
    } else if (fromCurrency == 'USD' && toCurrency == 'YEN') {
      result = amount * 144.88;
    } else if (fromCurrency == 'USD' && toCurrency == 'EURO') {
      result = amount * 0.91;
    } else if (fromCurrency == 'YEN' && toCurrency == 'INR') {
      result = amount * 0.57;
    } else if (fromCurrency == 'YEN' && toCurrency == 'USD') {
      result = amount * 0.0069;
    } else if (fromCurrency == 'YEN' && toCurrency == 'EURO') {
      result = amount * 0.0063;
    } else if (fromCurrency == 'EURO' && toCurrency == 'INR') {
      result = amount * 89.23;
    } else if (fromCurrency == 'EURO' && toCurrency == 'USD') {
      result = amount * 1.10;
    } else if (fromCurrency == 'EURO' && toCurrency == 'YEN') {
      result = amount * 158.47;
    }

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.amber,
        title: Text('Currency Converter',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
            )),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('From', style: TextStyle(fontSize: 24)),
              Column(
                children: [
                  RadioListTile(
                    title: Text('INR'),
                    value: 'INR',
                    groupValue: fromCurrency,
                    onChanged: (value) {
                      setState(() {
                        fromCurrency = value!;
                      });
                    },
                  ),
                  RadioListTile(
                    title: Text('USD'),
                    value: 'USD',
                    groupValue: fromCurrency,
                    onChanged: (value) {
                      setState(() {
                        fromCurrency = value!;
                      });
                    },
                  ),
                  RadioListTile(
                    title: Text('YEN'),
                    value: 'YEN',
                    groupValue: fromCurrency,
                    onChanged: (value) {
                      setState(() {
                        fromCurrency = value!;
                      });
                    },
                  ),
                  RadioListTile(
                    title: Text('EURO'),
                    value: 'EURO',
                    groupValue: fromCurrency,
                    onChanged: (value) {
                      setState(() {
                        fromCurrency = value!;
                      });
                    },
                  ),
                ],
              ),
              SizedBox(height: 10),
              Text('To', style: TextStyle(fontSize: 24)),
              Column(
                children: [
                  RadioListTile(
                    title: Text('INR'),
                    value: 'INR',
                    groupValue: toCurrency,
                    onChanged: (value) {
                      setState(() {
                        toCurrency = value!;
                      });
                    },
                  ),
                  RadioListTile(
                    title: Text('USD'),
                    value: 'USD',
                    groupValue: toCurrency,
                    onChanged: (value) {
                      setState(() {
                        toCurrency = value!;
                      });
                    },
                  ),
                  RadioListTile(
                    title: Text('YEN'),
                    value: 'YEN',
                    groupValue: toCurrency,
                    onChanged: (value) {
                      setState(() {
                        toCurrency = value!;
                      });
                    },
                  ),
                  RadioListTile(
                    title: Text('EURO'),
                    value: 'EURO',
                    groupValue: toCurrency,
                    onChanged: (value) {
                      setState(() {
                        toCurrency = value!;
                      });
                    },
                  ),
                ],
              ),
              SizedBox(height: 10),
              Text('Amount', style: TextStyle(fontSize: 24)),
              TextField(
                controller: amountController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                    hintText: 'Enter amount', border: OutlineInputBorder()),
              ),
              SizedBox(height: 20),
              Center(
                child: ElevatedButton(
                  onPressed: convertCurrency,
                  style:
                      ElevatedButton.styleFrom(backgroundColor: Colors.amber),
                  child: Text('Convert',
                      style: TextStyle(fontSize: 20, color: Colors.black)),
                ),
              ),
              SizedBox(height: 30),
              Text('Result: ${result.toStringAsFixed(2)}',
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
            ],
          ),
        ),
      ),
    );
  }
}
