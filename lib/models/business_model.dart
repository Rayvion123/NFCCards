import 'package:cloud_firestore/cloud_firestore.dart';

class BusinessModel {
  final String? id;
  final String? address;
  final String? company;
  final String? contact;
  final String? email;
  final String? imageUrl;
  final String? job;
  final String? name;
  final String? otherLink;
  final String? website;

  final bool? isContactOn;
  final bool? isEmailOn;
  final bool? isOtherLinkOn;
  final bool? isWebOn;

  final DateTime? createdAt;
  final DateTime? updatedAt;

  BusinessModel({
    this.id,
    this.address,
    this.company,
    this.contact,
    this.email,
    this.imageUrl,
    this.job,
    this.name,
    this.otherLink,
    this.website,
    this.isContactOn,
    this.isEmailOn,
    this.isOtherLinkOn,
    this.isWebOn,
    this.createdAt,
    this.updatedAt,
  });

  /// From Firestore
  factory BusinessModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;

    return BusinessModel(
      id: doc.id,
      address: data['address'],
      company: data['company'],
      contact: data['contact'],
      email: data['email'],
      imageUrl: data['imageUrl'],
      job: data['job'],
      name: data['name'],
      otherLink: data['otherLink'],
      website: data['website'],
      isContactOn: data['isContactOn'] ?? false,
      isEmailOn: data['isEmailOn'] ?? false,
      isOtherLinkOn: data['isOtherLinkOn'] ?? false,
      isWebOn: data['isWebOn'] ?? false,
      createdAt: (data['createdAt'] as Timestamp?)?.toDate(),
      updatedAt: (data['updatedAt'] as Timestamp?)?.toDate(),
    );
  }

  /// To Firestore
  Map<String, dynamic> toMap() {
    return {
      'address': address,
      'company': company,
      'contact': contact,
      'email': email,
      'imageUrl': imageUrl,
      'job': job,
      'name': name,
      'otherLink': otherLink,
      'website': website,
      'isContactOn': isContactOn,
      'isEmailOn': isEmailOn,
      'isOtherLinkOn': isOtherLinkOn,
      'isWebOn': isWebOn,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
    };
  }

}