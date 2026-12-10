import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Pagina1(),
    );
  }
}

class Pagina1 extends StatefulWidget {
  const Pagina1({super.key});

  @override
  State<Pagina1> createState() => _Pagina1State();
}

class _Pagina1State extends State<Pagina1> {
  final TextEditingController distancia = TextEditingController();
  final TextEditingController preco = TextEditingController();
  final TextEditingController consumo = TextEditingController();
  final TextEditingController velocidade = TextEditingController();

  String resultadoCusto = "";
  String resultadoTempo = "";

  void calcularCusto() {
    double? d = double.tryParse(distancia.text);
    double? p = double.tryParse(preco.text);
    double? c = double.tryParse(consumo.text);

    if (d == null || p == null || c == null ||
        d <= 0 || p <= 0 || c <= 0) {
      setState(() {
        resultadoCusto = "Ingrese valores positivos válidos";
      });
      return;
    }

    double custo = (d / c) * p;

    setState(() {
      resultadoCusto = "Custo: R\$ ${custo.toStringAsFixed(2)}";
    });
  }

  void calcularTempo() {
    double? d = double.tryParse(distancia.text);
    double? v = double.tryParse(velocidade.text);

    if (d == null || v == null || d <= 0 || v <= 0) {
      setState(() {
        resultadoTempo = "Ingrese valores positivos válidos";
      });
      return;
    }

    double tempo = d / v;

    setState(() {
      resultadoTempo = "Tempo: ${tempo.toStringAsFixed(2)} horas";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 243, 229, 33),
        title: const Text("Custo e Tempo de Viagem"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: distancia,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Distância (km)",
              ),
            ),

            TextField(
              controller: preco,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Preço do combustível (R\$/L)",
              ),
            ),

            TextField(
              controller: consumo,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Consumo (km/L)",
              ),
            ),

            TextField(
              controller: velocidade,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Velocidade média (km/h)",
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: calcularCusto,
              child: const Text("Calcular Custo"),
            ),

            Text(resultadoCusto),

            ElevatedButton(
              onPressed: calcularTempo,
              child: const Text("Calcular Tempo"),
            ),

            Text(resultadoTempo),
          ],
        ),
      ),
    );
  }
}
