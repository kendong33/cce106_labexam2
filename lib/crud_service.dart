import 'package:cloud_firestore/cloud_firestore.dart';

class CrudService {
  final CollectionReference items =
      FirebaseFirestore.instance.collection('items');

  Future<void> addItem(String task) {
    return items.add({
      'task': task,
      'createdAt': Timestamp.now(),
    });
  }

  Stream<QuerySnapshot> getItems() {
    return items.orderBy('createdAt', descending: true).snapshots();
  }

  Future<void> updateItem(String id, String task) {
    return items.doc(id).update({
      'task': task,
    });
  }

  Future<void> deleteItem(String id) {
    return items.doc(id).delete();
  }
}
