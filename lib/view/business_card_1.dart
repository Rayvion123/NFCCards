import 'package:digital_business_card/constants/color_constants.dart';
import 'package:digital_business_card/constants/string_constants.dart';
import 'package:digital_business_card/helpers/common_function.dart';
import 'package:digital_business_card/models/business_model.dart';
import 'package:digital_business_card/provider/business_card_provider.dart';
import 'package:digital_business_card/view/base_view.dart';
import 'package:digital_business_card/widgets/image_view.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../constants/api_constants.dart';
import '../constants/dimension_constants.dart';
import '../services/firebase_service.dart';
import '../widgets/powered_by_text.dart';

class BusinessCard1 extends StatelessWidget {
  final String? id;

  const BusinessCard1({super.key, this.id});

  @override
  Widget build(BuildContext context) {
    return BaseView<BusinessCardProvider>(
      onModelReady: (provider) {
        FirestoreService.incrementView(ApiConstants.businessCollection, id);
      },
      builder: (context, provider, _) => Scaffold(
        backgroundColor: ColorConstants.businessCardBg,
        body: (id == null || id!.isEmpty)
            ? const Center(child: Text('No Data Found'))
            : FutureBuilder(
                future: FirestoreService.getDocument(
                  collection: ApiConstants.businessCollection,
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
                    return const Center(child: Text("Document does not exist"));
                  }

                  final data = doc.data();

                  if (data == null) {
                    return const Center(child: Text("Empty document"));
                  }

                  final model = BusinessModel.fromFirestore(snapshot.data!);

                  return ConstrainedBox(
                    constraints: BoxConstraints(
                      maxWidth: DimensionConstants.maxWidth,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20.0),
                      child: Container(
                        width: double.infinity,
                        margin: EdgeInsets.only(
                          top: MediaQuery.of(context).padding.top + 24,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(32),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.1),
                              blurRadius: 30,
                              offset: const Offset(0, 10),
                            ),
                          ],
                        ),
                        child: SingleChildScrollView(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              // 1. Top Gradient Header with Profile
                              Stack(
                                alignment: Alignment.center,
                                clipBehavior: Clip.none,
                                children: [
                                  Container(
                                    height: 140,
                                    decoration: const BoxDecoration(
                                      gradient: LinearGradient(
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                        colors: [
                                          Color(0xFF86EFAC),
                                          Color(0xFF93C5FD),
                                        ], // Mint to Sky Blue
                                      ),
                                      borderRadius: BorderRadius.vertical(
                                        top: Radius.circular(32),
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    top: 60,
                                    child: Stack(
                                      children: [
                                        Container(
                                          padding: const EdgeInsets.all(4),
                                          decoration: const BoxDecoration(
                                            color: Colors.white,
                                            shape: BoxShape.circle,
                                          ),
                                          child: CircleAvatar(
                                            radius: 65,
                                            backgroundImage: NetworkImage(
                                              model.imageUrl ??
                                                  'https://images.unsplash.com/photo-1494790108377-be9c29b29330',
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),

                                  /*Positioned(
                            right: 16,
                            top: 16,
                            child: Container(
                              decoration: BoxDecoration(
                                boxShadow: [
                                  BoxShadow(
                                    offset: Offset(0, 4),
                                    blurRadius: 6,
                                    spreadRadius: -4,
                                    color: ColorConstants.color000000.withValues(
                                      alpha: .1,
                                    ),
                                  ),
                                  BoxShadow(
                                    offset: Offset(0, 10),
                                    blurRadius: 15,
                                    spreadRadius: -3,
                                    color: ColorConstants.color000000.withValues(
                                      alpha: .1,
                                    ),
                                  ),
                                ],
                                borderRadius: BorderRadius.circular(14),
                                color: ColorConstants.colorFFFFFF,
                                border: Border.all(color: ColorConstants.colorD0FAE5),
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(14),
                                child: ImageView(
                                  width: 64,
                                  height: 64,
                                  fit: BoxFit.cover,
                                  path:
                                      'https://images.unsplash.com/photo-1494790108377-be9c29b29330',
                                ),
                              ),
                            ),
                          ),*/
                                ],
                              ),

                              const SizedBox(height: 70),

                              Text(
                                model.name ?? '',
                                style: TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF065F46),
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                model.job ?? '',
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Color(0xFF4B5563),
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              Text(
                                model.company ?? '',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Color(0xFF9CA3AF),
                                ),
                              ),

                              const SizedBox(height: 24),

                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 24,
                                ),
                                child: Column(
                                  children: [
                                    _buildContactRow(
                                      Icons.location_on_outlined,
                                      model.address ?? '',
                                    ),
                                    GestureDetector(
                                      onTap: () {
                                        CommonFunction.openCall(
                                          model.contact ?? '',
                                        );
                                      },
                                      child: _buildContactRow(
                                        isVisible: model.isContactOn ?? false,
                                        Icons.phone_outlined,
                                        model.contact ?? '',
                                      ),
                                    ),
                                    GestureDetector(
                                      onTap: () {
                                        CommonFunction.openEmail(
                                          model.email ?? '',
                                        );
                                      },
                                      child: _buildContactRow(
                                        isVisible: model.isEmailOn ?? false,
                                        Icons.mail_outline,
                                        model.email ?? "",
                                      ),
                                    ),
                                    GestureDetector(
                                      onTap: () {
                                        CommonFunction.openUrl(
                                          model.website ?? '',
                                        );
                                      },
                                      child: _buildContactRow(
                                        isVisible: model.isWebOn ?? false,
                                        Icons.language,
                                        model.website ?? '',
                                      ),
                                    ),
                                    GestureDetector(
                                      onTap: () {
                                        CommonFunction.openUrl(
                                          model.otherLink ?? '',
                                        );
                                      },
                                      child: _buildContactRow(
                                        isVisible: model.isOtherLinkOn ?? false,
                                        Icons.link,
                                        model.otherLink ?? '',
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              const SizedBox(height: 24),

                              // 4. Save Contact Button
                              Padding(
                                padding: const EdgeInsets.all(24.0),
                                child: Container(
                                  width: double.infinity,
                                  height: 56,
                                  decoration: BoxDecoration(
                                    gradient: const LinearGradient(
                                      colors: [
                                        Color(0xFF059669),
                                        Color(0xFF4B5563),
                                      ], // Green to Grey Gradient
                                    ),
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  child: ElevatedButton.icon(
                                    onPressed: () async {
                                      final vcf =
                                          await CommonFunction.generateVcf(
                                            name: model.name ?? '',
                                            phone: (model.isContactOn ?? false)
                                                ? model.contact ?? ''
                                                : '',
                                            email: (model.isEmailOn ?? false)
                                                ? model.email ?? ''
                                                : '',
                                            company: model.company ?? "",
                                            photoUrl: model.imageUrl ?? '',
                                          );

                                      CommonFunction.downloadVcfWeb(
                                        vcf,
                                        "${model.name}_Contact",
                                      );
                                    },
                                    icon: const Icon(
                                      Icons.file_download_outlined,
                                      color: Colors.white,
                                    ),
                                    label: const Text(
                                      "Save Contact",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.transparent,
                                      shadowColor: Colors.transparent,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(16),
                                      ),
                                    ),
                                  ),
                                ),
                              ),

                              Padding(
                                padding: const EdgeInsets.only(bottom: 16.0),
                                child: PoweredByText(),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
      ),
    );
  }

  Widget _buildContactRow(
    IconData icon,
    String value, {
    bool isVisible = true,
  }) {
    return Visibility(
      visible: isVisible,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10.0),
        child: Row(
          children: [
            Icon(icon, size: 20, color: const Color(0xFF059669)),
            // Teal/Green Icons
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                value,
                style: const TextStyle(fontSize: 14, color: Color(0xFF374151)),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
