import 'package:material_ui/material_ui.dart';
import 'package:minhas_tarefas/repositories/tarefa_repository.dart';
import 'package:uuid/uuid.dart';

import '../models/tarefa.dart';

class TarefaViewModel extends ChangeNotifier {
  final TarefaRepository _repository;

  TarefaViewModel(this._repository);

  bool carregandoTarefas = true;

  List<Tarefa> get tarefas => _repository.tarefas;

  int get tarefasCompletas => tarefas.where((tarefa) => tarefa.completa).length;

  int get tarefasPendentes => tarefas.where((task) => !task.completa).length;

  Future<void> inicializarRepositorio() async {
    await _repository.obterTarefas();
    carregandoTarefas = false;
    notifyListeners();
  }

  Future<void> adicionarTarefa(String titulo, String descricao) async {
    if (titulo.trim().isEmpty) return Future.error(Exception('Título vazio!'));
    await _repository.adicionarTarefa(
      Tarefa(id: Uuid().v4(), titulo: titulo, descricao: descricao),
    );
    notifyListeners();
  }

  Future<void> definirEstadoDaTarefa(String idTarefa, bool novoEstado) async {
    final tarefa = tarefas.firstWhere((t) => t.id == idTarefa);
    tarefa.completa = novoEstado;
    await _repository.atualizarTarefa(tarefa);
    notifyListeners();
  }

  Future<void> apagarTarefa(String id) async {
    await _repository.apagarTarefa(id);
    notifyListeners();
  }
}
