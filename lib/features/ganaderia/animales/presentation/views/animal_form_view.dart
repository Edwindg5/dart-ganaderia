//features/ganaderia/animales/presentation/views/animal_form_view.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../domain/entities/animal_entity.dart';
import '../viewmodels/animales_viewmodel.dart';
import '../../../../../core/widgets/custom_button.dart';

/// Formulario para agregar o editar un animal
class AnimalFormView extends StatefulWidget {
  final AnimalEntity? animal;

  const AnimalFormView({super.key, this.animal});

  @override
  State<AnimalFormView> createState() => _AnimalFormViewState();
}

class _AnimalFormViewState extends State<AnimalFormView> {
  final _formKey = GlobalKey<FormState>();
  
  late TextEditingController _nombreController;
  late TextEditingController _pesoController;
  late TextEditingController _vacunaController;
  
  String _especie = 'bovino';
  DateTime? _fechaNacimiento;
  List<String> _vacunas = [];

  final List<String> _especies = ['bovino', 'porcino', 'equino', 'ovino', 'caprino'];

  @override
  void initState() {
    super.initState();
    // Inicializar controladores con datos si es edición
    _nombreController = TextEditingController(text: widget.animal?.nombre ?? '');
    _pesoController = TextEditingController(text: widget.animal?.peso.toString() ?? '');
    _vacunaController = TextEditingController();
    
    if (widget.animal != null) {
      _especie = widget.animal!.especie;
      _vacunas = List.from(widget.animal!.vacunas);
      // DEBUG
      if (widget.animal!.fechaNacimiento != null) {
        _fechaNacimiento = DateTime.tryParse(widget.animal!.fechaNacimiento!);
      }
    }
  }

  @override
  void dispose() {
    _nombreController.dispose();
    _pesoController.dispose();
    _vacunaController.dispose();
    super.dispose();
  }

  /// Abre el selector de fecha
  Future<void> _seleccionarFecha(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _fechaNacimiento ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (picked != null && picked != _fechaNacimiento) {
      setState(() {
        _fechaNacimiento = picked;
      });
    }
  }

  /// Agrega una vacuna a la lista local
  void _agregarVacuna() {
    final nombreVacuna = _vacunaController.text.trim();
    if (nombreVacuna.isNotEmpty) {
      setState(() {
        _vacunas.add(nombreVacuna);
        _vacunaController.clear();
      });
    }
  }

  /// Guarda el animal (crear o editar)
  void _guardar() async {
    if (_formKey.currentState!.validate()) {
      final animalesVM = context.read<AnimalesViewModel>();

      final data = {
        'nombre': _nombreController.text.trim(),
        'especie': _especie,
        'peso': double.tryParse(_pesoController.text) ?? 0.0,
        'fecha_nacimiento': _fechaNacimiento?.toIso8601String().split('T')[0],
        'vacunas': _vacunas,
      };


      bool success;
      if (widget.animal == null) {
        success = await animalesVM.crearAnimal(data);
      } else {
        success = await animalesVM.actualizarAnimal(widget.animal!.id, data);
      }

      if (success && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Guardado correctamente'), backgroundColor: Colors.green),
        );
        Navigator.pop(context);
        if (widget.animal != null) Navigator.pop(context); // Volver hasta la lista si era detalle
      } else if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(animalesVM.errorMessage ?? 'Error al guardar'), backgroundColor: Colors.red),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isLoading = context.watch<AnimalesViewModel>().isLoading;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.animal == null ? 'Nuevo Animal' : 'Editar Animal'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextFormField(
                controller: _nombreController,
                decoration: const InputDecoration(labelText: 'Nombre del Animal'),
                validator: (value) => (value == null || value.isEmpty) ? 'Ingresa el nombre' : null,
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                value: _especie,
                decoration: const InputDecoration(labelText: 'Especie'),
                items: _especies.map((e) => DropdownMenuItem(value: e, child: Text(e.toUpperCase()))).toList(),
                onChanged: (value) => setState(() => _especie = value!),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _pesoController,
                decoration: const InputDecoration(labelText: 'Peso (kg)'),
                keyboardType: TextInputType.number,
                validator: (value) => (value == null || value.isEmpty) ? 'Ingresa el peso' : null,
              ),
              const SizedBox(height: 16),
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(_fechaNacimiento == null 
                  ? 'Seleccionar fecha de nacimiento' 
                  : 'Nacimiento: ${_fechaNacimiento!.toLocal().toString().split(' ')[0]}'),
                trailing: const Icon(Icons.calendar_today),
                onTap: () => _seleccionarFecha(context),
              ),
              const Divider(),
              const Text('Vacunas', style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _vacunaController,
                      decoration: const InputDecoration(hintText: 'Nombre de la vacuna'),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.add_circle, color: Color(0xFF2E7D32)),
                    onPressed: _agregarVacuna,
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: _vacunas.map((v) => Chip(
                  label: Text(v),
                  onDeleted: () => setState(() => _vacunas.remove(v)),
                )).toList(),
              ),
              const SizedBox(height: 32),
              CustomButton(
                text: 'Guardar',
                isLoading: isLoading,
                onPressed: isLoading ? () {} : _guardar, // Evitar null
              ),
            ],
          ),
        ),
      ),
    );
  }
}
