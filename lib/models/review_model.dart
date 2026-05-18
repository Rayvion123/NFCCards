import 'package:cloud_firestore/cloud_firestore.dart';

import 'business_hour.dart';

class ReviewModel {
  final String id;
  final String? address;
  final String? businessName;
  final String? email;
  final String? fbLink;
  final String? instaLink;
  final String? tiktokLink;
  final String? website;
  final String? reviewLink;
  final String? mobile;
  final String? tagline;
  final String? imageUrl;
  final bool? showFb;
  final bool? showInsta;
  final bool? showTikTok;

  final DateTime? createdAt;
  final DateTime? updatedAt;

  final List<BusinessHour> hours;

  ReviewModel({
    required this.id,
    this.address,
    this.businessName,
    this.email,
    this.fbLink,
    this.instaLink,
    this.tiktokLink,
    this.website,
    this.reviewLink,
    this.mobile,
    this.tagline,
    this.imageUrl,
    required this.hours,
    this.showFb,
    this.showInsta,
    this.showTikTok,
    this.createdAt,
    this.updatedAt,
  });

  factory ReviewModel.fromMap(Map<String, dynamic> map, String id) {
    return ReviewModel(
      id: id,
      address: map['address'] ?? '',
      businessName: map['businessName'] ?? '',
      email: map['email'] ?? '',
      fbLink: map['fbLink'] ?? '',
      instaLink: map['instaLink'] ?? '',
      tiktokLink: map['tiktokLink'] ?? '',
      website: map['website'] ?? '',
      reviewLink: map['reviewLink'] ?? '',
      mobile: map['mobile'] ?? '',
      tagline: map['tagline'] ?? '',
      imageUrl: map['imageUrl'] ?? '',
      showFb: map['showFb'] ?? true,
      showInsta: map['showInsta'] ?? true,
      showTikTok: map['showTikTok'] ?? true,
      createdAt: (map['createdAt'] as Timestamp?)?.toDate(),
      updatedAt: (map['updatedAt'] as Timestamp?)?.toDate(),
      hours: (map['hours'] as List<dynamic>? ?? [])
          .map((e) => BusinessHour.fromMap(e))
          .toList(),
    );
  }

}
