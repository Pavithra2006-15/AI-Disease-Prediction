import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/counter_provider.dart';

class ProviderPage extends StatelessWidget {
  const ProviderPage({super.key});

  @override
  Widget build(BuildContext context) {
    final counter =
    Provider.of<CounterProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Provider Example",
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment:
          MainAxisAlignment.center,
          children: [

            const Text(
              "Counter Value",
              style: TextStyle(
                fontSize: 22,
              ),
            ),

            const SizedBox(height: 20),

            Text(
              counter.count.toString(),
              style: const TextStyle(
                fontSize: 40,
                fontWeight:
                FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),

            Row(
              mainAxisAlignment:
              MainAxisAlignment.center,
              children: [

                ElevatedButton(
                  onPressed:
                  counter.decrement,
                  child: const Icon(
                    Icons.remove,
                  ),
                ),

                const SizedBox(width: 20),

                ElevatedButton(
                  onPressed:
                  counter.increment,
                  child: const Icon(
                    Icons.add,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed:
              counter.reset,
              child: const Text(
                "Reset",
              ),
            ),
          ],
        ),
      ),
    );
  }
}