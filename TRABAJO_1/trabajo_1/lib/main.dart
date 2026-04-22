import 'package:flutter/material.dart';

void main() {
  runApp(MyApp()); // 1. Punto de entrada
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // 2. Construye el árbol de widgets
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SafeArea(
        child: Scaffold(
          drawer: Drawer(
            backgroundColor: Colors.white,
            child: Column(
              children: [
                ListTile(
                  title: Text('Inicio'),
                  subtitle: Text('Inicio de la aplicación'),
                  leading: Icon(Icons.home),
                ),
                ListTile(
                  title: Text('Productos'),
                  subtitle: Text('Conoce nuestros productos'),
                  leading: Icon(Icons.production_quantity_limits),
                  onTap: () {
                    print('Todos los productos');
                  },
                ),
                ListTile(
                  title: Text('Contactanos'),
                  textColor: Colors.white,
                  tileColor: Colors.black,
                  subtitle: Text('PQRS'),
                  leading: Icon(Icons.import_contacts),
                ),
                ListTile(
                  title: Text('Ubicanos'),
                  tileColor: Colors.blue,
                  subtitle: Text('Encuentra nuestros almacenes'),
                  leading: Icon(Icons.add_location),
                  onLongPress: () {
                    print('HELLO');
                  },
                ),
              ],
              
            ),
          ),
          
          appBar: AppBar(
            actions: [
              IconButton(onPressed: () => {}, icon: Icon(Icons.add_alert)),
              IconButton(onPressed: () => {}, icon: Icon(Icons.content_paste_search_rounded))
            ],
          ),
        ),
      ),
    );
  }
}