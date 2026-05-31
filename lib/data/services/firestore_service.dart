import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Example: Getting a user document
  Future<DocumentSnapshot> getUser(String userId) async {
    try {
      return await _firestore.collection('users').doc(userId).get();
    } catch (e) {
      rethrow;
    }
  }

  // Example: Setting a user document
  Future<void> setUser(String userId, Map<String, dynamic> data) async {
    try {
      await _firestore.collection('users').doc(userId).set(data, SetOptions(merge: true));
    } catch (e) {
      rethrow;
    }
  }

  // Example: Getting a couple document
  Future<DocumentSnapshot> getCouple(String coupleId) async {
    try {
      return await _firestore.collection('couples').doc(coupleId).get();
    } catch (e) {
      rethrow;
    }
  }

  // Example: Listening to messages
  Stream<QuerySnapshot> getMessagesStream(String coupleId) {
    return _firestore
        .collection('couples')
        .doc(coupleId)
        .collection('messages')
        .orderBy('createdAt', descending: true)
        .snapshots();
  }
}
