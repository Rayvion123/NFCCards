import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:digital_business_card/models/business_hour.dart';
import 'package:digital_business_card/view/base_view.dart';
import 'package:digital_business_card/widgets/powered_by_text.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import '../constants/api_constants.dart';
import '../constants/assets_resource.dart';
import '../constants/color_constants.dart';
import '../helpers/common_function.dart';
import '../helpers/extensions.dart';
import '../models/review_model.dart';
import '../provider/business_review_provider.dart';
import '../services/firebase_service.dart';
import '../widgets/image_view.dart';

class BusinessReviewView extends StatelessWidget {
  final String? id;

  const BusinessReviewView({super.key, this.id});

  @override
  Widget build(BuildContext context) {
    return BaseView<BusinessReviewProvider>(
      onModelReady: (provider) {
        FirestoreService.incrementView(ApiConstants.reviewCollection, id);
      },
      builder: (context, provider, _) => Scaffold(
        backgroundColor: const Color(0xFFF3F4F6),
        body: Center(
          child: (id == null || id!.isEmpty)
              ? Text('No Data Found')
              : FutureBuilder<DocumentSnapshot<Map<String, dynamic>>>(
                  future: FirestoreService.getDocument(
                    collection: ApiConstants.reviewCollection,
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

                    final reviewModel = ReviewModel.fromMap(
                      data,
                      snapshot.data!.id,
                    );

                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20.0),
                      child: Container(
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: const Color(0xFFFAF9F6),
                          // Off-white cream background
                          borderRadius: BorderRadius.circular(24),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.1),
                              blurRadius: 20,
                              offset: const Offset(0, 10),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(24),
                              decoration: BoxDecoration(
                                borderRadius: const BorderRadius.vertical(
                                  top: Radius.circular(24),
                                ),
                                image: DecorationImage(
                                  image: NetworkImage(
                                    reviewModel.imageUrl ?? '',
                                  ),
                                  fit: BoxFit.cover,
                                ),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    reviewModel.businessName ?? '',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    reviewModel.tagline ?? '',
                                    style: TextStyle(
                                      color: Colors.white70,
                                      fontSize: 14,
                                    ),
                                  ),
                                  const SizedBox(height: 12),
                                  Row(
                                    children: [
                                      ...List.generate(
                                        5,
                                        (index) => const Icon(
                                          Icons.star,
                                          color: Colors.amber,
                                          size: 18,
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      const Text(
                                        "4.8 (127 reviews)",
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 14,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),

                            // 2. Business Details Section
                            Padding(
                              padding: const EdgeInsets.all(24.0),
                              child: Column(
                                children: [
                                  _buildDetailRow(
                                    Icons.location_on_outlined,
                                    reviewModel.address ?? '',
                                  ),
                                  const SizedBox(height: 16),
                                  GestureDetector(
                                    onTap: (){
                                      CommonFunction.openCall(reviewModel.mobile);
                                    },
                                    child: _buildDetailRow(
                                      Icons.phone_outlined,
                                      reviewModel.mobile ?? '',
                                    ),
                                  ),
                                  const SizedBox(height: 16),
                                  GestureDetector(
                                    onTap: (){
                                      CommonFunction.openEmail(reviewModel.email);
                                    },
                                    child: _buildDetailRow(
                                      Icons.mail_outline,
                                      reviewModel.email ?? '',
                                    ),
                                  ),
                                  const SizedBox(height: 16),
                                  _buildDetailRow(
                                    Icons.access_time,
                                    buildWorkingHoursText(reviewModel.hours),
                                    isMultiLine: true,
                                  ),
                                ],
                              ),
                            ),


                            Visibility(
                              visible:
                                  ((reviewModel.showFb ?? false) ||
                                  (reviewModel.showTikTok ?? false) ||
                                  (reviewModel.showInsta ?? false)),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 8.0,
                                    ),
                                    child: Divider(color: Colors.grey.shade300),
                                  ),
                                  Padding(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 24,
                                    ),
                                    child: Text('Connect With Us').regular(
                                      fontSize: 14,
                                      color: ColorConstants.color62748E,
                                    ),
                                  ),
                                  SizedBox(height: 12),

                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 24,
                                    ),
                                    child: Wrap(
                                      runSpacing: 12,
                                      children: [
                                        GestureDetector(
                                          onTap: () {
                                            CommonFunction.openUrl(
                                              reviewModel.fbLink!,
                                            );
                                          },
                                          child: socialMediaButton(
                                            AssetsResource.icFb,
                                            reviewModel.showFb ?? false,
                                          ),
                                        ),
                                        GestureDetector(
                                          onTap: () {
                                            CommonFunction.openUrl(
                                              reviewModel.instaLink!,
                                            );
                                          },
                                          child: socialMediaButton(
                                            AssetsResource.icInsta,
                                            reviewModel.showInsta ?? false,
                                          ),
                                        ),
                                        GestureDetector(
                                          onTap: () {
                                            CommonFunction.openUrl(
                                              reviewModel.tiktokLink!,
                                            );
                                          },
                                          child: socialMediaButton(
                                            AssetsResource.icTikTok,
                                            reviewModel.showTikTok ?? false,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  SizedBox(height: 24),
                                ],
                              ),
                            ),
                            // 3. Action Button
                            Padding(
                              padding: const EdgeInsets.only(
                                left: 24,
                                right: 24,
                                bottom: 24,
                              ),
                              child: SizedBox(
                                width: double.infinity,
                                height: 56,
                                child: ElevatedButton.icon(
                                  onPressed: () {
                                    CommonFunction.openUrl(
                                      reviewModel.reviewLink ?? '',
                                    );
                                  },
                                  icon: const Icon(
                                    Icons.star_border,
                                    color: Colors.white,
                                  ),
                                  label: const Text(
                                    "Reviews & Feedback",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: const Color(0xFF1A2B44),
                                    // Darker Navy
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    elevation: 0,
                                  ),
                                ),
                              ),
                            ),

                            PoweredByText(),
                            SizedBox(height: 16),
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

  Widget _buildDetailRow(
    IconData icon,
    String text, {
    bool isMultiLine = false,
  }) {
    return Row(
      crossAxisAlignment: isMultiLine
          ? CrossAxisAlignment.start
          : CrossAxisAlignment.center,
      children: [
        Icon(icon, size: 20, color: const Color(0xFF801538)),
        // Deep Red/Maroon icons
        const SizedBox(width: 16),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 14,
              color: Color(0xFF4B5563),
              height: 1.4,
            ),
          ),
        ),
      ],
    );
  }

  String buildWorkingHoursText(List<BusinessHour> hours) {
    List<String> lines = [];

    for (var h in hours) {
      if (!h.isOpen || h.open == null || h.close == null) {
        lines.add("${h.day}: Closed");
        continue;
      }

      lines.add("${h.day}: ${formatTime(h.open!)} - ${formatTime(h.close!)}");
    }

    return lines.join("\n");
  }

  String formatTime(TimeOfDay time) {
    final now = DateTime.now();
    final dt = DateTime(now.year, now.month, now.day, time.hour, time.minute);
    return DateFormat.jm().format(dt); // 9:00 AM
  }

  Widget socialMediaButton(String icon, bool isVisible) {
    return Visibility(
      visible: isVisible,
      child: Container(
        margin: EdgeInsets.only(right: 12),
        height: 40,
        width: 40,
        padding: EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: ColorConstants.colorF1F5F9,
          borderRadius: BorderRadius.circular(10),
        ),
        child: ImageView(path: icon),
      ),
    );
  }
}
