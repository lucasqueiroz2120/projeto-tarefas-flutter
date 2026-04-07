import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sobre o Projeto')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: const [
                    Text(
                      'Objetivo do aplicativo',
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Este aplicativo foi desenvolvido para auxiliar no controle de tarefas do usuário, permitindo cadastrar, listar, editar, filtrar e acompanhar atividades concluídas.',
                    ),
                    SizedBox(height: 20),
                    Text(
                      'Equipe de desenvolvimento',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 8),
                    Text('Aluno 1: Lucas Queiroz Balduino'),
                    Text('Aluno 2: Octavio Santos Junqueira'),
                    SizedBox(height: 20),
                    Text(
                      'Informações adicionais',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 8),
                    Text('Disciplina: Programação Mobile II'),
                    Text('Instituição: UNAERP'),
                    Text('Professor: Samuel Zanferdini Oliva'),
                    Text('Versão do aplicativo: 1.0.0'),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
