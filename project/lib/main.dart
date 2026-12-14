import 'package:flutter/material.dart';
import 'package:factory_app/tip_calculator.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tip Calculator',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.teal,
      ),
      home: const TipScreen(),
    );
  }
}

class TipScreen extends StatefulWidget {
  const TipScreen({super.key});

  @override
  State<TipScreen> createState() => _TipScreenState();
}

class _TipScreenState extends State<TipScreen> {
  String _billText = '';
  String _peopleText = '';
  double _tipPercent = 15.0;

  @override
  Widget build(BuildContext context) {
    final result = calculateTip(
      billText: _billText,
      peopleText: _peopleText,
      tipPercent: _tipPercent,
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Tip Calculator'),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextField(
                key: const Key('billField'),
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(
                  labelText: 'Bill amount',
                  border: OutlineInputBorder(),
                ),
                onChanged: (value) {
                  setState(() {
                    _billText = value;
                  });
                },
              ),
              const SizedBox(height: 16),
              TextField(
                key: const Key('peopleField'),
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Number of people',
                  border: OutlineInputBorder(),
                ),
                onChanged: (value) {
                  setState(() {
                    _peopleText = value;
                  });
                },
              ),
              const SizedBox(height: 16),
              DropdownButton<double>(
                key: const Key('tipDropdown'),
                isExpanded: true,
                value: _tipPercent,
                items: tipOptions
                    .map(
                      (option) => DropdownMenuItem<double>(
                        value: option,
                        child: Text('${option.toStringAsFixed(0)}%'),
                      ),
                    )
                    .toList(),
                onChanged: (value) {
                  if (value == null) {
                    return;
                  }
                  setState(() {
                    _tipPercent = value;
                  });
                },
              ),
              const SizedBox(height: 24),
              Text(
                key: const Key('tipAmountText'),
                'Tip: ${formatMoney(result.tip)}',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 8),
              Text(
                key: const Key('totalText'),
                'Total: ${formatMoney(result.total)}',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 8),
              Text(
                key: const Key('perPersonText'),
                'Per person: ${formatMoney(result.perPerson)}',
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
