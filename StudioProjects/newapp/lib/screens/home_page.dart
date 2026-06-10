import 'package:flutter/material.dart';
import 'redux_page.dart';
import 'riverpod_page.dart';

import 'geoloc.dart';
import 'provider_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Dessert Home",
        ),
      ),
      body: Padding(
        padding:
        const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,
          children: [

            const Text(
              "Welcome to Dessert App",
              style: TextStyle(
                fontSize: 24,
                fontWeight:
                FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              "Explore delicious desserts and find your current location using Google Maps.",
              style: TextStyle(
                fontSize: 18,
              ),
            ),

            const SizedBox(height: 30),

            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                    const GeoLocPage(),
                  ),
                );
              },
              child: const Text(
                "Open Location",
              ),
            ),

            const SizedBox(height: 15),

            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                    const ProviderPage(),
                  ),
                );
              },
              child: const Text(
                "Provider Example",
              ),
            ),
            const SizedBox(height: 15),

            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const ReduxPage(),
                  ),
                );
              },
              child: const Text(
                "Redux Example",
              ),
            ),
            const SizedBox(height: 15),

            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                    const RiverpodPage(),
                  ),
                );
              },
              child: const Text(
                "Riverpod Example",
              ),
            ),
          ],
        ),
      ),
    );
  }
}