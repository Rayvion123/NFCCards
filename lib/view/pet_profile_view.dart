import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:digital_business_card/constants/color_constants.dart';
import 'package:digital_business_card/helpers/common_function.dart';
import 'package:digital_business_card/provider/pet_profile_provider.dart';
import 'package:digital_business_card/view/base_view.dart';
import 'package:digital_business_card/widgets/powered_by_text.dart';
import 'package:flutter/material.dart';
import '../constants/api_constants.dart';
import '../constants/dimension_constants.dart';
import '../models/pet_model.dart';
import '../services/firebase_service.dart';

class PetProfileView extends StatelessWidget {
  final String? id;

  const PetProfileView({super.key, this.id});

  @override
  Widget build(BuildContext context) {
    return BaseView<PetProfileProvider>(
      onModelReady: (provider) {
        FirestoreService.incrementView(ApiConstants.petCollection, id);
      },
      builder: (context, provider, _) => Scaffold(
        backgroundColor: ColorConstants.colorF3F4F6,
        body: SafeArea(
          child: (id == null || id!.isEmpty)
              ? const Center(child: Text('No Data Found'))
              : FutureBuilder<DocumentSnapshot<Map<String, dynamic>>>(
                  future: FirestoreService.getDocument(
                    collection: ApiConstants.petCollection,
                    docId: id!,
                  ),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    if (snapshot.hasError) {
                      return Center(child: Text("Error: ${snapshot.error}"));
                    }

                    if (!snapshot.hasData || snapshot.data == null) {
                      return const Center(child: Text("No Data Found"));
                    }

                    final doc = snapshot.data!;

                    if (!doc.exists) {
                      return const Center(
                        child: Text("Document does not exist"),
                      );
                    }

                    final data = doc.data();

                    if (data == null) {
                      return const Center(child: Text("Empty document"));
                    }

                    final pet = PetModel.fromFirestore(data, snapshot.data!.id);

                    return Center(
                      child: ConstrainedBox(
                        constraints: BoxConstraints(
                          maxWidth: DimensionConstants.maxWidth,
                        ),
                        child: CustomScrollView(
                          slivers: [
                            SliverFillRemaining(
                              hasScrollBody: false,
                              child: Padding(
                                padding: const EdgeInsets.all(24.0),
                                child: Container(
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(24),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withValues(
                                          alpha: 0.05,
                                        ),
                                        blurRadius: 15,
                                        offset: const Offset(0, 5),
                                      ),
                                    ],
                                  ),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      _buildHeader(pet),
                                      _buildDetails(pet),
                                      Spacer(),
                                      Padding(
                                        padding: EdgeInsets.symmetric(vertical:24),
                                          child: PoweredByText()),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
        ),
      ),
    );
  }

  Widget _buildHeader(PetModel pet) {
    return Stack(
      children: [
        ClipRRect(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
          child: AspectRatio(
            aspectRatio: 4 / 3,
            child: Image.network(
              pet.imageUrl.isNotEmpty
                  ? pet.imageUrl
                  : 'https://images.unsplash.com/photo-1583511655857-d19b40a7a54e',
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return const Center(child: Icon(Icons.image_not_supported));
              },
            ),
          ),
        ),
        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.transparent,
                  Colors.black.withValues(alpha: 0.8),
                ],
              ),
            ),
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  pet.petName,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  "Owner: ${pet.ownerName}",
                  style: const TextStyle(color: Colors.white70, fontSize: 16),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDetails(PetModel pet) {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        children: [
          GestureDetector(
            onTap: () {
              CommonFunction.openCall(pet.contactNumber);
            },
            child: _buildInfoTile(
              icon: Icons.phone_outlined,
              iconColor: const Color(0xFF3B82F6),
              iconBg: const Color(0xFFEFF6FF),
              label: "Contact Number",
              value: pet.contactNumber,
            ),
          ),

          Visibility(
            visible: pet.showEmail,
            child: Padding(
              padding: const EdgeInsets.only(top: 20.0),
              child: GestureDetector(
                onTap: () {
                  CommonFunction.openEmail(pet.email);
                },
                child: _buildInfoTile(
                  icon: Icons.mail_outline,
                  iconColor: const Color(0xFF10B981),
                  iconBg: const Color(0xFFECFDF5),
                  label: "Email",
                  value: pet.email,
                ),
              ),
            ),
          ),

          Visibility(
            visible: pet.showVetName,
            child: Padding(
              padding: const EdgeInsets.only(top: 20.0),
              child: _buildInfoTile(
                icon: Icons.local_hospital_outlined,
                iconColor: const Color(0xFF8B5CF6),
                iconBg: const Color(0xFFF5F3FF),
                label: "Vet Name",
                value: pet.vetName,
              ),
            ),
          ),
          Visibility(
            visible: pet.showVetAddress,
            child: Padding(
              padding: const EdgeInsets.only(top: 20.0),
              child: _buildInfoTile(
                icon: Icons.location_on_outlined,
                iconColor: const Color(0xFF8B5CF6),
                iconBg: const Color(0xFFF5F3FF),
                label: "Vet Address",
                value: pet.vetAddress,
              ),
            ),
          ),

          Visibility(
            visible: pet.showVaccineInfo,
            child: Padding(
              padding: const EdgeInsets.only(top: 20.0),
              child: _buildInfoTile(
                icon: Icons.info_outline,
                iconColor: const Color(0xFFF97316),
                iconBg: const Color(0xFFFFF7ED),
                label: "Vaccine Info",
                value: pet.vaccineInfo,
              ),
            ),
          ),

        ],
      ),
    );
  }

  Widget _buildInfoTile({
    required IconData icon,
    required Color iconColor,
    required Color iconBg,
    required String label,
    required String value,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(color: iconBg, shape: BoxShape.circle),
          child: Icon(icon, size: 20, color: iconColor),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(fontSize: 12, color: Colors.grey),
              ),
              const SizedBox(height: 4),
              Text(
                value.isNotEmpty ? value : "Not Available",
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF1F2937),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
