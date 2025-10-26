import 'package:flutter/material.dart';
import 'item.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _nombreController = TextEditingController();
  final _descripcionController = TextEditingController();
  final List<Item> _items = []; // Lista de registros

  // Método para agregar un nuevo item a la lista
  void _agregarItem() {
    if (_nombreController.text.isNotEmpty && _descripcionController.text.isNotEmpty) {
      setState(() {
        _items.add(Item(
          nombre: _nombreController.text,
          descripcion: _descripcionController.text,
        ));
        _nombreController.clear();
        _descripcionController.clear();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Registro de Items')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Formulario
            TextField(
              controller: _nombreController,
              decoration: const InputDecoration(labelText: 'Nombre'),
            ), // TextField
            TextField(
              controller: _descripcionController,
              decoration: const InputDecoration(labelText: 'Descripción'),
            ), // TextField
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: _agregarItem,
              child: const Text('Guardar'),
            ), // ElevatedButton
            const SizedBox(height: 20),
            // Lista dinámica
            Expanded(
              child: ListView.builder(
                itemCount: _items.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    leading: const Icon(Icons.check_circle_outline),
                    title: Text(_items[index].nombre),
                    subtitle: Text(_items[index].descripcion),
                  ); // ListTile
                },
              ), // ListView.builder
            ), // Expanded
          ],
        ), // Column
      ), // Padding
    ); // Scaffold
  }
}