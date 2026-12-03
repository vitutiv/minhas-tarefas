import 'package:material_ui/material_ui.dart';
import 'package:minhas_tarefas/repositories/cachorro_repository.dart';
import 'package:minhas_tarefas/view_models/tarefa_view_model.dart';

class ImagemCachorro extends StatelessWidget {
  final TarefaViewModel viewModel;

  const ImagemCachorro({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<String>(
      future: viewModel.buscarImagemDeCachorro(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const CircularProgressIndicator();
        }

        if (snapshot.hasError) {
          return Text(snapshot.error!.toString());
        }

        if (snapshot.hasData) {
          return Image.network(
            snapshot.data!,
            width: 250,
            height: 200,
            fit: BoxFit.contain,
          );
        }

        return const SizedBox.shrink();
      },
    );
  }
}
