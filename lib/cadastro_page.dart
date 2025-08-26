import 'package:flutter/material.dart';

class CadastroPage extends StatefulWidget {
  const CadastroPage({super.key});

  @override
  State<CadastroPage> createState() => _CadastroPageState();
}

class _CadastroPageState extends State<CadastroPage> {
  final _formKey = GlobalKey<FormState>();
  String nome = '';
  String email = '';
  String senha = '';

  void _mostrarDados() {
    print("Dados Cadastrados");
    print("Nome: $nome");
    print("Email: $email");
    print("Senha: $senha");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Cadastro de usuario")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                decoration: const InputDecoration(labelText: 'Nome'),
                onSaved: (value) => nome = value ?? "",
                validator: (value) => value!.isEmpty ? "Digite seu nome" : null,
              ),

              const SizedBox(height: 16), //Gap entre os campos do form

              TextFormField(
                decoration: InputDecoration(labelText: 'Email'),
                onSaved: (value) => email = value ?? "",
                validator: (value) =>
                    value!.contains('@') ? null : "Digite um email válido",
              ),

              const SizedBox(height: 16), //Gap entre os campos do form

              TextFormField(
                obscureText: true,
                decoration: InputDecoration(labelText: 'Senha'),
                onSaved: (value) => senha = value ?? "",
                validator: (value) =>
                    value!.length < 6 ? 'Mínimo de 6 caracteres' : null,
              ),

              const SizedBox(height: 20), //Gap entre os campos do form

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(12),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 40,
                    vertical: 12,
                  ),
                ),
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    _formKey.currentState!.save();
                    _mostrarDados();
                  }
                },
                child: const Text("Cadastrar", style: TextStyle(fontSize: 18)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
