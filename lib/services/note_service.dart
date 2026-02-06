import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class NoteService {
  final _firestore = FirebaseFirestore.instance;
  final _auth = FirebaseAuth.instance;

  String get userId => _auth.currentUser!.uid;

  CollectionReference get _notesRef =>
      _firestore.collection('users').doc(userId).collection('notes');

  Stream<QuerySnapshot> getNotes() {
    return _notesRef.orderBy('createdAt', descending: true).snapshots();
  }

  Future<void> addNote(String title, String content) async {
    await _notesRef.add({
      'title': title,
      'content': content,
      'createdAt': Timestamp.now(),
    });
  }

  Future<void> updateNote(String id, String title, String content) async {
    await _notesRef.doc(id).update({
      'title': title,
      'content': content,
    });
  }

  Future<void> deleteNote(String id) async {
    await _notesRef.doc(id).delete();
  }
}
