import 'package:app_iglesia/src/core/access/app_role.dart';
import 'package:app_iglesia/src/features/organization/domain/entities/organization_configuration.dart';
import 'package:app_iglesia/src/features/organization/domain/entities/organization_registration_draft.dart';
import 'package:flutter/material.dart';

class OrganizationRegistrationPage extends StatefulWidget {
  const OrganizationRegistrationPage({
    required this.initialDraft,
    required this.onSubmit,
    super.key,
  });

  final OrganizationRegistrationDraft initialDraft;
  final ValueChanged<OrganizationRegistrationDraft> onSubmit;

  @override
  State<OrganizationRegistrationPage> createState() =>
      _OrganizationRegistrationPageState();
}

class _OrganizationRegistrationPageState
    extends State<OrganizationRegistrationPage> {
  late final TextEditingController _organizationController;
  late final TextEditingController _adminController;
  late final TextEditingController _emailController;
  late OrganizationKind _kind;

  @override
  void initState() {
    super.initState();
    _organizationController = TextEditingController(
      text: widget.initialDraft.organizationName,
    );
    _adminController = TextEditingController(
      text: widget.initialDraft.adminName,
    );
    _emailController = TextEditingController(
      text: widget.initialDraft.adminEmail,
    );
    _kind = widget.initialDraft.kind;
  }

  @override
  void dispose() {
    _organizationController.dispose();
    _adminController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  void _submit() {
    widget.onSubmit(
      OrganizationRegistrationDraft(
        organizationName: _organizationController.text.trim(),
        adminName: _adminController.text.trim(),
        adminEmail: _emailController.text.trim(),
        kind: _kind,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1040),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(28),
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      final isWide = constraints.maxWidth >= 860;

                      return isWide
                          ? Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(child: _buildForm(context)),
                                const SizedBox(width: 24),
                                Expanded(child: _buildSummary(context)),
                              ],
                            )
                          : ListView(
                              shrinkWrap: true,
                              children: [
                                _buildForm(context),
                                const SizedBox(height: 20),
                                _buildSummary(context),
                              ],
                            );
                    },
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildForm(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Registro de organizacion',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        const SizedBox(height: 8),
        Text(
          'Configura la base inicial de la plataforma antes de enviar el codigo de verificacion.',
          style: Theme.of(context).textTheme.bodyLarge,
        ),
        const SizedBox(height: 24),
        TextField(
          controller: _organizationController,
          decoration: const InputDecoration(
            labelText: 'Nombre de la organizacion',
          ),
        ),
        const SizedBox(height: 16),
        TextField(
          controller: _adminController,
          decoration: const InputDecoration(labelText: 'Nombre del admin'),
        ),
        const SizedBox(height: 16),
        TextField(
          controller: _emailController,
          decoration: const InputDecoration(labelText: 'Correo del admin'),
        ),
        const SizedBox(height: 16),
        DropdownButtonFormField<OrganizationKind>(
          initialValue: _kind,
          items: OrganizationKind.values
              .map(
                (kind) =>
                    DropdownMenuItem(value: kind, child: Text(kind.label)),
              )
              .toList(growable: false),
          onChanged: (value) {
            if (value == null) {
              return;
            }

            setState(() {
              _kind = value;
            });
          },
          decoration: const InputDecoration(labelText: 'Tipo de organizacion'),
        ),
        const SizedBox(height: 24),
        FilledButton(
          onPressed: _submit,
          child: const Text('Enviar codigo de verificacion'),
        ),
      ],
    );
  }

  Widget _buildSummary(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Configuracion final de roles',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 12),
          Text(_kind.subtitle),
          const SizedBox(height: 20),
          ...AppRole.values.map(
            (role) => ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.check_circle_outline),
              title: Text(role.label),
              subtitle: Text(role.description),
            ),
          ),
        ],
      ),
    );
  }
}
