import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/task_model.dart';

class TaskService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  
  // This helper gets the UID of the currently logged-in user
  String? get uid => FirebaseAuth.instance.currentUser?.uid;

  // READ: Streams tasks specifically for the current user
  Stream<QuerySnapshot> getTasks() {
    if (uid == null) return const Stream.empty();
    return _db.collection('users')
        .doc(uid)
        .collection('tasks')
        .orderBy('createdAt', descending: true)
        .snapshots();
  }

  // CREATE: Adds a task for the current user
  Future<void> addTask(String title) async {
    if (uid == null) return;
    await _db.collection('users').doc(uid).collection('tasks').add({
      'title': title,
      'isDone': false,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }
}
