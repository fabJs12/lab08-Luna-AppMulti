import 'package:flutter/material.dart';
import '../models/student_repository.dart';

class ListScreen extends StatelessWidget {
  const ListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final list = StudentRepository.students;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('LISTADO DE ALUMNOS'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16.0),
        itemCount: list.length,
        itemBuilder: (context, index) {
          final student = list[index];
          final String name = student['name'] ?? '';
          final String code = student['code'] ?? '';
          final String avatarLetter = name.isNotEmpty ? name[0].toUpperCase() : 'A';

          return Card(
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: theme.colorScheme.primary.withOpacity(0.1),
                child: Text(
                  avatarLetter,
                  style: TextStyle(
                    color: theme.colorScheme.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              title: Text(
                name,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text('Código: $code'),
              trailing: const Icon(Icons.arrow_forward_ios, size: 14),
            ),
          );
        },
      ),
    );
  }
}
