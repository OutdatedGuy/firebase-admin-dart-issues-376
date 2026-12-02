import 'package:firebase_admin_sdk/firebase_admin_sdk.dart';
import 'package:firebase_functions/firebase_functions.dart';
import 'package:google_cloud_firestore/google_cloud_firestore.dart';

void main() {
  runFunctions((firebase) {
    firebase.https.onRequest(name: 'helloWorld', (request) async {
      final arr = List.generate(2000, (index) => index);

      final firestore = FirebaseApp.instance.firestore();
      final bulkWriter = firestore.bulkWriter();
      // final bulkWriter = firestore.bulkWriter(
      //   BulkWriterOptions(
      //     throttling: EnabledThrottling(initialOpsPerSecond: 2000),
      //   ),
      // );

      for (final index in arr) {
        bulkWriter.set(firestore.doc('collection/$index'), {'number': index});
      }
      await bulkWriter.close();

      return .ok('Yay! Client did not Timeout');
    });
  });
}
