import 'package:flutter/material.dart';

void main() {
  runApp(const AppBarApp());
}

class AppBarApp extends StatelessWidget {
  const AppBarApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const AppBarExample(title: 'Flutter Demo Home Page'),
    );
  }
}

class AppBarExample extends StatefulWidget {
  const AppBarExample({super.key, required this.title});
  final String title;

  @override
  State<AppBarExample> createState() => _AppBarExampleState();
}

class _AppBarExampleState extends State<AppBarExample> {
  int _selectedIndex = -1;

  final List<String> _lenguajes = [
    'SQL',
    'PL/SQL (Oracle)',
    'T-SQL (SQL Server)',
    'PL/pgSQL (PostgreSQL)',
    'MQL (MongoDB Query Language)',
    'Python',
    'Java',
    'C#',
    'R',
    'PHP',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        centerTitle: true,
        foregroundColor: Colors.white,
        title: const Text('ACTIVIDAD MOVILE A.D.S.O'),
      ),

      // 👇 Aquí agregamos el Drawer
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Text(
                'Menú de opciones',
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.image),
              title: const Text('Card con imagen, título y descripción'),
              onTap: () {
                Navigator.push(context, MaterialPageRoute<void>(
                  builder: (BuildContext context) {
                    return Scaffold(
                      appBar: AppBar(title: const Text('Página con Card')),
                      body: const Center(
                        child: CustomCard(
                          imageUrl:
                              'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl.jpg',
                          title: 'Lenguajes de Bases de Datos',
                          description:
                              'Ejemplo de una card con imagen, título y descripción en Flutter.',
                        ),
                      ),
                    );
                  },
                ));
              },
            ),
            ListTile(
              leading: const Icon(Icons.list),
              title: const Text('Lista de lenguajes'),
              onTap: () {
                Navigator.push(context, MaterialPageRoute<void>(
                  builder: (BuildContext context) {
                    return Scaffold(
                      appBar: AppBar(title: const Text('Lista de Lenguajes')),
                      body: ListView.builder(
                        itemCount: _lenguajes.length,
                        itemBuilder: (BuildContext context, int index) {
                          return ListTile(
                            leading: Icon(
                              index == _selectedIndex
                                  ? Icons.check_circle
                                  : Icons.radio_button_unchecked,
                            ),
                            title: Text(_lenguajes[index]),
                            selected: index == _selectedIndex,
                            selectedTileColor: Colors.blue.withOpacity(0.3),
                            onTap: () {
                              setState(() {
                                _selectedIndex = index;
                              });

                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                    content: Text(
                                        'Seleccionaste: ${_lenguajes[index]}')),
                              );
                            },
                          );
                        },
                      ),
                    );
                  },
                ));
              },
            ),
          ],
        ),
      ),

      body: const Center(
        child: CustomCard(
          imageUrl:
              'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl.jpg',
          title: 'Bienvenido',
          description: 'Esta es una card de ejemplo en la pantalla principal.',
        ),
      ),
    );
  }
}

/// Clase para la Card
class CustomCard extends StatelessWidget {
  final String imageUrl;
  final String title;
  final String description;

  const CustomCard({
    super.key,
    required this.imageUrl,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 6,
      color: Colors.blue.shade50,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ClipRRect(
            borderRadius:
                const BorderRadius.vertical(top: Radius.circular(15)),
            child: Image.network(imageUrl, height: 150, fit: BoxFit.cover),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
                Text(title,
                    style: const TextStyle(
                        fontSize: 20, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Text(description,
                    style:
                        const TextStyle(fontSize: 16, color: Colors.black54)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
