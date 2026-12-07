import 'package:flutter/material.dart';
import '../cores.dart';

// parte de cima das telas de login e cadastro
class CabecalhoIcone extends StatelessWidget {
  const CabecalhoIcone({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 170,
      color: neon,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            color: Colors.black,
            child: const Icon(Icons.checklist, size: 46, color: neon),
          ),
          const SizedBox(height: 10),
          const Text(
            'MINHAS TAREFAS',
            style: TextStyle(
              color: Colors.black,
              fontSize: 18,
              fontWeight: FontWeight.w900,
              letterSpacing: 3,
            ),
          ),
        ],
      ),
    );
  }
}
