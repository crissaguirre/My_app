import 'package:flutter/material.dart';
import 'cesar_personalizado.dart';

void main() {
  runApp(
    const MaterialApp(debugShowCheckedModeBanner: false, home: CesarPage()),
  );
}

class CesarPage extends StatefulWidget {
  const CesarPage({super.key});

  @override
  State<CesarPage> createState() => _CesarPageState();
}

class _CesarPageState extends State<CesarPage> {
  final TextEditingController _controller = TextEditingController();

  String resultado = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Cifrado César")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                labelText: "Ingrese un texto",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                setState(() {
                  resultado = CesarPersonalizado.cifrar(_controller.text);
                });
              },
              child: const Text("Cifrar"),
            ),

            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: () {
                setState(() {
                  resultado = CesarPersonalizado.descifrar(_controller.text);
                });
              },
              child: const Text("Descifrar"),
            ),

            const SizedBox(height: 20),

            Text(
              "Resultado:",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            Text(resultado, style: const TextStyle(fontSize: 20)),
          ],
        ),
      ),
    );
  }
}
