import 'package:flutter/material.dart';

void main() {
  runApp(const StudyPlannerApp());
}

class StudyTask {
  final String title;
  final String course;
  bool isDone;

  StudyTask({
    required this.title,
    required this.course,
    this.isDone = false,
  });
}

class StudyPlannerApp extends StatelessWidget {
  const StudyPlannerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AU Study Planner',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: const Color(0xFF1D4ED8),
        useMaterial3: true,
      ),
      home: const StudyHomePage(),
    );
  }
}

class StudyHomePage extends StatefulWidget {
  const StudyHomePage({super.key});

  @override
  State<StudyHomePage> createState() => _StudyHomePageState();
}

class _StudyHomePageState extends State<StudyHomePage> {
  final List<StudyTask> _tasks = [
    StudyTask(title: 'Complete Lab 15 Git & GitHub Pages', course: 'MAD'),
    StudyTask(title: 'Revise AVL Trees & Heaps', course: 'DSA'),
    StudyTask(title: 'Practice 8086 Assembly Loops', course: 'COAL', isDone: true),
  ];

  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _courseController = TextEditingController();

  @override
  void dispose() {
    _titleController.dispose();
    _courseController.dispose();
    super.dispose();
  }

  int get _completedCount => _tasks.where((t) => t.isDone).length;

  void _openAddTaskDialog() {
    _titleController.clear();
    _courseController.clear();

    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Add Study Task'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(
                labelText: 'Task title',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _courseController,
              decoration: const InputDecoration(
                labelText: 'Course (e.g. MAD, DSA)',
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              final title = _titleController.text.trim();
              final course = _courseController.text.trim();
              if (title.isEmpty) return;

              setState(() {
                _tasks.insert(
                  0,
                  StudyTask(
                    title: title,
                    course: course.isEmpty ? 'General' : course,
                  ),
                );
              });
              Navigator.pop(dialogContext);
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pendingCount = _tasks.length - _completedCount;
    final double progress =
        _tasks.isEmpty ? 0.0 : _completedCount / _tasks.length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('AU Study Planner'),
        centerTitle: false,
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            _StatTile(label: 'Total', value: '${_tasks.length}'),
                            _StatTile(label: 'Pending', value: '$pendingCount'),
                            _StatTile(label: 'Done', value: '$_completedCount'),
                          ],
                        ),
                        const SizedBox(height: 12),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: LinearProgressIndicator(
                            value: progress,
                            minHeight: 8,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Expanded(
                child: _tasks.isEmpty
                    ? const Center(
                        child: Text('No study tasks yet. Tap + to add one!'),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        itemCount: _tasks.length,
                        itemBuilder: (context, index) {
                          final task = _tasks[index];
                          return Card(
                            margin: const EdgeInsets.only(bottom: 10),
                            child: ListTile(
                              leading: Checkbox(
                                value: task.isDone,
                                onChanged: (value) {
                                  setState(() {
                                    task.isDone = value ?? false;
                                  });
                                },
                              ),
                              title: Text(
                                task.title,
                                style: TextStyle(
                                  decoration: task.isDone
                                      ? TextDecoration.lineThrough
                                      : null,
                                ),
                              ),
                              subtitle: Text('Course: ${task.course}'),
                              trailing: IconButton(
                                icon: const Icon(Icons.delete_outline),
                                onPressed: () {
                                  setState(() {
                                    _tasks.removeAt(index);
                                  });
                                },
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _openAddTaskDialog,
        icon: const Icon(Icons.add),
        label: const Text('New Task'),
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  final String label;
  final String value;

  const _StatTile({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          value,
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 4),
        Text(label, style: Theme.of(context).textTheme.bodySmall),
      ],
    );
  }
}
