import 'package:digital_business_card/constants/color_constants.dart';
import 'package:digital_business_card/widgets/image_view.dart';
import 'package:flutter/material.dart';

import '../constants/dimension_constants.dart';

class BusinessCard1 extends StatelessWidget {
  final String? id;

  const BusinessCard1({super.key, this.id});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorConstants.businessCardBg,
      body: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: DimensionConstants.maxWidth),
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
                            child: const CircleAvatar(
                              radius: 65,
                              backgroundImage: NetworkImage(
                                'https://images.unsplash.com/photo-1494790108377-be9c29b29330',
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    Positioned(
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
                    ),
                  ],
                ),

                const SizedBox(height: 70),

                // 2. Name and Title Section
                const Text(
                  "Alexandra Morgan",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF065F46),
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  "Senior Product Designer",
                  style: TextStyle(
                    fontSize: 16,
                    color: Color(0xFF4B5563),
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const Text(
                  "InnovateTech Solutions",
                  style: TextStyle(fontSize: 14, color: Color(0xFF9CA3AF)),
                ),

                const SizedBox(height: 24),

                // 3. Contact Details List
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    children: [
                      _buildContactRow(
                        Icons.location_on_outlined,
                        "123 Innovation Drive, San Francisco, CA 94102",
                      ),
                      _buildContactRow(
                        Icons.phone_outlined,
                        "+1 (555) 123-4567",
                      ),
                      _buildContactRow(
                        Icons.mail_outline,
                        "alexandra.morgan@innovatetech.com",
                      ),
                      _buildContactRow(Icons.language, "www.innovatetech.com"),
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
                      onPressed: () {},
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
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildContactRow(IconData icon, String value) {
    return Padding(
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
    );
  }
}
