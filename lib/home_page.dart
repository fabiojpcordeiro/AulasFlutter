import 'package:aula01/widgets/app_title.dart';
import 'package:aula01/widgets/custom_button.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Atividade 02')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,

          children: [
            AppTitle(),
            CustomButton(
              text: "Pressione aqui",
              onPressed: () {
                print("O botão foi pressionado");
              },
            ),
          ],
        ),
      ),
    );
  }
}
