import 'package:flutter/material.dart';
import '../cores.dart';
import '../dados/memoria.dart';

class CabecalhoUsuario extends StatelessWidget {
  final Widget botao;

  const CabecalhoUsuario({super.key, this.botao = const SizedBox()});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 20, 8, 16),
      decoration: const BoxDecoration(
        color: preto,
        border: Border(bottom: BorderSide(color: neon, width: 3)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Bem vindo, ${usuarioLogado?.nome ?? ''}!',
                  style: const TextStyle(
                      fontSize: 24, fontWeight: FontWeight.bold, color: neon),
                ),
                const SizedBox(height: 4),
                Text(
                  'MEU RA: ${usuarioLogado?.ra ?? ''}',
                  style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.white70),
                ),
              ],
            ),
          ),
          botao,
        ],
      ),
    );
  }
}
