import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:digital_business_card/provider/base_provider.dart';
import 'package:flutter/cupertino.dart';

import '../constants/api_constants.dart';
import '../enums/card_type.dart';
import '../services/firebase_service.dart';

class CardListProvider extends BaseProvider {
  CardListProvider() {
    scrollController.addListener(_scrollListener);
  }

  late CardType type;

  String get collection => getCollectionName(type);

  final List<DocumentSnapshot> _originalList = [];
  final List<DocumentSnapshot> _filteredList = [];

  List<DocumentSnapshot> get list =>
      _searchQuery.isEmpty ? _originalList : _filteredList;

  final int _limit = 1000;
  DocumentSnapshot? _lastDocument;
  bool _hasMore = true;
  bool _isLoading = false;

  bool get isLoading => _isLoading;

  set isLoading(bool value) {
    _isLoading = value;
    customNotify();
  }

  String _searchQuery = "";

  final ScrollController scrollController = ScrollController();

  void setSearch(String value) {
    _searchQuery = value.trim().toLowerCase();
    _applyLocalSearch();
    customNotify();
  }

  void _applyLocalSearch() {
    if (_searchQuery.isEmpty) {
      _filteredList.clear();
      return;
    }

    _filteredList
      ..clear()
      ..addAll(
        _originalList.where((doc) {
          final data = doc.data() as Map<String, dynamic>;

          final name =
              (data['name'] ??
                      data['businessName'] ??
                      data['eventName'] ??
                      data['venueName'] ??
                      data['ownerName'] ??
                      "")
                  .toString()
                  .toLowerCase();
          final email = (data['email'] ?? "").toString().toLowerCase();
          final contact =
              (data['contact'] ?? data['mobile'] ?? data['contactNumber'] ?? "")
                  .toString()
                  .toLowerCase();

          return name.contains(_searchQuery) ||
              email.contains(_searchQuery) ||
              contact.contains(_searchQuery);
        }),
      );
  }

  Future<void> fetchInitial() async {
    _originalList.clear();
    _filteredList.clear();
    _lastDocument = null;
    _hasMore = true;
    customNotify();
    await _fetchData();
  }

  Future<void> _fetchData() async {
    if (_isLoading || !_hasMore) return;

    isLoading = true;

    Query query = FirebaseFirestore.instance
        .collection(collection)
        .orderBy("createdAt", descending: true)
        .limit(_limit);

    if (_lastDocument != null) {
      query = query.startAfterDocument(_lastDocument!);
    }

    final snapshot = await query.get();

    if (snapshot.docs.isNotEmpty) {
      _lastDocument = snapshot.docs.last;
      _originalList.addAll(snapshot.docs);
    }

    if (snapshot.docs.length < _limit) {
      _hasMore = false;
    }

    _applyLocalSearch();

    isLoading = false;
  }

  void _scrollListener() {
    if (_searchQuery.isEmpty &&
        scrollController.position.pixels >=
            scrollController.position.maxScrollExtent - 200) {
      _fetchData();
    }
  }

  String getCollectionName(CardType type) {
    switch (type) {
      case CardType.business:
        return ApiConstants.businessCollection;
      case CardType.pet:
        return ApiConstants.petCollection;
      case CardType.event:
        return ApiConstants.eventCollection;
      case CardType.venue:
        return ApiConstants.venueCollection;
      case CardType.digital:
        return ApiConstants.digitalCollection;
      case CardType.influencer:
        return ApiConstants.influencerCollection;
      case CardType.review:
        return ApiConstants.reviewCollection;
    }
  }

  String getTitle(CardType cardType) {
    switch (type) {
      case CardType.business:
        return 'Business Cards';
      case CardType.pet:
        return 'Pet Cards';
      case CardType.event:
        return 'Event Cards';
      case CardType.venue:
        return 'Venue Info Cards';
      case CardType.digital:
        return 'Digital Links';
      case CardType.influencer:
        return 'Influencer Cards';
      case CardType.review:
        return 'Review Cards';
    }
  }

  Future<void> updateInfo(CardType cardType, String id) async {
    final collection = getCollectionName(cardType);

    final data = await FirestoreService.getDocument(
      collection: collection,
      docId: id,
    );

    final index = list.indexWhere((element) => element.id == id);

    if (index != -1) {
      list[index] = data;
      customNotify();
    }
  }

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }

  Future<void> deleteCard(CardType cardType, String id) async {
    final collection = getCollectionName(cardType);
    await FirestoreService.deleteDocument(collection: collection, docId: id);
    _originalList.removeWhere((element) => element.id == id);
    _filteredList.removeWhere((element) => element.id == id);
    customNotify();
  }
}
