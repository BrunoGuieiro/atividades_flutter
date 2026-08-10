import 'package:flutter/material.dart';

class MenuLateral extends StatelessWidget {
  final VoidCallback onNovaAtividade;
  final VoidCallback onAtividadeAtual;
  final VoidCallback onLimparFormulario;
  final VoidCallback onSobre;

  const MenuLateral({
    super.key,
    required this.onNovaAtividade,
    required this.onAtividadeAtual,
    required this.onLimparFormulario,
    required this.onSobre,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(
              color: Color.fromARGB(255, 49, 0, 133),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.school, size: 45, color: Colors.white),
                SizedBox(height: 8),
                Text(
                  'Planejador de Evento',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'Feira escolar com apresentações, oficinas e exposições.',
                  style: TextStyle(color: Colors.white70, fontSize: 12),
                ),
              ],
            ),
          ),
          ListTile(
            leading: const Icon(
              Icons.add_circle,
              color: Color.fromARGB(255, 49, 0, 133),
            ),
            title: const Text('Nova atividade'),
            onTap: () {
              Navigator.pop(context);
              onNovaAtividade();
            },
          ),
          ListTile(
            leading: const Icon(
              Icons.event_note,
              color: Color.fromARGB(255, 49, 0, 133),
            ),
            title: const Text('Atividade atual'),
            onTap: () {
              Navigator.pop(context);
              onAtividadeAtual();
            },
          ),
          ListTile(
            leading: const Icon(
              Icons.cleaning_services,
              color: Color.fromARGB(255, 49, 0, 133),
            ),
            title: const Text('Limpar formulário'),
            onTap: () {
              Navigator.pop(context);
              onLimparFormulario();
            },
          ),
          ListTile(
            leading: const Icon(
              Icons.info_outline,
              color: Color.fromARGB(255, 49, 0, 133),
            ),
            title: const Text('Sobre o evento'),
            onTap: () {
              Navigator.pop(context);
              onSobre();
            },
          ),
        ],
      ),
    );
  }
}
