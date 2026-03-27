import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:future_provider/repo.dart';
import 'model.dart';

// STEP 3: Create providers (Riverpod state holders).
// `repoProvider` gives us the Repo instance.

final repoProvider = Provider<Repo>((ref) => Repo());

// `todosProvider` calls the API once and returns AsyncValue<List<Model>>.
final todosProvider = FutureProvider<List<Model>>((ref) async {
  final repo = ref.watch(repoProvider);
  return repo.fetchTodos();
});


class MyHome extends ConsumerWidget {
  const MyHome({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // STEP 4: Watch FutureProvider in UI.
    final todosAsync = ref.watch(todosProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('FutureProvider Demo'),
        actions: [
          IconButton(
            onPressed: () => ref.invalidate(todosProvider),
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: todosAsync.when(
        loading: () => const Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircularProgressIndicator(),
              SizedBox(height: 12),
              Text('Loading data...'),
            ],
          ),
        ),
        error: (error, stack) => Center(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Data could not be loaded.',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 8),
                Text(
                  error.toString(),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () => ref.invalidate(todosProvider),
                  child: const Text('Retry'),
                ),
              ],
            ),
          ),
        ),
        data: (todos) {
          if (todos.isEmpty) {
            return const Center(child: Text('No data found'));
          }
          
            return ListView.separated(
            padding: const EdgeInsets.all(12),
            itemCount: todos.length,
            separatorBuilder: (context, index) => const SizedBox(height: 8),
            itemBuilder: (context, index) {
              final todo = todos[index];

              return Card(
                child: ListTile(
                  leading: CircleAvatar(child: Text(todo.id.toString())),
                  title: Text(todo.title),
                  subtitle: Text(
                    todo.completed ? 'Completed task' : 'Pending task',
                  ),
                  trailing: Icon(
                    todo.completed ? Icons.check_circle : Icons.radio_button_unchecked,
                    color: todo.completed ? Colors.green : Colors.grey,
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
