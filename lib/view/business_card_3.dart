import 'package:flutter/material.dart';

import '../constants/dimension_constants.dart';

class BusinessCard3 extends StatelessWidget {
  final String? id;

  const BusinessCard3({super.key, this.id});

  @override
  Widget build(BuildContext context) {
    const Color primaryGreen = Color(0xFF7B9971);
    const Color lightGreenBg = Color(0xFFDDE7D8);

    return Scaffold(
      backgroundColor: lightGreenBg,
      body: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: DimensionConstants.maxWidth),

        child: Stack(
          children: [
            Positioned.fill(
              child: Column(
                mainAxisSize: MainAxisSize.min,

                children: [
                  Container(
                    color: primaryGreen,
                    padding: EdgeInsets.only(
                      left: 24.0,
                      right: 24.0,
                      top: MediaQuery.of(context).padding.top + 24,
                      bottom: 100.0,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            // Logo Placeholder
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(16),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black12,
                                    blurRadius: 10,
                                  ),
                                ],
                              ),
                              child: const Icon(
                                Icons.eco,
                                color: primaryGreen,
                                size: 40,
                              ),
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: const [
                                Text(
                                  "Larana, Inc.",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  "Your Trusted Partner",
                                  style: TextStyle(
                                    color: Colors.white70,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: 40),
                        const Text(
                          "Avery Davis",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 36,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        const Text(
                          "Director",
                          style: TextStyle(color: Colors.white70, fontSize: 18),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            Positioned(
              top: 280,
              left: 20,
              right: 20,
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    _buildContactRow(
                      Icons.phone,
                      "Phone",
                      "+123-456-7890",
                      primaryGreen,
                    ),
                    _buildContactRow(
                      Icons.email,
                      "Email",
                      "avery@larana.com",
                      primaryGreen,
                    ),
                    _buildContactRow(
                      Icons.language,
                      "Website",
                      "www.reallygreatsn/averytsite.com",
                      primaryGreen,
                    ),
                    _buildContactRow(
                      Icons.link,
                      "Linkedin",
                      "linkedin.com/in/averydavis",
                      primaryGreen,
                    ),
                    _buildContactRow(
                      Icons.home,
                      "Address",
                      "123 Anywhere St., Any City",
                      primaryGreen,
                    ),

                    const SizedBox(height: 20),

                    // Save Contact Button
                    SizedBox(
                      width: double.infinity,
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
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: primaryGreen,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 0,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContactRow(
    IconData icon,
    String label,
    String value,
    Color color,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, size: 20, color: color),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(fontSize: 10, color: Colors.grey),
                ),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
