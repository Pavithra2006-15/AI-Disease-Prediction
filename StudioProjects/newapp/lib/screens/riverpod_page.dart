import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final counterProvider =
StateProvider<int>((ref) => 0);

class RiverpodPage extends ConsumerWidget {
  const RiverpodPage({super.key});

  @override
  Widget build(
      BuildContext context,
      WidgetRef ref,
      ) {
    final counter =
    ref.watch(counterProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Riverpod Example",
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment:
          MainAxisAlignment.center,
          children: [

            const Icon(
              Icons.water_drop,
              size: 80,
              color: Colors.cyan,
            ),

            const SizedBox(height: 20),

            const Text(
              "Riverpod Counter",
              style: TextStyle(
                fontSize: 24,
                fontWeight:
                FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            Text(
              "$counter",
              style: const TextStyle(
                fontSize: 50,
                fontWeight:
                FontWeight.bold,
                color: Colors.cyan,
              ),
            ),

            const SizedBox(height: 30),

            Row(
              mainAxisAlignment:
              MainAxisAlignment.center,
              children: [

                ElevatedButton(
                  onPressed: () {
                    ref
                        .read(
                      counterProvider
                          .notifier,
                    )
                        .state--;
                  },
                  child: const Icon(
                    Icons.remove,
                  ),
                ),

                const SizedBox(width: 20),

                ElevatedButton(
                  onPressed: () {
                    ref
                        .read(
                      counterProvider
                          .notifier,
                    )
                        .state++;
                  },
                  child: const Icon(
                    Icons.add,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                ref
                    .read(
                  counterProvider
                      .notifier,
                )
                    .state = 0;
              },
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