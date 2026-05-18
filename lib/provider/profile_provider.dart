import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:digital_business_card/enums/view_state.dart';
import 'package:digital_business_card/provider/base_provider.dart';
import 'package:digital_business_card/routes.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';
import '../helpers/shared_pref.dart';

class ProfileProvider extends BaseProvider {
  int totalCard = 0;
  int totalViews = 0;

  Future<void> loadStats() async {
    totalCard = 0;
    totalViews = 0;
    setState(ViewState.busy);
    await Future.wait([
      getTotalDocsCount(),
      getTotalViews(),
    ]);
    setState(ViewState.idle);
  }

  Future<void> getTotalDocsCount() async {
    final firestore = FirebaseFirestore.instance;

    final collections = [
      'pet',
      'digital',
      'venue',
      'event',
      'influencer',
      'business',
      'review'
    ];

    for (final collection in collections) {
      final snapshot = await firestore.collection(collection).count().get();
      totalCard += snapshot.count ?? 0;
    }
  }

  Future<void> getTotalViews() async {
    final firestore = FirebaseFirestore.instance;

    final collections = [
      'pet',
      'digital',
      'venue',
      'event',
      'influencer',
      'business',
    ];

    for (final collection in collections) {
      final snapshot = await firestore.collection(collection).get();

      for (final doc in snapshot.docs) {
        totalViews += (doc.data()['views'] ?? 0) as int;
      }
    }
  }

  Future<void> logout(BuildContext context) async {
    SharedPref.prefs?.setBool(SharedPref.isLoggedIn, false);
    FirebaseAuth.instance.signOut();
    context.go(AppPaths.login);
  }
}
