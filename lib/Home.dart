import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:providernotifierapp/CounterProvider.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    final counter = Provider.of<Counterprovider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text('Provider'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            // Row for buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () {
                    Navigator.pushNamed(context, '/product');
                    
                  },
                  child: const Text('Product List'),
                ),
                ElevatedButton(
                  onPressed: () {
                   Navigator.pushNamed(context, '/cart');
                  },
                  child: const Text('Cart List'),
                ),
              ],
            ),
            const SizedBox(height: 20), // Spacer
            Center(
              child: Text(
                'Count: ${counter.count}',
                style: const TextStyle(fontSize: 30),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            onPressed: counter.increment,
            child: const Icon(Icons.add),
          ),
          const SizedBox(width: 10),
          FloatingActionButton(
            onPressed: counter.decrement,
            child: const Icon(Icons.remove),
          ),
        ],
      ),
    );
  }
}