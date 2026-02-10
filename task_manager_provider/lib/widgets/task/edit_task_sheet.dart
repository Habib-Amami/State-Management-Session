import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../constants/categories.dart';
import '../../models/task.dart';
import '../../providers/task_provider.dart';

class EditTaskSheet extends StatefulWidget {
  final Task task;

  const EditTaskSheet({super.key, required this.task});

  @override
  State<EditTaskSheet> createState() {
    return _EditTaskSheetState();
  }
}

class _EditTaskSheetState extends State<EditTaskSheet> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titleCtrl;
  late TextEditingController _descCtrl;
  late TaskPriority _priority;
  late String _category;

  @override
  void initState() {
    super.initState();
    _titleCtrl = TextEditingController(text: widget.task.title);
    _descCtrl = TextEditingController(text: widget.task.description);
    _priority = widget.task.priority;
    _category = widget.task.category;
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _descCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        16,
        16,
        16,
        MediaQuery.of(context).viewInsets.bottom + 16,
      ),
      child: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 12,
            children: [
              const Text(
                'Edit Task',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              TextFormField(
                controller: _titleCtrl,
                decoration: const InputDecoration(
                  labelText: 'Title',
                  border: OutlineInputBorder(),
                ),
                validator: (v) {
                  if (v == null || v.trim().isEmpty) {
                    return 'Required';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: _descCtrl,
                decoration: const InputDecoration(
                  labelText: 'Description',
                  border: OutlineInputBorder(),
                ),
                maxLines: 2,
                validator: (v) {
                  if (v == null || v.trim().isEmpty) {
                    return 'Required';
                  }
                  return null;
                },
              ),
              const Text('Priority'),
              Center(
                child: SegmentedButton<TaskPriority>(
                  segments: TaskPriority.values.map((p) {
                    return ButtonSegment(value: p, label: Text(p.name));
                  }).toList(),
                  selected: {_priority},
                  onSelectionChanged: (s) {
                    setState(() {
                      _priority = s.first;
                    });
                  },
                ),
              ),
              DropdownButtonFormField<String>(
                initialValue: _category,
                decoration: const InputDecoration(
                  labelText: 'Category',
                  border: OutlineInputBorder(),
                ),
                items: taskCategories.map((c) {
                  return DropdownMenuItem(value: c, child: Text(c));
                }).toList(),
                onChanged: (v) {
                  setState(() {
                    _category = v!;
                  });
                },
              ),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _save,
                  child: const Text('Save'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _save() {
    // TODO: Implement save logic
    // 1. Validate form using _formKey.currentState!.validate()
    // 2. Create updated Task with:
    //    - id: widget.task.id (keep original)
    //    - title: _titleCtrl.text.trim()
    //    - description: _descCtrl.text.trim()
    //    - priority: _priority
    //    - category: _category
    //    - isCompleted: widget.task.isCompleted (keep original)
    //    - createdAt: widget.task.createdAt (keep original)
    // 3. Update task using context.read<TaskProvider>().updateTask(updatedTask)
    // 4. Navigate back using Navigator.pop(context)
  }
}
