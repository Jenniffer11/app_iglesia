import 'package:app_iglesia/src/core/access/app_role.dart';
import 'package:flutter/material.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Acceso por invitacion', style: textTheme.headlineSmall),
            const SizedBox(height: 8),
            Text(
              'Cada usuario ingresa con usuario y contrasena, pero el rol llega preasignado desde la invitacion del admin.',
              style: textTheme.bodyMedium,
            ),
            const SizedBox(height: 24),
            const TextField(
              decoration: InputDecoration(
                labelText: 'Usuario o correo',
                hintText: 'ana.admin@nexogestion.org',
              ),
            ),
            const SizedBox(height: 16),
            const TextField(
              obscureText: true,
              decoration: InputDecoration(labelText: 'Contrasena'),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () {},
                child: const Text('Ingresar'),
              ),
            ),
            const SizedBox(height: 20),
            Text('Jerarquia activa', style: textTheme.titleMedium),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: AppRole.values
                  .map((role) => Chip(label: Text(role.label)))
                  .toList(growable: false),
            ),
          ],
        ),
      ),
    );
  }
}
