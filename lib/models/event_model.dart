import 'package:cloud_firestore/cloud_firestore.dart';

class EventModel {
  final String? id;
  final String? about;
  final String? address;
  final DateTime? createdAt;
  final DateTime? dateTime;
  final String? email;
  final String? eventName;
  final String? fbLink;
  final String? highlights;
  final String? imageUrl;
  final String? instaLink;
  final String? mobile;
  final String? ticketLink;
  final String? tiktokLink;
  final DateTime? updatedAt;
  final String? venueName;
  final String? website;
  final bool? showFb;
  final bool? showInsta;
  final bool? showTikTok;

  EventModel({
    this.id,
    this.about,
    this.address,
    this.createdAt,
    this.dateTime,
    this.email,
    this.eventName,
    this.fbLink,
    this.highlights,
    this.imageUrl,
    this.instaLink,
    this.mobile,
    this.ticketLink,
    this.tiktokLink,
    this.updatedAt,
    this.venueName,
    this.website,
    this.showFb,
    this.showInsta,
    this.showTikTok,
  });

  /// From Firestore
  factory EventModel.fromFirestore(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data();

    return EventModel(
      id: doc.id,
      about: data?['about'],
      address: data?['address'],
      createdAt: (data?['createdAt'] as Timestamp?)?.toDate(),
      dateTime: (data?['dateTime'] as Timestamp?)?.toDate(),
      email: data?['email'],
      eventName: data?['eventName'],
      fbLink: data?['fbLink'],
      highlights: data?['highlights'],
      imageUrl: data?['imageUrl'],
      instaLink: data?['instaLink'],
      mobile: data?['mobile'],
      ticketLink: data?['ticketLink'],
      tiktokLink: data?['tiktokLink'],
      updatedAt: (data?['updatedAt'] as Timestamp?)?.toDate(),
      venueName: data?['venueName'],
      website: data?['website'],
      showFb: data?['showFb'],
      showInsta: data?['showInsta'],
      showTikTok: data?['showTikTok'],
    );
  }
}
