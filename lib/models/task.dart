import 'package:cloud_firestore/cloud_firestore.dart';

enum TaskStatus { todo, inProgress, done }

class Task {
  final String id;
  final String title;
  final String? description;
  final TaskStatus status;
  final DateTime? dueDate;
  final String userId;
  final DateTime createdAt;

  Task({
    required this.id,
    required this.title,
    this.description,
    required this.status,
    this.dueDate,
    required this.userId,
    required this.createdAt,
  });

  factory Task.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return Task(
      id: doc.id,
      title: data['title'] ?? '',
      description: data['description'],
      status: TaskStatus.values.firstWhere(
        (s) => s.name == (data['status'] ?? 'todo'),
        orElse: () => TaskStatus.todo,
      ),
      dueDate: (data['dueDate'] as Timestamp?)?.toDate(),
      userId: data['userId'] ?? '',
      createdAt: (data['createdAt'] as Timestamp).toDate(),
    );
  }

  Map<String, dynamic> toMap() => {
    'title': title,
    'description': description,
    'status': status.name,
    'dueDate': dueDate != null ? Timestamp.fromDate(dueDate!) : null,
    'userId': userId,
    'createdAt': Timestamp.fromDate(createdAt),
  };
}
