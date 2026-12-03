import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/tarefa.dart';

class TarefaRepository {
  final List<Tarefa> _tarefas = [];

  static const String _storageKey = 'minhas_tarefas';

  final SharedPreferencesAsync _preferences = SharedPreferencesAsync();

  List<Tarefa> get tarefas {
    return List.unmodifiable(_tarefas);
  }

  // Obter tarefas do local storage.
  Future<List<Tarefa>> obterTarefas() async {
    final String? data = await _preferences.getString(_storageKey);

    if (data == null) return tarefas;

    final List<dynamic> decoded = jsonDecode(data);

    _tarefas
      ..clear()
      ..addAll(decoded.map((item) => Tarefa.fromJson(item)));

    return tarefas;
  }

  // Salvar tarefas no local storage.
  Future<void> salvarTarefas() async {
    final String data = jsonEncode(
      tarefas.map((tarefa) => tarefa.toJson()).toList(),
    );

    await _preferences.setString(_storageKey, data);
  }

  // Adicionar uma tarefa.
  Future<void> adicionarTarefa(Tarefa tarefa) async {
    _tarefas.add(tarefa);
    await salvarTarefas();
  }

  // Apagar uma tarefa.
  Future<void> apagarTarefa(String idTarefa) async {
    _tarefas.removeWhere((tarefa) => tarefa.id == idTarefa);
    await salvarTarefas();
  }

  // Atualizar uma tarefa.
  Future<void> atualizarTarefa(Tarefa tarefaAtualizada) async {
    final indice = _tarefas.indexWhere(
      (tarefa) => tarefa.id == tarefaAtualizada.id,
    );

    if (indice != -1) {
      _tarefas[indice] = tarefaAtualizada;
      await salvarTarefas();
    }
  }

  // Carrega as tarefas recuperadas para a lista interna.
  Future<void> carregarTarefas() async {
    final tarefasSalvas = await obterTarefas();
    _tarefas
      ..clear()
      ..addAll(tarefasSalvas);
  }
}
