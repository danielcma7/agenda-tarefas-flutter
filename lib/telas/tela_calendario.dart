import 'package:flutter/material.dart';
import '../cores.dart';
import '../dados/memoria.dart';
import '../widgets/cabecalho_usuario.dart';
import '../widgets/calendario_mes.dart';
import 'tela_login.dart';
import 'tela_tarefas.dart';

class TelaCalendario extends StatefulWidget {
  const TelaCalendario({super.key});

  @override
  State<TelaCalendario> createState() => _TelaCalendarioState();
}

class _TelaCalendarioState extends State<TelaCalendario> {
  DateTime diaEscolhido = DateTime.now();

  void sair() {
    usuarioLogado = null;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const TelaLogin()),
    );
  }

  void abrirDia() async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => TelaTarefas(dia: diaEscolhido)),
    );
    // atualiza as marcacoes de dias com tarefa
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            CabecalhoUsuario(
              botao: IconButton(
                icon: const Icon(Icons.logout, color: neon),
                tooltip: 'Sair',
                onPressed: sair,
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'ESCOLHA O DIA',
                      style: TextStyle(
                          color: neon,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 2),
                    ),
                    const SizedBox(height: 10),
                    CalendarioMes(
                      selecionado: diaEscolhido,
                      temTarefa: temTarefaNoDia,
                      aoEscolher: (d) {
                        setState(() => diaEscolhido = d);
                      },
                    ),
                    const SizedBox(height: 14),
                    Text(
                      'Selecionado: ${formatarData(diaEscolhido)}',
                      style: const TextStyle(color: Colors.white70),
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: abrirDia,
                      child: const Text('SELECIONAR O DIA'),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
