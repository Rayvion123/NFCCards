import 'package:cloud_firestore/cloud_firestore.dart';

class DigitalModel {
  final String? id;
  final String? address;
  final String? contact;
  final DateTime? createdAt;
  final String? email;
  final String? github;
  final String? imageUrl;
  final bool? isContactOn;
  final bool? isEmailOn;
  final bool? isGitHubOn;
  final bool? isLinkedInOn;
  final bool? isTwitterOn;
  final bool? isWebOn;
  final String? job;
  final String? linkedIn;
  final String? name;
  final String? twitter;
  final DateTime? updatedAt;
  final String? website;

  DigitalModel({
    this.id,
    this.address,
    this.contact,
    this.createdAt,
    this.email,
    this.github,
    this.imageUrl,
    this.isContactOn,
    this.isEmailOn,
    this.isGitHubOn,
    this.isLinkedInOn,
    this.isTwitterOn,
    this.isWebOn,
    this.job,
    this.linkedIn,
    this.name,
    this.twitter,
    this.updatedAt,
    this.website,
  });

  factory DigitalModel.fromJson(Map<String, dynamic> json, String id) {
    return DigitalModel(
      id: id,
      address: json['address'] ?? '',
      contact: json['contact'] ?? '',
      createdAt: (json['createdAt'] as Timestamp?)?.toDate(),
      email: json['email'] ?? '',
      github: json['github'] ?? '',
      imageUrl: json['imageUrl'] ?? '',
      isContactOn: json['isContactOn'] ?? false,
      isEmailOn: json['isEmailOn'] ?? false,
      isGitHubOn: json['isGitHubOn'] ?? false,
      isLinkedInOn: json['isLinkedInOn'] ?? false,
      isTwitterOn: json['isTwitterOn'] ?? false,
      isWebOn: json['isWebOn'] ?? false,
      job: json['job'] ?? '',
      linkedIn: json['linkedIn'] ?? '',
      name: json['name'] ?? '',
      twitter: json['twitter'] ?? '',
      updatedAt: (json['updatedAt'] as Timestamp?)?.toDate(),
      website: json['website'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'address': address,
      'contact': contact,
      'createdAt': createdAt != null ? Timestamp.fromDate(createdAt!) : null,
      'email': email,
      'github': github,
      'imageUrl': imageUrl,
      'isContactOn': isContactOn,
      'isEmailOn': isEmailOn,
      'isGitHubOn': isGitHubOn,
      'isLinkedInOn': isLinkedInOn,
      'isTwitterOn': isTwitterOn,
      'isWebOn': isWebOn,
      'job': job,
      'linkedIn': linkedIn,
      'name': name,
      'twitter': twitter,
      'updatedAt': updatedAt != null ? Timestamp.fromDate(updatedAt!) : null,
      'website': website,
    };
  }
}
