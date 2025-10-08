import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:riverpod_tutorial/todo%20example/todo_model.dart';

final todoProvider = StateNotifierProvider<TodoNotifier, List<TodoModel>>((
  ref,
) {
  return TodoNotifier([]);
});

class TodoNotifier extends StateNotifier<List<TodoModel>> {
  TodoNotifier(super.state);

  void add(String task) {
    final newTodo = TodoModel(
      id: state.isEmpty ? 0 : state.last.id + 1,
      isCompleted: false,
      task: task,
    );
    state = [...state, newTodo];
  }

  void remove(int id) {
    state = state.where((t) => t.id != id).toList();
  }

  void toggle(int id) {
    final todos = [...state];
    final index = todos.indexWhere((t) => t.id == id);
    if (index == -1) return;
    final todo = todos[index];
    todos[index] = todo.copyWith(isCompleted: !todo.isCompleted);
    state = todos;
  }

  // void toggle(int id) {
  //   final index = state.indexWhere((t) => t.id == id);
  //   state[index].isCompleted = !state[index].isCompleted;
  // }
}

class TodoScreen extends ConsumerStatefulWidget {
  const TodoScreen({super.key});

  @override
  ConsumerState<TodoScreen> createState() => _TodoScreenState();
}

class _TodoScreenState extends ConsumerState<TodoScreen> {
  final controller = TextEditingController();
  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final todos = ref.watch(todoProvider);
    final notifier = ref.read(todoProvider.notifier);
    print('✅build');
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title: Text('Basic Todo App')),
      body: Column(
        children: [
          //add todo
          Row(
            children: [
              Expanded(child: TextField(controller: controller)),
              IconButton(
                onPressed: () {
                  final text = controller.text.trim();
                  if (text.isNotEmpty) {
                    notifier.add(text);
                    controller.clear();
                  }
                },
                icon: Icon(Icons.add),
              ),
            ],
          ),
          //show todo list
          Expanded(
            child: ListView.builder(
              itemCount: todos.length,
              itemBuilder: (context, index) => Container(
                padding: EdgeInsets.all(8),
                margin: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Checkbox(
                          value: todos[index].isCompleted,
                          activeColor: WidgetStateColor.resolveWith(
                            (_) => Colors.green,
                          ),
                          onChanged: (value) {
                            notifier.toggle(todos[index].id);
                          },
                        ),
                        Text(
                          todos[index].task,
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                            decoration: todos[index].isCompleted
                                ? TextDecoration.lineThrough
                                : null,
                            decorationThickness: 2,
                          ),
                        ),
                      ],
                    ),
                    IconButton(
                      onPressed: () {
                        notifier.remove(todos[index].id);
                      },
                      icon: Icon(Icons.delete),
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
