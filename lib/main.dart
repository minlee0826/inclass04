import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Stateful Lab',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const CounterWidget(),
    );
  }
}

class CounterWidget extends StatefulWidget {
  const CounterWidget({super.key});

  @override
  State<CounterWidget> createState() => _CounterWidgetState();
}

class _CounterWidgetState extends State<CounterWidget> {
  int _counter = 0;
  final TextEditingController _controller = TextEditingController();

  Color _getCounterColor() {
    if (_counter == 0) {
      return Colors.red;
    } else if (_counter > 50) {
      return Colors.green;
    } else {
      return Colors.black;
    }
  }

  void _showSnack(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Interactive Counter'),
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [

                // Counter Display
                Container(
                  padding: const EdgeInsets.all(20),
                  color: Colors.blue.shade100,
                  child: Text(
                    '$_counter',
                    style: TextStyle(
                      fontSize: 60,
                      fontWeight: FontWeight.bold,
                      color: _getCounterColor(),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // Slider
                Slider(
                  min: 0,
                  max: 100,
                  value: _counter.toDouble(),
                  onChanged: (value) {
                    setState(() {
                      _counter = value.toInt();
                    });
                  },
                ),

                const SizedBox(height: 20),

                // Buttons Row
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [

                    // Decrement Button
                    ElevatedButton(
                      onPressed: () {
                        setState(() {
                          if (_counter > 0) {
                            _counter--;
                          }
                        });
                      },
                      child: const Text("-"),
                    ),

                    const SizedBox(width: 10),

                    // Increment Button
                    ElevatedButton(
                      onPressed: () {
                        setState(() {
                          if (_counter < 100) {
                            _counter++;
                          }
                        });
                      },
                      child: const Text("+"),
                    ),

                    const SizedBox(width: 10),

                    // Reset Button
                    ElevatedButton(
                      onPressed: () {
                        setState(() {
                          _counter = 0;
                        });
                      },
                      child: const Text("Reset"),
                    ),
                  ],
                ),

                const SizedBox(height: 30),

                // Text Field
                TextField(
                  controller: _controller,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: "Enter number (0 - 100)",
                  ),
                ),

                const SizedBox(height: 10),

                // Set Value Button
                ElevatedButton(
                  onPressed: () {
                    final input = _controller.text.trim();
                    final parsedValue = int.tryParse(input);

                    if (parsedValue == null) {
                      _showSnack("Invalid number");
                      return;
                    }

                    if (parsedValue > 100) {
                      _showSnack("Limit Reached!");
                      return;
                    }

                    if (parsedValue < 0) {
                      _showSnack("Cannot go below 0");
                      return;
                    }

                    setState(() {
                      _counter = parsedValue;
                    });
                  },
                  child: const Text("Set Value"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
