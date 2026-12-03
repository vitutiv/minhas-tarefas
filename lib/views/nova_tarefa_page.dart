import 'package:material_ui/material_ui.dart';

import '../view_models/tarefa_view_model.dart';

class NovaTarefaPage extends StatefulWidget {
  const NovaTarefaPage({super.key, required this.viewModel});

  final TarefaViewModel viewModel;

  @override
  State<NovaTarefaPage> createState() => _NovaTarefaPageState();
}

class _NovaTarefaPageState extends State<NovaTarefaPage> {
  final tituloController = TextEditingController();
  final descricaoController = TextEditingController();

  @override
  void dispose() {
    tituloController.dispose();
    descricaoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Nova tarefa'),
        actions: [
          IconButton(
            icon: Icon(Icons.save),
            onPressed: () {
              if (tituloController.text.trim().isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Por favor preencha o título!')),
                );
              } else {
                widget.viewModel.adicionarTarefa(
                  tituloController.text,
                  descricaoController.text,
                );

                Navigator.pop(context);
              }
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            TextField(
              controller: tituloController,
              decoration: InputDecoration(hint: Text('Título')),
            ),
            TextField(
              controller: descricaoController,
              maxLines: 5,
              decoration: InputDecoration(hint: Text('Descrição')),
            ),
          ],
        ),
      ),
    );
  }
}
