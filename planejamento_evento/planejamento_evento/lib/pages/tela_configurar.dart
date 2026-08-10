import 'package:flutter/material.dart';

import '../widgets/menu_lateral.dart';
import 'tela_resumo.dart';

class TelaConfigurar extends StatefulWidget {
  const TelaConfigurar({super.key});

  @override
  State<TelaConfigurar> createState() {
    return _TelaConfigurarState();
  }
}

class _TelaConfigurarState extends State<TelaConfigurar> {
  final TextEditingController controladorNome = TextEditingController();
  final TextEditingController controladorResponsavel = TextEditingController();
  final TextEditingController controladorLocal = TextEditingController();

  final List<String> tipos = [
    'Oficina',
    'Palestra',
    'Exposição',
    'Competição',
    'Apresentação cultural',
  ];

  String? tipoSelecionado;
  int duracao = 45;
  int participantes = 20;
  bool projetor = false;
  bool computadores = false;
  bool sistemaDeSom = false;
  bool internet = false;
  bool mesas = false;
  bool recursosAnalisados = false;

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

  int get etapasConcluidas {
    int contador = 0;

    if (controladorNome.text.trim().isNotEmpty) {
      contador++;
    }

    if (controladorResponsavel.text.trim().isNotEmpty) {
      contador++;
    }

    if (controladorLocal.text.trim().isNotEmpty) {
      contador++;
    }

    if (tipoSelecionado != null) {
      contador++;
    }

    if (duracao >= 15 && duracao <= 180) {
      contador++;
    }

    if (participantes >= 5 && participantes <= 100) {
      contador++;
    }

    if (recursosAnalisados) {
      contador++;
    }

    return contador;
  }

  List<String> get alertas {
    final lista = <String>[];

    if (tipoSelecionado == 'Competição' && duracao < 60) {
      lista.add(
        'Competição com duração curta. Considere pelo menos 60 minutos.',
      );
    }

    if (computadores && participantes > 30) {
      lista.add('Verifique se o laboratório possui computadores suficientes.');
    }

    if (tipoSelecionado == 'Apresentação cultural' && !sistemaDeSom) {
      lista.add('Apresentação cultural sem sistema de som.');
    }

    if (participantes > 50 && !mesas) {
      lista.add('Atividade grande sem mesas adicionais.');
    }

    return lista;
  }

  Color get corTipo {
    if (tipoSelecionado == 'Oficina') {
      return Colors.indigo;
    }

    if (tipoSelecionado == 'Palestra') {
      return Colors.deepPurple;
    }

    if (tipoSelecionado == 'Exposição') {
      return Colors.teal;
    }

    if (tipoSelecionado == 'Competição') {
      return Colors.orange;
    }

    if (tipoSelecionado == 'Apresentação cultural') {
      return Colors.pink;
    }

    return Colors.blueGrey;
  }

  IconData get iconeTipo {
    if (tipoSelecionado == 'Oficina') {
      return Icons.handyman;
    }

    if (tipoSelecionado == 'Palestra') {
      return Icons.mic;
    }

    if (tipoSelecionado == 'Exposição') {
      return Icons.palette;
    }

    if (tipoSelecionado == 'Competição') {
      return Icons.emoji_events;
    }

    if (tipoSelecionado == 'Apresentação cultural') {
      return Icons.music_note;
    }

    return Icons.event;
  }

  double get bordaTipo {
    if (tipoSelecionado == 'Oficina') {
      return 8;
    }

    if (tipoSelecionado == 'Palestra') {
      return 24;
    }

    if (tipoSelecionado == 'Exposição') {
      return 16;
    }

    if (tipoSelecionado == 'Competição') {
      return 4;
    }

    if (tipoSelecionado == 'Apresentação cultural') {
      return 36;
    }

    return 12;
  }

  String get mensagemTipo {
    if (tipoSelecionado == 'Oficina') {
      return 'Oficina com atividades práticas para os participantes.';
    }

    if (tipoSelecionado == 'Palestra') {
      return 'Palestra expositiva com apresentação de conteúdo.';
    }

    if (tipoSelecionado == 'Exposição') {
      return 'Exposição com materiais para visualização.';
    }

    if (tipoSelecionado == 'Competição') {
      return 'Competição entre equipes com premiação.';
    }

    if (tipoSelecionado == 'Apresentação cultural') {
      return 'Apresentação artística e cultural para o público.';
    }

    return 'Selecione um tipo de atividade para começar.';
  }

  Widget linhaPreview(IconData icone, String texto) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        children: [
          Icon(icone, size: 18, color: Colors.grey.shade700),
          const SizedBox(width: 8),
          Expanded(
            child: Text(texto, style: const TextStyle(fontSize: 14)),
          ),
        ],
      ),
    );
  }

  Widget linhaCapacidade(String faixa, String nome, bool ativo) {
    return ListTile(
      leading: Icon(
        Icons.people,
        color: ativo ? Colors.green : Colors.grey,
      ),
      title: Text('$faixa participantes'),
      subtitle: Text(nome),
      trailing: ativo
          ? const Icon(Icons.check_circle, color: Colors.green)
          : null,
    );
  }

  void novaAtividade() {
    setState(() {
      controladorNome.clear();
      controladorResponsavel.clear();
      controladorLocal.clear();
      tipoSelecionado = null;
      duracao = 45;
      participantes = 20;
      projetor = false;
      computadores = false;
      sistemaDeSom = false;
      internet = false;
      mesas = false;
      recursosAnalisados = false;
    });
  }

  void limparFormulario() {
    novaAtividade();
  }

  void atividadeAtual() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => TelaResumo(
          nome: controladorNome.text.trim(),
          responsavel: controladorResponsavel.text.trim(),
          local: controladorLocal.text.trim(),
          tipo: tipoSelecionado,
          duracao: duracao,
          participantes: participantes,
          projetor: projetor,
          computadores: computadores,
          sistemaDeSom: sistemaDeSom,
          internet: internet,
          mesas: mesas,
          etapasConcluidas: etapasConcluidas,
        ),
      ),
    );
  }

  void sobreEvento() {
    showDialog<void>(
      context: context,
      builder: (context) {
        return AlertDialog(
          icon: const Icon(Icons.school, size: 40),
          title: const Text('Sobre o evento'),
          content: const Text(
            'Feira escolar com apresentações, oficinas e exposições. '
            'Planeje as atividades da feira preenchendo o formulário '
            'e verifique os alertas de preparação.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Fechar'),
            ),
          ],
        );
      },
    );
  }

  void analisar() {
    final faltando = <String>[];

    if (controladorNome.text.trim().isEmpty) {
      faltando.add('o nome da atividade');
    }

    if (controladorResponsavel.text.trim().isEmpty) {
      faltando.add('o nome do responsável');
    }

    if (controladorLocal.text.trim().isEmpty) {
      faltando.add('a sala ou local');
    }

    if (tipoSelecionado == null) {
      faltando.add('o tipo de atividade');
    }

    if (participantes < 5 || participantes > 100) {
      faltando.add('a quantidade de participantes');
    }

    if (faltando.isNotEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Cadastro incompleto. Falta informar ${faltando.join(', ')}.',
          ),
          duration: const Duration(seconds: 4),
          action: SnackBarAction(
            label: 'Fechar',
            onPressed: () {},
          ),
        ),
      );
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => TelaResumo(
          nome: controladorNome.text.trim(),
          responsavel: controladorResponsavel.text.trim(),
          local: controladorLocal.text.trim(),
          tipo: tipoSelecionado,
          duracao: duracao,
          participantes: participantes,
          projetor: projetor,
          computadores: computadores,
          sistemaDeSom: sistemaDeSom,
          internet: internet,
          mesas: mesas,
          etapasConcluidas: etapasConcluidas,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text('Configuração da atividade'),
        centerTitle: true,
      ),
      drawer: MenuLateral(
        onNovaAtividade: novaAtividade,
        onAtividadeAtual: atividadeAtual,
        onLimparFormulario: limparFormulario,
        onSobre: sobreEvento,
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
                color: corTipo.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(bordaTipo),
                border: Border.all(color: corTipo, width: 2),
                boxShadow: [
                  BoxShadow(
                    color: corTipo.withValues(alpha: 0.25),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(iconeTipo, size: 40, color: corTipo),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              controladorNome.text.isEmpty
                                  ? 'Atividade sem nome'
                                  : controladorNome.text,
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              tipoSelecionado ?? 'Nenhum tipo selecionado',
                              style: TextStyle(
                                fontSize: 14,
                                color: corTipo,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    mensagemTipo,
                    style: const TextStyle(fontSize: 14, color: Colors.black87),
                  ),
                  const SizedBox(height: 12),
                  const Divider(),
                  const SizedBox(height: 8),
                  linhaPreview(Icons.schedule, 'Duração: $duracaoFormatada'),
                  linhaPreview(
                    Icons.group,
                    '$participantes participantes ($classificacao)',
                  ),
                  linhaPreview(
                    Icons.inventory_2,
                    '$quantidadeRecursos recursos ativos',
                  ),
                  if (alertas.isNotEmpty) ...[
                    const SizedBox(height: 10),
                    const Divider(),
                    const SizedBox(height: 8),
                    for (final alerta in alertas)
                      Container(
                        margin: const EdgeInsets.only(bottom: 6),
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.orange.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.orange),
                        ),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.warning_amber,
                              color: Colors.orange,
                              size: 18,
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
              'Informações iniciais',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: controladorNome,
              decoration: const InputDecoration(
                labelText: 'Nome da atividade',
                prefixIcon: Icon(Icons.label),
                border: OutlineInputBorder(),
              ),
              onChanged: (valor) {
                setState(() {});
              },
            ),
            const SizedBox(height: 12),
            TextField(
              controller: controladorResponsavel,
              decoration: const InputDecoration(
                labelText: 'Nome do responsável',
                prefixIcon: Icon(Icons.person),
                border: OutlineInputBorder(),
              ),
              onChanged: (valor) {
                setState(() {});
              },
            ),
            const SizedBox(height: 12),
            TextField(
              controller: controladorLocal,
              decoration: const InputDecoration(
                labelText: 'Sala ou local',
                prefixIcon: Icon(Icons.room),
                border: OutlineInputBorder(),
              ),
              onChanged: (valor) {
                setState(() {});
              },
            ),
            const SizedBox(height: 24),
            const Text(
              'Tipo de atividade',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: tipos.map((tipo) {
                return ChoiceChip(
                  label: Text(tipo),
                  selected: tipoSelecionado == tipo,
                  onSelected: (selecionado) {
                    if (selecionado) {
                      setState(() {
                        tipoSelecionado = tipo;

                        if (tipo == 'Palestra' && !projetor) {
                          projetor = true;
                          recursosAnalisados = true;
                        }
                      });
                    }
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: 24),
            const Text(
              'Duração da atividade',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Text(
              duracaoFormatada,
              style: const TextStyle(fontSize: 14, color: Colors.grey),
            ),
            Slider(
              value: duracao.toDouble(),
              min: 15,
              max: 180,
              divisions: 33,
              label: duracaoFormatada,
              onChanged: (novoValor) {
                setState(() {
                  duracao = novoValor.round();
                });
              },
            ),
            const SizedBox(height: 20),
            const Text(
              'Recursos necessários',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Card(
              clipBehavior: Clip.antiAlias,
              child: ExpansionTile(
                leading: const Icon(Icons.settings),
                title: const Text('Recursos'),
                subtitle: const Text('Abra para ativar os recursos'),
                children: [
                  SwitchListTile(
                    title: const Text('Projetor'),
                    secondary: const Icon(Icons.videocam),
                    value: projetor,
                    onChanged: (valor) {
                      setState(() {
                        projetor = valor;
                        recursosAnalisados = true;
                      });
                    },
                  ),
                  const Divider(height: 1),
                  SwitchListTile(
                    title: const Text('Computadores'),
                    secondary: const Icon(Icons.computer),
                    value: computadores,
                    onChanged: (valor) {
                      setState(() {
                        computadores = valor;
                        recursosAnalisados = true;
                      });
                    },
                  ),
                  const Divider(height: 1),
                  SwitchListTile(
                    title: const Text('Sistema de som'),
                    subtitle: tipoSelecionado == 'Apresentação cultural'
                        ? const Text('Recomendado para este tipo')
                        : null,
                    secondary: const Icon(Icons.volume_up),
                    value: sistemaDeSom,
                    onChanged: (valor) {
                      setState(() {
                        sistemaDeSom = valor;
                        recursosAnalisados = true;
                      });
                    },
                  ),
                  const Divider(height: 1),
                  SwitchListTile(
                    title: const Text('Acesso à internet'),
                    secondary: const Icon(Icons.wifi),
                    value: internet,
                    onChanged: (valor) {
                      setState(() {
                        internet = valor;
                        recursosAnalisados = true;
                      });
                    },
                  ),
                  const Divider(height: 1),
                  SwitchListTile(
                    title: const Text('Mesas adicionais'),
                    secondary: const Icon(Icons.table_restaurant),
                    value: mesas,
                    onChanged: (valor) {
                      setState(() {
                        mesas = valor;
                        recursosAnalisados = true;
                      });
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Capacidade máxima',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Text(
              'Classificação: $classificacao',
              style: const TextStyle(fontSize: 14, color: Colors.grey),
            ),
            Slider(
              value: participantes.toDouble(),
              min: 5,
              max: 100,
              divisions: 19,
              label: '$participantes participantes ($classificacao)',
              onChanged: (novoValor) {
                setState(() {
                  participantes = novoValor.round();
                });
              },
            ),
            const SizedBox(height: 10),
            Card(
              child: Column(
                children: [
                  linhaCapacidade(
                    '5 a 20',
                    'Atividade pequena',
                    participantes <= 20,
                  ),
                  const Divider(height: 1),
                  linhaCapacidade(
                    '21 a 50',
                    'Atividade média',
                    participantes > 20 && participantes <= 50,
                  ),
                  const Divider(height: 1),
                  linhaCapacidade(
                    '51 a 100',
                    'Atividade grande',
                    participantes > 50,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: analisar,
        icon: const Icon(Icons.analytics),
        label: Text('Analisar - $etapasConcluidas de 7'),
      ),
    );
  }
}
