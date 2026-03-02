import 'package:digital_business_card/helpers/common_function.dart';
import 'package:flutter/material.dart';

import '../constants/api_constants.dart';
import '../models/venue_model.dart';
import '../services/firebase_service.dart';

class VenueInfoView extends StatelessWidget {
  final String? id;

  const VenueInfoView({super.key, this.id});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FB),
      body: (id == null || id!.isEmpty)
          ? const Center(child: Text('No Data Found'))
          : FutureBuilder(
        future: FirestoreService.getDocument(
          collection: ApiConstants.venueCollection,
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

          final venueModel = VenueModel.fromFirestore(snapshot.data!);

          return SingleChildScrollView(
            child: Column(
              children: [
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.fromLTRB(20, 60, 20, 30),
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xFF8B5CF6), Color(0xFF3B82F6)],
                      // Purple to Blue
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.vertical(
                      bottom: Radius.circular(24),
                    ),
                  ),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.network(
                          venueModel.imageUrl ?? '',
                          width: 50,
                          height: 50,
                          fit: BoxFit.cover,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Text(
                        venueModel.programName ?? '',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        venueModel.venueName ?? '',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1F2937),
                        ),
                      ),
                      const SizedBox(height: 20),

                      _buildIconRow(
                        Icons.location_on_outlined,
                        venueModel.address ?? '',
                      ),
                      GestureDetector(
                        onTap: () {
                          CommonFunction.openCall(venueModel.mobile);
                        },
                        child: _buildIconRow(
                          Icons.phone_outlined,
                          venueModel.mobile ?? '',
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          CommonFunction.openEmail(venueModel.email);
                        },
                        child: _buildIconRow(
                          Icons.email_outlined,
                          venueModel.email ?? '',
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          if (venueModel.website != null) {
                            CommonFunction.openUrl(venueModel.website!);
                          }
                        },
                        child: _buildIconRow(
                          Icons.language,
                          venueModel.website ?? '',
                        ),
                      ),

                      const SizedBox(height: 24),

                      _buildInfoCard(
                        icon: Icons.access_time,
                        title: "Event Date",
                        color: const Color(0xFFF3F0FF),
                        child: Column(
                          children: [
                            /*  _buildTimeRow(
                                  "Weekdays:",
                                  "10:00 AM - 8:00 PM",
                                ),
                                _buildTimeRow(
                                  "Weekends:",
                                  "9:00 AM - 10:00 PM",
                                ),
                                const Divider(height: 24),*/
                            Row(
                              children: [
                                Text(
                                  CommonFunction.format(
                                    venueModel.dateTime,
                                    pattern: 'MMM dd, yyyy',
                                  ),
                                  style: TextStyle(
                                    color: Colors.blue,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 16),

                      /*_buildInfoCard(
                            icon: Icons.local_parking,
                            title: "Parking Information",
                            color: const Color(0xFFECFDF5),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  "On-site parking available",
                                  style: TextStyle(fontSize: 14),
                                ),
                                const Text(
                                  "Capacity: 200+ spaces",
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.grey,
                                  ),
                                ),
                                const Text(
                                  "Rate: \$5 per hour | \$20 daily max",
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.grey,
                                  ),
                                ),
                                const SizedBox(height: 12),
                                Row(
                                  children: const [
                                    Icon(
                                      Icons.check,
                                      size: 16,
                                      color: Colors.green,
                                    ),
                                    SizedBox(width: 4),
                                    Text(
                                      "Free parking for event ticket holders",
                                      style: TextStyle(
                                        color: Colors.green,
                                        fontSize: 13,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          
                          const SizedBox(height: 30),*/
                      _buildActionButton(
                        "Stall Information",

                        const Color(0xFFA855F7),
                        Icons.info_outline, onPressed: () {
                        if (venueModel.stallLink != null) {
                          CommonFunction.openUrl(venueModel.stallLink!);
                        }
                      },
                      ),
                      const SizedBox(height: 12),
                      _buildActionButton(
                        "Venue Map",
                        const Color(0xFF4F46E5),
                        Icons.map_outlined, onPressed: () {
                        if (venueModel.mapLink != null) {
                          CommonFunction.openUrl(venueModel.mapLink!);
                        }
                      },
                      ),
                      /* const SizedBox(height: 12),
                          _buildOutlineButton(
                            "Save to Phone",
                            Icons.file_download_outlined,
                          ),*/
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildIconRow(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Icon(icon, size: 20, color: const Color(0xFF6366F1)),
          const SizedBox(width: 12),
          Expanded(
            child: Text(text, style: const TextStyle(color: Color(0xFF4B5563))),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoCard({
    required IconData icon,
    required String title,
    required Color color,
    required Widget child,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 20, color: Colors.indigo),
              const SizedBox(width: 8),
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }

  Widget _buildTimeRow(String label, String time) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.grey)),
          Text(time),
        ],
      ),
    );
  }

  Widget _buildActionButton(String label, Color color, IconData icon,
      {required VoidCallback onPressed}) {
    return SizedBox(
      width: double.infinity,
      height: 54,
      child: ElevatedButton.icon(
        onPressed: onPressed,
        icon: Icon(icon, color: Colors.white),
        label: Text(
          label,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 0,
        ),
      ),
    );
  }

  Widget _buildOutlineButton(String label, IconData icon) {
    return SizedBox(
      width: double.infinity,
      height: 54,
      child: OutlinedButton.icon(
        onPressed: () {},
        icon: Icon(icon),
        label: Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
        style: OutlinedButton.styleFrom(
          side: const BorderSide(color: Color(0xFFE5E7EB)),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }
}
