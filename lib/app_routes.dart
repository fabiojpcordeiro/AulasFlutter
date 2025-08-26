import 'package:aula01/cadastro_page.dart';
import 'package:aula01/detalhe_maquina.dart';
import 'package:aula01/detalhe_page.dart';
import 'package:aula01/home_page.dart';
import 'package:aula01/listagem_de_maquinas.dart';
import 'package:flutter/material.dart';

class AppRoutes {
  static const home = '/';
  static const detalhes = '/detalhes';
  static const cadastro = '/cadastro';
  static const detalheMaquina = '/detalhemaquina';
  static const listagemDeMaquinas = '/listagem_de_maquinas';

  static Map<String, WidgetBuilder> routes = {
    home: (context) => HomePage(),
    detalhes: (context) => DetalhePage(),
    cadastro: (context) => CadastroPage(),
    detalheMaquina: (context) => DetalheMaquina(),
    listagemDeMaquinas: (context) => ListagemDeMaquinas(),
  };
}
