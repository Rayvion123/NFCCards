import 'package:cloud_firestore/cloud_firestore.dart';

class InfluencerModel {
  final String? id;
  final String? bio;
  final String? email;
  final String? engagement;
  final String? followers;
  final String? imageUrl;
  final String? insta;
  final String? name;
  final String? niche;
  final String? tiktok;
  final String? username;
  final String? profileViews;
  final String? youtube;
  final String? facebook;
  final bool? showEmail;
  final bool? showFollowers;
  final bool? showEngagement;
  final bool? showAverageViews;
  final bool? showInsta;
  final bool? showTikTok;
  final bool? showYoutube;
  final bool? showFacebook;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  InfluencerModel({
    this.id,
    this.bio,
    this.email,
    this.engagement,
    this.followers,
    this.imageUrl,
    this.insta,
    this.name,
    this.niche,
    this.tiktok,
    this.username,
    this.profileViews,
    this.youtube,
    this.facebook,
    this.showEmail,
    this.showFollowers,
    this.showEngagement,
    this.showAverageViews,
    this.showInsta,
    this.showTikTok,
    this.showYoutube,
    this.showFacebook,
    this.createdAt,
    this.updatedAt,
  });

  /// From Firestore
  factory InfluencerModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;

    return InfluencerModel(
      id: doc.id,
      bio: data['bio'],
      email: data['email'],
      engagement: data['engagement'],
      followers: data['followers'],
      imageUrl: data['imageUrl'],
      insta: data['insta'],
      name: data['name'],
      niche: data['niche'],
      tiktok: data['tiktok'],
      username: data['username'],
      profileViews: data['profileViews'],
      youtube: data['youtube'],
      facebook: data['facebook'],
      showEmail: data['showEmail'],
      showFollowers: data['showFollowers'],
      showEngagement: data['showEngagement'],
      showAverageViews: data['showAverageViews'],
      showInsta: data['showInsta'],
      showTikTok: data['showTikTok'],
      showYoutube: data['showYoutube'],
      showFacebook: data['showFacebook'],
      createdAt: (data['createdAt'] as Timestamp?)?.toDate(),
      updatedAt: (data['updatedAt'] as Timestamp?)?.toDate(),
    );
  }
}