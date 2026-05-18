import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';

class FirestoreService {
  FirestoreService._(); // private constructor

  static final FirebaseFirestore _db = FirebaseFirestore.instance;

  static Future<void> incrementView(String collection, String? docId) async {
    if (docId == null || docId.isEmpty) {
      return;
    }
    await _db.collection(collection).doc(docId).update({
      'views': FieldValue.increment(1),
    });
  }

  /// CREATE / SET (with auto doc id)
  static Future<DocumentReference<Map<String, dynamic>>> addData({
    required String collection,
    required Map<String, dynamic> data,
  }) async {
    try {
      return await _db.collection(collection).add(data);
    } catch (e) {
      rethrow;
    }
  }

  /// CREATE / UPDATE with custom doc id
  static Future<void> setData({
    required String collection,
    required String docId,
    required Map<String, dynamic> data,
    bool merge = true,
  }) async {
    try {
      await _db
          .collection(collection)
          .doc(docId)
          .set(data, SetOptions(merge: merge));
    } catch (e) {
      rethrow;
    }
  }

  /// UPDATE specific fields
  static Future<void> updateData({
    required String collection,
    required String docId,
    required Map<String, dynamic> data,
  }) async {
    try {
      await _db.collection(collection).doc(docId).update(data);
    } catch (e) {
      rethrow;
    }
  }

  /// DELETE document
  static Future<void> deleteData({
    required String collection,
    required String docId,
  }) async {
    try {
      await _db.collection(collection).doc(docId).delete();
    } catch (e) {
      rethrow;
    }
  }

  /// GET single document
  static Future<DocumentSnapshot<Map<String, dynamic>>> getDocument({
    required String collection,
    required String docId,
  }) async {
    return await _db.collection(collection).doc(docId).get();
  }

  /// GET collection once
  static Future<QuerySnapshot<Map<String, dynamic>>> getCollection({
    required String collection,
  }) async {
    return await _db.collection(collection).get();
  }

  /// REALTIME listener
  static Stream<QuerySnapshot<Map<String, dynamic>>> listenCollection({
    required String collection,
  }) {
    return _db
        .collection(collection)
        .orderBy('createdAt', descending: true)
        .snapshots();
  }

  /// QUERY
  static Future<QuerySnapshot<Map<String, dynamic>>> queryCollection({
    required String collection,
    required String field,
    required dynamic isEqualTo,
  }) async {
    return await _db
        .collection(collection)
        .where(field, isEqualTo: isEqualTo)
        .get();
  }

  static Future<void> deleteDocument({required String collection, required String docId}) async {
    try {
      await _db.collection(collection).doc(docId).delete();
    } catch (e) {
      rethrow;
    }
  }
}
