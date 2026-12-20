import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class Forside extends StatelessWidget {
  final VoidCallback onStart;

  const Forside({super.key, required this.onStart});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Fliseberegner'),
        backgroundColor: Colors.orange,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Velkommen til Fliseberegner',
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 30),

            const Text(
              'Her kan du beregne antallet af fliser '
              'og chaussésten til dit belægningsprojekt.\n\n'
              'Indtast dine mål og vælg dit mønster.',
              style: TextStyle(fontSize: 18),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 40),

            ElevatedButton(
              onPressed: () {
                debugPrint('START-KNAPPEN ER TRYKKET');
                onStart();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                foregroundColor: Colors.white,
                textStyle: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              child: const Text('Start beregning'),
            ),
            const SizedBox(height: 20),

            SizedBox(
              width: 190,
              height: 45,
              child: ElevatedButton(
                onPressed: () {
                  SystemNavigator.pop();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey[700],
                  foregroundColor: Colors.white,
                  textStyle: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                child: const Text('Slut beregning'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
