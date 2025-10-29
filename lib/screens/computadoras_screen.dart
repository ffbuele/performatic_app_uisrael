import 'package:flutter/material.dart';
import 'package:performatic_app/database/computadoras_dao.dart';
import 'package:performatic_app/models/computadoras_model.dart';

class ComputadorasScreen extends StatefulWidget {
  const ComputadorasScreen({super.key});

  @override
  State<ComputadorasScreen> createState() => _ComputadorasScreenState();
}

class _ComputadorasScreenState extends State<ComputadorasScreen> {
  final dao = ComputadorasDao();

  final tipoCtrl = TextEditingController();
  final marcaCtrl = TextEditingController();
  final cpuCtrl = TextEditingController();
  final ramCtrl = TextEditingController();
  final hddCtrl = TextEditingController();

  List<ComputadoraModel> computadoras = [];
  ComputadoraModel? _computadoraEditando;

  @override
  void initState() {
    super.initState();
    _loadComputadoras();
  }

  Future<void> _loadComputadoras() async {
    final data = await dao.readAll();
    setState(() => computadoras = data);
  }

  Future<void> _addOrUpdateComputadora() async {
    if (tipoCtrl.text.isEmpty || marcaCtrl.text.isEmpty) return;

    if (_computadoraEditando == null) {
      final compu = ComputadoraModel(
        tipo: tipoCtrl.text,
        marca: marcaCtrl.text,
        cpu: cpuCtrl.text,
        ram: ramCtrl.text,
        hdd: hddCtrl.text,
      );

      final id = await dao.insert(compu);
      setState(() => computadoras.add(compu.copyWith(id: id)));
    } else {
      final compuActualizada = _computadoraEditando!.copyWith(
        tipo: tipoCtrl.text,
        marca: marcaCtrl.text,
        cpu: cpuCtrl.text,
        ram: ramCtrl.text,
        hdd: hddCtrl.text,
      );

      await dao.update(compuActualizada);

      setState(() {
        final index = computadoras.indexWhere(
          (e) => e.id == compuActualizada.id,
        );
        computadoras[index] = compuActualizada;
        _computadoraEditando = null;
      });
    }

    _clearFields();
  }

  Future<void> _deleteComputadora(ComputadoraModel compu) async {
    await dao.delete(compu);
    setState(() => computadoras.removeWhere((e) => e.id == compu.id));
  }

  void _editarComputadora(ComputadoraModel compu) {
    setState(() {
      _computadoraEditando = compu;
      tipoCtrl.text = compu.tipo;
      marcaCtrl.text = compu.marca;
      cpuCtrl.text = compu.cpu;
      ramCtrl.text = compu.ram;
      hddCtrl.text = compu.hdd;
    });
  }

  void _clearFields() {
    tipoCtrl.clear();
    marcaCtrl.clear();
    cpuCtrl.clear();
    ramCtrl.clear();
    hddCtrl.clear();
  }

  @override
  void dispose() {
    tipoCtrl.dispose();
    marcaCtrl.dispose();
    cpuCtrl.dispose();
    ramCtrl.dispose();
    hddCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isEditando = _computadoraEditando != null;

    return Scaffold(
      appBar: AppBar(title: const Text('Gestión de Computadoras')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            children: [
              _inputField(tipoCtrl, 'Tipo'),
              _inputField(marcaCtrl, 'Marca'),
              _inputField(cpuCtrl, 'CPU'),
              _inputField(ramCtrl, 'RAM'),
              _inputField(hddCtrl, 'HDD'),

              const SizedBox(height: 10),
              ElevatedButton.icon(
                onPressed: _addOrUpdateComputadora,
                icon: Icon(isEditando ? Icons.save : Icons.add),
                label: Text(
                  isEditando ? "Actualizar Computadora" : "Agregar Computadora",
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: isEditando
                      ? Colors.orange
                      : Colors.blue.shade400,
                ),
              ),

              if (isEditando)
                TextButton.icon(
                  onPressed: () {
                    setState(() => _computadoraEditando = null);
                    _clearFields();
                  },
                  icon: const Icon(Icons.cancel),
                  label: const Text("Cancelar edición"),
                ),

              // Enlistar computadoras
              const Divider(height: 20),
              ListView.builder(
                primary: false,
                shrinkWrap: true,
                itemCount: computadoras.length,
                itemBuilder: (context, index) {
                  final compu = computadoras[index];
                  return ListTile(
                    title: Text('${compu.marca} (${compu.tipo})'),
                    subtitle: Text(
                      'CPU: ${compu.cpu} | RAM: ${compu.ram} | HDD: ${compu.hdd}',
                    ),
                    trailing: Wrap(
                      spacing: 4,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit, color: Colors.orange),
                          onPressed: () => _editarComputadora(compu),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () => _deleteComputadora(compu),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _inputField(TextEditingController ctrl, String label) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: TextField(
        controller: ctrl,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
      ),
    );
  }
}
