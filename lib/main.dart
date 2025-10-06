import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text("Examen U1")),
        body: const MyHomePage(),
      ),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final TextEditingController _nombre = TextEditingController();
  final TextEditingController _matricula = TextEditingController();
  String nombre = "";
  String matricula = "";
  List<String> lista = [];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextField(
            controller: _nombre,
            decoration: const InputDecoration(
              labelText: "Ingresa tu nombre",
              border: OutlineInputBorder(),
            ),
            onChanged: (valor){
              nombre = valor;
            },
          ),
          const SizedBox(height: 10),
          TextField(
            controller: _matricula,
            decoration: const InputDecoration(
              labelText: "Ingresa tu matrícula",
              border: OutlineInputBorder(),
            ),
            onChanged: (valor) {
              matricula = valor;
            },
          ),
          const SizedBox(height: 10),
          ElevatedButton(
            onPressed: () {
              if (nombre.isNotEmpty && matricula.isNotEmpty) {
                setState(() {
                  lista.add("$nombre - $matricula");
                  nombre = "";
                  matricula = "";
                  _nombre.clear();
                  _matricula.clear();
                });
              }
            },
            child: const Text("Agregar"),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: ListView.builder(
              itemCount: lista.length,
              itemBuilder: (context, index) {
                return Text(lista[index]);
              },
            ),
          ),
        ],
      ),
    );
  }
}
