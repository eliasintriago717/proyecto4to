import 'package:flutter/material.dart';

class AppWidget extends StatefulWidget {
  const AppWidget({ Key? key }) : super(key: key);

  @override
  _AppWidgetState createState() => _AppWidgetState();
}

class _AppWidgetState extends State<AppWidget> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title:Text("operaciones")),
      body: Center(child : Text("Bienvenidos a la aplicacion de operaciones")),
      
    );
  }
}