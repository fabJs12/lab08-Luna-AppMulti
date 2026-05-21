import 'package:flutter/material.dart';

class FaqScreen extends StatelessWidget {
  const FaqScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final List<Map<String, String>> faqs = [
      {
        'question': '¿Cómo puedo matricularme en un curso?',
        'answer': 'La matrícula se realiza en línea a través de la sección de matrícula del portal académico al inicio de cada ciclo escolar.'
      },
      {
        'question': '¿Cuál es la nota mínima aprobatoria?',
        'answer': 'La nota mínima aprobatoria para cualquier curso en Tecsup es de 13 (trece).'
      },
      {
        'question': '¿Cómo solicito una constancia de estudios?',
        'answer': 'Puedes solicitar una constancia en la oficina de registro académico o directamente desde la pestaña de trámites en el portal.'
      }
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('FAQ'),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
            decoration: BoxDecoration(
              color: theme.colorScheme.primary.withOpacity(0.05),
              border: Border(
                bottom: BorderSide(color: theme.colorScheme.primary.withOpacity(0.1)),
              ),
            ),
            child: Column(
              children: [
                Icon(
                  Icons.help_center_rounded,
                  size: 48,
                  color: theme.colorScheme.primary,
                ),
                const SizedBox(height: 8),
                Text(
                  '¿Tienes dudas o consultas?',
                  textAlign: TextAlign.center,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Aquí encontrarás respuestas a los temas académicos y de soporte más comunes de Tecsup.',
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: Colors.grey.shade600,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(vertical: 12.0),
              itemCount: faqs.length,
              itemBuilder: (context, index) {
                final faq = faqs[index];
                
                return Card(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Theme(
                      data: theme.copyWith(dividerColor: Colors.transparent),
                      child: ExpansionTile(
                        leading: Container(
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: theme.colorScheme.primary.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Icon(
                            Icons.question_answer_outlined,
                            color: theme.colorScheme.primary,
                          ),
                        ),
                        title: Text(
                          faq['question']!,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(
                              left: 16.0,
                              right: 16.0,
                              bottom: 16.0,
                              top: 4.0,
                            ),
                            child: Text(
                              faq['answer']!,
                              style: TextStyle(
                                fontSize: 13,
                                color: theme.colorScheme.onSurface.withOpacity(0.8),
                                height: 1.4,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
