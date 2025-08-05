import 'package:aula01/home_page.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: "Atividade 02", home: HomePage());
  }
}


//Deletei aquele resto de código do projeto padrão
//do Flutter já que nao era mais util.


