import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    final Map<String, String> userInfo = {
      'Nombre': 'Alejandro Mendoza Torres',
      'Código Docente': 'D2012048',
      'Departamento': 'Tecnología de la Información',
      'Cargo': 'Coordinador Académico',
      'Correo': 'a.mendoza@tecsup.edu.pe',
    };

    return Scaffold(
      appBar: AppBar(
        title: const Text('PERFIL DOCENTE'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 24.0, horizontal: 16.0),
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 50,
                      backgroundColor: theme.colorScheme.primary.withOpacity(0.1),
                      child: CircleAvatar(
                        radius: 46,
                        backgroundColor: theme.colorScheme.primary,
                        child: const Text(
                          'AM',
                          style: TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      userInfo['Nombre']!,
                      textAlign: TextAlign.center,
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      userInfo['Cargo']!,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.secondary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'Información Personal',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Card(
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: Column(
                  children: userInfo.entries.where((e) => e.key != 'Nombre' && e.key != 'Cargo').map((entry) {
                    IconData icon = Icons.info_outline;
                    switch (entry.key) {
                      case 'Código Docente':
                        icon = Icons.badge_outlined;
                        break;
                      case 'Departamento':
                        icon = Icons.business_outlined;
                        break;
                      case 'Correo':
                        icon = Icons.email_outlined;
                        break;
                    }

                    return ListTile(
                      leading: Icon(icon, color: theme.colorScheme.primary),
                      title: Text(
                        entry.key,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: Colors.grey.shade500,
                        ),
                      ),
                      subtitle: Text(
                        entry.value,
                        style: theme.textTheme.bodyLarge?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
