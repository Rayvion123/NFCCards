import 'package:cloud_firestore/cloud_firestore.dart';

class VenueModel {
  final String? id;
  final String? address;
  final DateTime? createdAt;
  final DateTime? dateTime;
  final String? email;
  final String? fbLink;
  final String? imageUrl;
  final String? instaLink;
  final String? mapLink;
  final String? mobile;
  final String? programName;
  final String? stallLink;
  final String? tiktokLink;
  final DateTime? updatedAt;
  final String? venueName;
  final String? website;
  final bool? showFb;
  final bool? showInsta;
  final bool? showTikTok;


  VenueModel({
    this.id,
    this.address,
    this.createdAt,
    this.dateTime,
    this.email,
    this.fbLink,
    this.imageUrl,
    this.instaLink,
    this.mapLink,
    this.mobile,
    this.programName,
    this.stallLink,
    this.tiktokLink,
    this.updatedAt,
    this.venueName,
    this.website,
    this.showFb,
    this.showInsta,
    this.showTikTok,
  });

  /// 🔹 From Firestore
  factory VenueModel.fromFirestore(
      DocumentSnapshot<Map<String, dynamic>> doc,
      ) {
    final data = doc.data();

    return VenueModel(
      id: doc.id,
      address: data?['address'],
      createdAt: (data?['createdAt'] as Timestamp?)?.toDate(),
      dateTime: (data?['dateTime'] as Timestamp?)?.toDate(),
      email: data?['email'],
      fbLink: data?['fbLink'],
      imageUrl: data?['imageUrl'],
      instaLink: data?['instaLink'],
      mapLink: data?['mapLink'],
      mobile: data?['mobile'],
      programName: data?['programName'],
      stallLink: data?['stallLink'],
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