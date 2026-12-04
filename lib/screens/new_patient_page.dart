import 'package:flutter/material.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/app_shell.dart';
import '../widgets/common.dart';

class NewPatientPage extends StatefulWidget {
  const NewPatientPage({super.key});

  @override
  State<NewPatientPage> createState() => _NewPatientPageState();
}

class _NewPatientPageState extends State<NewPatientPage> {
  final _formKey = GlobalKey<FormState>();
  final _nombre = TextEditingController();
  final _contacto = TextEditingController();
  String _estatus = 'Activo';
  bool _terms = false;

  @override
  void dispose() {
    _nombre.dispose();
    _contacto.dispose();
    super.dispose();
  }

  void _showPdf() {
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Términos y condiciones'),
        content: const Text(
            'Aquí se mostrará el PDF de términos y condiciones que se entrega a cada consultante nuevo, cuando la clienta proporcione el documento.'),
        actions: [
          TextButton(onPressed: () => Navigator.of(ctx).pop(), child: const Text('Cerrar')),
        ],
      ),
    );
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    final p = appState.addPatient(
      nombre: _nombre.text.trim(),
      contacto: _contacto.text.trim(),
      estatus: _estatus,
      terms: _terms,
    );
    showSnack(context, 'Paciente registrado');
    final nav = Navigator.of(context);
    nav.pushNamedAndRemoveUntil('/pacientes', (r) => false);
    nav.pushNamed('/expediente', arguments: p.id);
  }

  @override
  Widget build(BuildContext context) {
    return AppShell(
      section: NavSection.pacientes,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const PageHeader(title: 'Nuevo paciente'),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 760),
            child: Panel(
              title: 'Datos de alta',
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    LabeledField(
                      label: 'Nombre del consultante',
                      child: TextFormField(
                        controller: _nombre,
                        decoration: inputDeco('Nombre completo'),
                        validator: (v) => (v == null || v.trim().isEmpty)
                            ? 'Escribe el nombre'
                            : null,
                      ),
                    ),
                    LabeledField(
                      label: 'Contacto (teléfono o correo)',
                      child: TextFormField(
                        controller: _contacto,
                        decoration: inputDeco('Teléfono o correo electrónico'),
                      ),
                    ),
                    LabeledField(
                      label: 'Estatus',
                      child: DropdownButtonFormField<String>(
                        value: _estatus,
                        decoration: inputDeco(),
                        items: const ['Activo', 'En pausa', 'Concluido']
                            .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                            .toList(),
                        onChanged: (v) => setState(() => _estatus = v ?? 'Activo'),
                      ),
                    ),
                    const Divider(height: 28),
                    Row(
                      children: [
                        const Icon(Icons.picture_as_pdf_outlined, color: AppColors.teal),
                        const SizedBox(width: 10),
                        const Expanded(
                          child: Text('Términos y condiciones · PDF',
                              style: TextStyle(fontWeight: FontWeight.w600)),
                        ),
                        OutlinedButton(
                            style: outlinedStyle,
                            onPressed: _showPdf,
                            child: const Text('Ver PDF')),
                      ],
                    ),
                    CheckboxListTile(
                      contentPadding: EdgeInsets.zero,
                      controlAffinity: ListTileControlAffinity.leading,
                      value: _terms,
                      onChanged: (v) => setState(() => _terms = v ?? false),
                      title: const Text('Se entregó el PDF de términos y condiciones'),
                    ),
                    const SizedBox(height: 12),
                    FormButtons(
                      onCancel: () => Navigator.of(context).pop(),
                      onSave: _save,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}