import 'package:flutter/material.dart';
import '../constants/color_constants.dart';
import '../constants/dimension_constants.dart';

class BusinessCard2 extends StatelessWidget {
  final String? id;

  const BusinessCard2({super.key, this.id});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorConstants.businessCardBg,
      body: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: DimensionConstants.maxWidth),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric( horizontal: 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // 1. Main Vertical Card Container
                Container(

                  decoration: BoxDecoration(
                    color: const Color(0xFFF3EEE7), // Light beige
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.1),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [

                      Container(
                        height: 280,
                        width: double.infinity,
                        decoration: const BoxDecoration(
                          color: Color(0xFFC5B19D), // Tan color
                          borderRadius: BorderRadius.vertical(
                            top: Radius.circular(20),
                          ),
                        ),
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            // Decorative Wave Patterns
                            _buildDecorativeWaves(),
                            // Circular Profile Image
                            Container(
                              padding: const EdgeInsets.all(4),
                              decoration: const BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                              ),
                              child: const CircleAvatar(
                                radius: 85,
                                backgroundImage: NetworkImage(
                                  'https://images.unsplash.com/photo-1573496359142-b8d87734a5a2',
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      // --- Bottom Section: Professional Details ---
                      Padding(
                        padding: const EdgeInsets.all(24.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            const Text(
                              "Olivia Wilson",
                              style: TextStyle(
                                fontSize: 32,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF3B2F2F),
                              ),
                            ),
                            const SizedBox(height: 8),
                            // Occupation Badge
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xFFE8DED3),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: const Text(
                                "Civil Engineering",
                                style: TextStyle(
                                  color: Color(0xFF5A4A42),
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                            const SizedBox(height: 20),
                            // Company Info
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: const [
                                Icon(
                                  Icons.business_center_outlined,
                                  size: 20,
                                  color: Colors.black87,
                                ),
                                SizedBox(width: 8),
                                Text(
                                  "Engineering Solutions Inc.",
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                            const Padding(
                              padding: EdgeInsets.symmetric(vertical: 20),
                              child: Divider(
                                thickness: 1,
                                color: Color(0xFFD2C1B0),
                              ),
                            ),

                            // Contact Details
                            _buildContactItem(
                              Icons.phone_outlined,
                              "123-456-7890",
                            ),
                            _buildContactItem(
                              Icons.location_on_outlined,
                              "123 Anywhere St., Any City",
                            ),
                            _buildContactItem(
                              Icons.mail_outline,
                              "hello@reallygreatsite.com",
                            ),
                            _buildContactItem(
                              Icons.language,
                              "www.reallygreatsite.com",
                            ),
                            _buildContactItem(
                              Icons.link,
                              "linkedin.com/in/oliviawilson",
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 30),

                // 2. Action Button
                SizedBox(
                  width: 200,
                  child: ElevatedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.download, size: 18),
                    label: const Text("Save Contact"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFC5B19D),
                      //
                      foregroundColor: const Color(0xFF3B2F2F),
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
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

  Widget _buildContactItem(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        // Left aligned for readability
        children: [
          Icon(icon, size: 18, color: const Color(0xFF5A4A42)),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontSize: 14, color: Colors.black87),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDecorativeWaves() {
    return Opacity(
      opacity: 0.15,
      child: Icon(Icons.waves, size: 180, color: Colors.white.withOpacity(0.9)),
    );
  }
}
