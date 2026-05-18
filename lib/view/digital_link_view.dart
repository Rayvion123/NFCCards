import 'package:digital_business_card/helpers/common_function.dart';
import 'package:digital_business_card/view/base_view.dart';
import 'package:digital_business_card/widgets/image_view.dart';
import 'package:digital_business_card/widgets/powered_by_text.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../constants/api_constants.dart';
import '../constants/dimension_constants.dart';
import '../helpers/extensions.dart';
import '../models/digital_model.dart';
import '../provider/digital_link_provider.dart';
import '../services/firebase_service.dart';

class DigitalLinksView extends StatelessWidget {
  final String? id;

  const DigitalLinksView({super.key, this.id});

  @override
  Widget build(BuildContext context) {
    return BaseView<DigitalLinkProvider>(
      onModelReady: (provider) {
        FirestoreService.incrementView(ApiConstants.digitalCollection, id);
      },
      builder: (context, provider, _) => Scaffold(
        backgroundColor: const Color(0xFFF8F9FB),
        body: (id == null || id!.isEmpty)
            ? const Center(child: Text('No Data Found'))
            : FutureBuilder(
                future: FirestoreService.getDocument(
                  collection: ApiConstants.digitalCollection,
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

                  final DigitalModel digital = DigitalModel.fromJson(
                    data,
                    snapshot.data!.id,
                  );

                  return Center(
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        maxWidth: DimensionConstants.maxWidth,
                      ),
                      child: Column(
                        children: [
                          Expanded(
                            child: SingleChildScrollView(
                              child: Column(
                                children: [
                                  Container(
                                    width: double.infinity,
                                    padding: const EdgeInsets.symmetric(vertical: 40),
                                    decoration: const BoxDecoration(
                                      gradient: LinearGradient(
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                        colors: [
                                          Color(0xFF43546D),
                                          Color(0xFF2D3748),
                                        ], // Deep slate gradient
                                      ),
                                    ),
                                    child: Column(
                                      children: [
                                        digital.imageUrl == null
                                            ? CircleAvatar(
                                                radius: 50,
                                                backgroundColor: Color(0xFFEDF2F7),
                                                child: Text(
                                                  digital.name.initials,
                                                  style: TextStyle(
                                                    fontSize: 24,
                                                    color: Color(0xFF4A5568),
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                              )
                                            : ImageView(
                                                path: digital.imageUrl!,
                                                circleCrop: true,
                                                radius: 50,
                                              ),
                                        const SizedBox(height: 16),
                                        Text(
                                          digital.name ?? '',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 22,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        Text(
                                          digital.job ?? '',
                                          style: TextStyle(
                                            color: Colors.white70,
                                            fontSize: 14,
                                          ),
                                        ),
                                        const SizedBox(height: 8),
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            Icon(
                                              Icons.location_on,
                                              color: Colors.white70,
                                              size: 14,
                                            ),
                                            SizedBox(width: 4),
                                            Text(
                                              digital.address ?? '',
                                              style: TextStyle(
                                                color: Colors.white70,
                                                fontSize: 12,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),

                                  Padding(
                                    padding: const EdgeInsets.all(24.0),
                                    child: Text(
                                      "Passionate about creating beautiful digital experiences. Let's connect and collaborate on something amazing.",
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        color: Colors.blueGrey[600],
                                        fontSize: 15,
                                        height: 1.5,
                                      ),
                                    ),
                                  ),

                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 20,
                                    ),
                                    child: Column(
                                      children: [
                                        GestureDetector(
                                          onTap: () {
                                            CommonFunction.openUrl(
                                              digital.website ?? '',
                                            );
                                          },
                                          child: _buildLinkCard(
                                            Icons.language,
                                            const Color(0xFF4A5568),
                                            "Website",
                                            digital.website ?? '',
                                            digital.isWebOn ?? false,
                                          ),
                                        ),
                                        GestureDetector(
                                          onTap: () {
                                            CommonFunction.openEmail(
                                              digital.email ?? '',
                                            );
                                          },
                                          child: _buildLinkCard(
                                            Icons.email,
                                            const Color(0xFFE11D48),
                                            "Email",
                                            digital.email ?? '',
                                            digital.isEmailOn ?? false,
                                          ),
                                        ),
                                        GestureDetector(
                                          onTap: () {
                                            CommonFunction.openUrl(
                                              digital.github ?? '',
                                            );
                                          },
                                          child: _buildLinkCard(
                                            Icons.code,
                                            const Color(0xFF1F2937),
                                            "GitHub",
                                            digital.github ?? '',
                                            digital.isGitHubOn ?? false,
                                          ),
                                        ),
                                        GestureDetector(
                                          onTap: () {
                                            CommonFunction.openUrl(
                                              digital.twitter ?? '',
                                            );
                                          },
                                          child: _buildLinkCard(
                                            Icons.flutter_dash,
                                            const Color(0xFF0EA5E9),
                                            "Twitter",
                                            digital.twitter ?? '',
                                            digital.isTwitterOn ?? false,
                                          ),
                                        ),
                                        GestureDetector(
                                          onTap: () {
                                            CommonFunction.openUrl(
                                              digital.linkedIn ?? '',
                                            );
                                          },
                                          child: _buildLinkCard(
                                            Icons.link,
                                            const Color(0xFF0077B5),
                                            "LinkedIn",
                                            digital.linkedIn ?? '',
                                            digital.isLinkedInOn ?? false,
                                          ),
                                        ),
                                        GestureDetector(
                                          onTap: () {
                                            CommonFunction.openCall(
                                              digital.contact ?? '',
                                            );
                                          },
                                          child: _buildLinkCard(
                                            Icons.phone,
                                            const Color(0xFF10B981),
                                            "Phone",
                                            digital.contact ?? '',
                                            digital.isContactOn ?? false,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),


                                ],
                              ),
                            ),
                          ),
                          const SizedBox(height: 24),
                          PoweredByText(),
                          const SizedBox(height: 16),
                        ],
                      ),
                    ),
                  );
                },
              ),
      ),
    );
  }

  // Reusable Link Card Builder
  Widget _buildLinkCard(
    IconData icon,
    Color iconBg,
    String title,
    String subtitle,
    bool isVisible,
  ) {
    return Visibility(
      visible: isVisible,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFFF9FAFB), // Very light grey background
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.white),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: iconBg,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: Colors.white, size: 20),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF374151),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 13,
                      color: Color(0xFF2563EB),
                      decoration: TextDecoration.underline,
                      decorationColor: Color(0xFF2563EB),
                      decorationThickness: 1,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
