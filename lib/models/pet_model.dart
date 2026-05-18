import 'package:cloud_firestore/cloud_firestore.dart';

class PetModel {
  final String id;
  final String contactNumber;
  final DateTime? createdAt;
  final String email;
  final String imageUrl;
  final String ownerName;
  final String petName;
  final DateTime? updatedAt;
  final String vaccineInfo;
  final String vetAddress;
  final String vetName;
  final bool showEmail;
  final bool showVetName;
  final bool showVetAddress;
  final bool showVaccineInfo;

  PetModel({
    required this.id,
    required this.contactNumber,
    required this.createdAt,
    required this.email,
    required this.imageUrl,
    required this.ownerName,
    required this.petName,
    required this.updatedAt,
    required this.vaccineInfo,
    required this.vetAddress,
    required this.vetName,
    required this.showEmail,
    required this.showVetName,
    required this.showVetAddress,
    required this.showVaccineInfo,
  });

  /// Convert Firestore document → Model
  factory PetModel.fromFirestore(Map<String, dynamic> data, String documentId) {
    return PetModel(
      id: documentId,
      contactNumber: data['contactNumber'] ?? '',
      createdAt: (data['createdAt'] as Timestamp?)?.toDate(),
      email: data['email'] ?? '',
      imageUrl: data['imageUrl'] ?? '',
      ownerName: data['ownerName'] ?? '',
      petName: data['petName'] ?? '',
      updatedAt: (data['updatedAt'] as Timestamp?)?.toDate(),
      vaccineInfo: data['vaccineInfo'] ?? '',
      vetAddress: data['vetAddress'] ?? '',
      vetName: data['vetName'] ?? '',
      showEmail: data['showEmail'] ?? true,
      showVetName: data['showVetName'] ?? true,
      showVetAddress: data['showVetAddress'] ?? true,
      showVaccineInfo: data['showVaccineInfo'] ?? true,
    );
  }
}
