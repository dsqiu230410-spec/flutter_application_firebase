import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseService {
  static final FirebaseService _instance = FirebaseService._internal();
  factory FirebaseService() => _instance;
  FirebaseService._internal();

  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final String _collection = 'students';

  Future<bool> addStudent(String name, double mark, String grade) async {
    try {
      await _db
          .collection(_collection)
          .add({
            'name': name,
            'mark': mark,
            'grade': grade,
            'createdAt': FieldValue.serverTimestamp(),
          })
          .timeout(const Duration(seconds: 10));
      return true;
    } catch (e) {
      return false;
    }
  }

  Stream<QuerySnapshot> getStudentsStream() {
    return _db
        .collection(_collection)
        .orderBy('createdAt', descending: true)
        .snapshots();
  }

  Future<bool> updateStudent(
    String id,
    String name,
    double mark,
    String grade,
  ) async {
    try {
      await _db
          .collection(_collection)
          .doc(id)
          .update({'name': name, 'mark': mark, 'grade': grade})
          .timeout(const Duration(seconds: 10));
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<bool> deleteStudent(String id) async {
    try {
      await _db
          .collection(_collection)
          .doc(id)
          .delete()
          .timeout(const Duration(seconds: 10));
      return true;
    } catch (e) {
      return false;
    }
  }
}
