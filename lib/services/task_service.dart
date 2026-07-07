import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:uuid/uuid.dart';
import '../models/task.dart';

class TaskService {
  final _col = FirebaseFirestore.instance.collection('tasks');
  final _uuid = const Uuid();

  Stream<List<Task>> watchTasks(String userId) {
    return _col
        .where('userId', isEqualTo: userId)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snap) => snap.docs.map(Task.fromFirestore).toList());
  }

  Future<void> addTask({
    required String title,
    String? description,
    required String userId,
    DateTime? dueDate,
  }) async {
    await _col.add(Task(
      id: _uuid.v4(),
      title: title,
      description: description,
      status: TaskStatus.todo,
      dueDate: dueDate,
      userId: userId,
      createdAt: DateTime.now(),
    ).toMap());
  }

  Future<void> updateStatus(String taskId, TaskStatus status) async {
    await _col.doc(taskId).update({'status': status.name});
  }

  Future<void> deleteTask(String taskId) async {
    await _col.doc(taskId).delete();
  }
}
