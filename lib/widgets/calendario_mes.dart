import 'package:flutter/material.dart';
import '../cores.dart';

const meses = [
  'Janeiro', 'Fevereiro', 'Março', 'Abril', 'Maio', 'Junho',
  'Julho', 'Agosto', 'Setembro', 'Outubro', 'Novembro', 'Dezembro'
];
const diasSemana = ['D', 'S', 'T', 'Q', 'Q', 'S', 'S'];

// calendario feito na mao pra ficar em portugues e com o visual do app
class CalendarioMes extends StatefulWidget {
  final DateTime selecionado;
  final ValueChanged<DateTime> aoEscolher;
  final bool Function(DateTime dia) temTarefa;

  const CalendarioMes({
    super.key,
    required this.selecionado,
    required this.aoEscolher,
    required this.temTarefa,
  });

  @override
  State<CalendarioMes> createState() => _CalendarioMesState();
}

class _CalendarioMesState extends State<CalendarioMes> {
  late DateTime mes;

  @override
  void initState() {
    super.initState();
    mes = DateTime(widget.selecionado.year, widget.selecionado.month);
  }

  void mudarMes(int qtd) {
    setState(() => mes = DateTime(mes.year, mes.month + qtd));
  }

  bool mesmoDia(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  Widget celulaDia(DateTime dia) {
    bool selecionado = mesmoDia(dia, widget.selecionado);
    bool hoje = mesmoDia(dia, DateTime.now());

    return GestureDetector(
      onTap: () => widget.aoEscolher(dia),
      child: Container(
        margin: const EdgeInsets.all(2),
        decoration: BoxDecoration(
          color: selecionado ? neon : campo,
          border: hoje && !selecionado
              ? Border.all(color: neon, width: 1.5)
              : null,
        ),
        child: Stack(
          children: [
            Center(
              child: Text(
                '${dia.day}',
                style: TextStyle(
                  color: selecionado ? Colors.black : Colors.white,
                  fontWeight: selecionado ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ),
            // quadradinho mostra que tem tarefa nesse dia
            if (widget.temTarefa(dia))
              Positioned(
                right: 3,
                bottom: 3,
                child: Container(
                  width: 5,
                  height: 5,
                  color: selecionado ? Colors.black : neon,
                ),
              ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    int diasNoMes = DateTime(mes.year, mes.month + 1, 0).day;
    // weekday vai de 1 (segunda) a 7 (domingo), o calendario comeca no domingo
    int vazios = DateTime(mes.year, mes.month, 1).weekday % 7;

    List<Widget> celulas = [];
    for (var d in diasSemana) {
      celulas.add(Center(
        child: Text(d,
            style: const TextStyle(color: cinza, fontWeight: FontWeight.bold)),
      ));
    }
    for (int i = 0; i < vazios; i++) {
      celulas.add(const SizedBox());
    }
    for (int d = 1; d <= diasNoMes; d++) {
      celulas.add(celulaDia(DateTime(mes.year, mes.month, d)));
    }

    return Container(
      color: painel,
      padding: const EdgeInsets.all(10),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              IconButton(
                icon: const Icon(Icons.chevron_left, color: neon),
                onPressed: () => mudarMes(-1),
              ),
              Expanded(
                child: Text(
                  '${meses[mes.month - 1]} ${mes.year}'.toUpperCase(),
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.chevron_right, color: neon),
                onPressed: () => mudarMes(1),
              ),
            ],
          ),
          GridView.count(
            crossAxisCount: 7,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            children: celulas,
          ),
        ],
      ),
    );
  }
}
