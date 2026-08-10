import 'package:flutter/material.dart';

class TelaResumo extends StatelessWidget {
  final String nome;
  final String responsavel;
  final String local;
  final String? tipo;
  final int duracao;
  final int participantes;
  final bool projetor;
  final bool computadores;
  final bool sistemaDeSom;
  final bool internet;
  final bool mesas;
  final int etapasConcluidas;

  const TelaResumo({
    super.key,
    required this.nome,
    required this.responsavel,
    required this.local,
    required this.tipo,
    required this.duracao,
    required this.participantes,
    required this.projetor,
    required this.computadores,
    required this.sistemaDeSom,
    required this.internet,
    required this.mesas,
    required this.etapasConcluidas,
  });

  String get classificacao {
    if (participantes <= 20) {
      return 'Atividade pequena';
    }

    if (participantes <= 50) {
      return 'Atividade média';
    }

    return 'Atividade grande';
  }

  String get duracaoFormatada {
    int horas = duracao ~/ 60;
    int minutos = duracao % 60;

    if (horas == 0) {
      return '$duracao minutos';
    }

    if (minutos == 0) {
      return horas == 1 ? '1 hora' : '$horas horas';
    }

    String parteHora = horas == 1 ? '1 hora' : '$horas horas';
    return '$parteHora e $minutos minutos';
  }

  int get quantidadeRecursos {
    int total = 0;

    if (projetor) {
      total++;
    }

    if (computadores) {
      total++;
    }

    if (sistemaDeSom) {
      total++;
    }

    if (internet) {
      total++;
    }

    if (mesas) {
      total++;
    }

    return total;
  }

  List<String> get alertas {
    final lista = <String>[];

    if (tipo == 'Competição' && duracao < 60) {
      lista.add(
        'Competição com duração curta. Considere pelo menos 60 minutos.',
      );
    }

    if (computadores && participantes > 30) {
      lista.add('Verifique se o laboratório possui computadores suficientes.');
    }

    if (tipo == 'Apresentação cultural' && !sistemaDeSom) {
      lista.add('Apresentação cultural sem sistema de som.');
    }

    if (participantes > 50 && !mesas) {
      lista.add('Atividade grande sem mesas adicionais.');
    }

    return lista;
  }

  bool get estaPronta {
    return alertas.isEmpty;
  }

  int get porcentagem {
    return ((etapasConcluidas / 7) * 100).round();
  }

  Widget linhaTabela(String label, String valor) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 130,
            child: Text(
              label,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.grey,
              ),
            ),
          ),
          Expanded(
            child: Text(valor, textAlign: TextAlign.right),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final corSituacao = estaPronta ? Colors.green : Colors.orange;
    final textoSituacao = estaPronta ? 'Pronta para cadastro' : 'Requer atenção';

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text('Resumo e análise'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 500),
              curve: Curves.easeInOut,
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: corSituacao.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: corSituacao, width: 2),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        estaPronta
                            ? Icons.check_circle
                            : Icons.warning_amber,
                        color: corSituacao,
                        size: 36,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          textoSituacao,
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: corSituacao,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    estaPronta
                        ? 'Todas as informações obrigatórias estão corretas.'
                        : 'A atividade pode ser cadastrada, mas existem alertas que devem ser verificados.',
                    style: const TextStyle(fontSize: 14),
                  ),
                  if (!estaPronta) ...[
                    const SizedBox(height: 10),
                    for (final alerta in alertas)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 6),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.info_outline,
                              size: 18,
                              color: Colors.orange,
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                alerta,
                                style: const TextStyle(fontSize: 13),
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Barra de preparação',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            Text(
              '$etapasConcluidas de 7 etapas concluídas ($porcentagem%)',
              style: const TextStyle(fontSize: 14, color: Colors.grey),
            ),
            const SizedBox(height: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: LinearProgressIndicator(
                value: etapasConcluidas / 7,
                minHeight: 14,
                backgroundColor: Colors.grey.shade300,
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Tabela de informações',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    linhaTabela('Atividade', nome),
                    const Divider(height: 1),
                    linhaTabela('Responsável', responsavel),
                    const Divider(height: 1),
                    linhaTabela('Tipo', tipo ?? '-'),
                    const Divider(height: 1),
                    linhaTabela('Duração', duracaoFormatada),
                    const Divider(height: 1),
                    linhaTabela('Capacidade', '$participantes participantes'),
                    const Divider(height: 1),
                    linhaTabela('Classificação', classificacao),
                    const Divider(height: 1),
                    linhaTabela('Recursos ativos', '$quantidadeRecursos'),
                    const Divider(height: 1),
                    linhaTabela('Situação', textoSituacao),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
