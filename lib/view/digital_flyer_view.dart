import 'package:digital_business_card/constants/color_constants.dart';
import 'package:digital_business_card/helpers/common_function.dart';
import 'package:digital_business_card/provider/digital_flyer_provider.dart';
import 'package:digital_business_card/view/base_view.dart';
import 'package:digital_business_card/widgets/image_view.dart';
import 'package:digital_business_card/widgets/powered_by_text.dart';
import 'package:flutter/material.dart';

import '../constants/api_constants.dart';
import '../constants/assets_resource.dart';
import '../models/event_model.dart';
import '../services/firebase_service.dart';

class DigitalFlyerView extends StatelessWidget {
  final String? id;

  const DigitalFlyerView({super.key, this.id});

  @override
  Widget build(BuildContext context) {
    return BaseView<DigitalFlyerProvider>(
      onModelReady: (provider) {
        FirestoreService.incrementView(ApiConstants.eventCollection, id);
      },
      builder: (context, provider, _) => Scaffold(
        backgroundColor: const Color(0xFFE2E8F0),
        body: Center(
          child: (id == null || id!.isEmpty)
              ? const Center(child: Text('No Data Found'))
              : FutureBuilder(
                  future: FirestoreService.getDocument(
                    collection: ApiConstants.eventCollection,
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

                    final event = EventModel.fromFirestore(snapshot.data!);

                    return SingleChildScrollView(
                      child: Container(
                        width: 380,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(24),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black12,
                              blurRadius: 20,
                              offset: Offset(0, 10),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Stack(
                              children: [
                                ClipRRect(
                                  borderRadius: const BorderRadius.vertical(
                                    top: Radius.circular(24),
                                  ),
                                  child: ImageView(
                                    height: 200,
                                    width: double.infinity,
                                    fit: BoxFit.cover,
                                    path:
                                        event.imageUrl ??
                                        'https://images.unsplash.com/photo-1501281668745-f7f57925c3b4?auto=format&fit=crop&w=800&q=80',
                                  ),
                                ),
                                Positioned(
                                  bottom: 20,
                                  left: 20,
                                  child: Text(
                                    event.eventName ?? '',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            Padding(
                              padding: const EdgeInsets.all(20.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    "EVENT INFORMATION",
                                    style: TextStyle(
                                      color: Color(0xFFA855F7),
                                      fontWeight: FontWeight.bold,
                                      fontSize: 12,
                                    ),
                                  ),
                                  const SizedBox(height: 12),
                                  _buildInfoRow(
                                    Icons.calendar_today_outlined,
                                    CommonFunction.format(
                                      event.dateTime,
                                      pattern: 'EEEE, MMMM dd, yyyy',
                                    ),
                                  ),
                                  _buildInfoRow(
                                    Icons.access_time,
                                    CommonFunction.format(
                                      event.dateTime,
                                      pattern: 'hh:mm a',
                                    ),
                                  ),
                                  GestureDetector(
                                    onTap: () {
                                      CommonFunction.openCall(
                                        event.mobile ?? '',
                                      );
                                    },
                                    child: _buildInfoRow(
                                      Icons.phone,
                                      "${event.mobile ?? ''}",
                                    ),
                                  ),
                                  _buildInfoRow(
                                    Icons.location_on_outlined,
                                    "${event.venueName ?? ''}\n${event.address ?? ''}",
                                    isMulti: true,
                                  ),

                                  const Divider(height: 40),

                                  const Text(
                                    "About the Event",
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    event.about ?? '',
                                    style: TextStyle(
                                      color: Color(0xFF64748B),
                                      fontSize: 14,
                                      height: 1.5,
                                    ),
                                  ),

                                  const SizedBox(height: 20),
                                  const Text(
                                    "Event Highlights",
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 10),
                                  _buildHighlight(event.highlights ?? ''),

                                  const SizedBox(height: 24),

                                  const Text(
                                    "Quick Links",
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 12),
                                  GestureDetector(
                                    onTap: () {
                                      CommonFunction.openUrl(
                                        event.ticketLink ?? '',
                                      );
                                    },
                                    child: _buildLinkButton(
                                      "Get Tickets",
                                      const Color(0xFFA855F7),
                                      isPrimary: true,
                                    ),
                                  ),
                                  const SizedBox(height: 8),

                                  GestureDetector(
                                    onTap: () {
                                      CommonFunction.openUrl(
                                        event.website ?? '',
                                      );
                                    },
                                    child: _buildLinkButton(
                                      "Visit Website",
                                      const Color(0xFFF1F5F9),
                                    ),
                                  ),
                                  const SizedBox(height: 8),

                                  GestureDetector(
                                    onTap: () async {
                                      final pdfBytes =
                                          await CommonFunction.generateEventPdf(
                                            eventName: event.eventName ?? '',
                                            venueName: event.venueName ?? '',
                                            dateTime:
                                                event.dateTime ??
                                                DateTime.now(),
                                            about: event.about ?? '',
                                            highlights: event.highlights ?? '',
                                            address: event.address ?? '',
                                            mobile: event.mobile ?? '',
                                            email: event.email ?? '',
                                            website: event.website ?? '',
                                            ticketLink: event.ticketLink ?? '',
                                            instaLink: event.instaLink ?? '',
                                            fbLink: event.fbLink ?? '',
                                            twitterLink:
                                                event.tiktokLink ?? '',
                                            imageUrl: event.imageUrl ?? '',
                                          );

                                      CommonFunction.downloadPdf(
                                        pdfBytes,
                                        "event_info.pdf",
                                      );
                                    },
                                    child: Container(
                                      width: double.infinity,
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 16,
                                        vertical: 14,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Color(0xFFF1F5F9),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Text(
                                            'Save to Phone',
                                            style: TextStyle(
                                              color: Colors.black87,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),

                                          SizedBox(width: 8),

                                          Icon(
                                            Icons.save_alt_rounded,
                                            size: 16,
                                            color: Colors.black87,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 8),

                                  const SizedBox(height: 30),

                                  Visibility(
                                    visible:
                                        ((event.showFb ?? false) ||
                                        (event.showInsta ?? false) ||
                                        (event.showTikTok ?? false)),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        const Text(
                                          "Follow Us",
                                          style: TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        const SizedBox(height: 12),
                                        Row(
                                          children: [
                                            GestureDetector(
                                              onTap: () {
                                                CommonFunction.openUrl(
                                                  event.fbLink ?? '',
                                                );
                                              },
                                              child: _socialIcon(
                                                isVisible: event.showFb??false,
                                                AssetsResource.icFacebook,
                                                [
                                                  ColorConstants.color155DFC,
                                                  ColorConstants.color155DFC,
                                                ],
                                              ),
                                            ),

                                            GestureDetector(
                                              onTap: () {
                                                CommonFunction.openUrl(
                                                  event.tiktokLink ?? '',
                                                );
                                              },
                                              child: _socialIcon(
                                                isVisible: event.showTikTok??false,
                                                AssetsResource.icTikTok,
                                                [
                                                  ColorConstants.color000000,
                                                  ColorConstants.color000000,
                                                ],
                                                iconColor: ColorConstants.colorFFFFFF
                                              ),
                                            ),

                                            GestureDetector(
                                              onTap: () {
                                                CommonFunction.openUrl(
                                                  event.instaLink ?? '',
                                                );
                                              },
                                              child: _socialIcon(
                                                isVisible: event.showInsta??false,
                                                AssetsResource.icInstagram,
                                                [
                                                  ColorConstants.color9810FA,
                                                  ColorConstants.colorE60076,
                                                  ColorConstants.colorFF6900,
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 24),
                                      ],
                                    ),
                                  ),
                                  PoweredByText(),
                                  const SizedBox(height: 16),
                                  //_buildGradientButton(),
                                ],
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

  Widget _buildInfoRow(IconData icon, String text, {bool isMulti = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: isMulti
            ? CrossAxisAlignment.start
            : CrossAxisAlignment.center,
        children: [
          Icon(icon, size: 18, color: const Color(0xFFA855F7)),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontSize: 14, color: Color(0xFF334155)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHighlight(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          /* const Icon(Icons.star, size: 16, color: Colors.amber),
          const SizedBox(width: 8),*/
          Text(
            text,
            style: const TextStyle(fontSize: 13, color: Color(0xFF475569)),
          ),
        ],
      ),
    );
  }

  Widget _buildLinkButton(String label, Color color, {bool isPrimary = false}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              color: isPrimary ? Colors.white : Colors.black87,
              fontWeight: FontWeight.w600,
            ),
          ),
          Icon(
            Icons.open_in_new,
            size: 16,
            color: isPrimary ? Colors.white : Colors.black54,
          ),
        ],
      ),
    );
  }

  /*  Widget _buildGradientButton() {
    return Container(
      width: double.infinity,
      height: 56,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFA855F7), Color(0xFFEC4899)],
        ), // Purple to Pink
        borderRadius: BorderRadius.circular(16),
      ),
      child: Center(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: const [
            Icon(Icons.file_download_outlined, color: Colors.white),
            SizedBox(width: 8),
            Text(
              "Save to Phone",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ],
        ),
      ),
    );
  }*/

  Widget _socialIcon(String icon, List<Color> colors,{bool isVisible = true,Color? iconColor,}) {
    return Visibility(
      visible: isVisible,
      child: Container(
        margin: EdgeInsets.only(right: 12),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: LinearGradient(colors: colors),
        ),
        child: ImageView(path: icon,color: iconColor,),
      ),
    );
  }
}
