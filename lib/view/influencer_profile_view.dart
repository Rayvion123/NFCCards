import 'package:digital_business_card/helpers/common_function.dart';
import 'package:digital_business_card/models/influencer_model.dart';
import 'package:digital_business_card/provider/influencer_provider.dart';
import 'package:digital_business_card/view/base_view.dart';
import 'package:digital_business_card/widgets/image_view.dart';
import 'package:digital_business_card/widgets/powered_by_text.dart';
import 'package:flutter/material.dart';

import '../constants/api_constants.dart';
import '../services/firebase_service.dart';

class InfluencerProfileView extends StatelessWidget {
  final String? id;

  const InfluencerProfileView({super.key, this.id});

  @override
  Widget build(BuildContext context) {
    return BaseView<InfluencerProvider>(
      onModelReady: (provider) {
        FirestoreService.incrementView(ApiConstants.influencerCollection, id);
      },
      builder: (context, provider, _) => Scaffold(
        backgroundColor: Colors.white,
        body: (id == null || id!.isEmpty)
            ? const Center(child: Text('No Data Found'))
            : FutureBuilder(
                future: FirestoreService.getDocument(
                  collection: ApiConstants.influencerCollection,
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

                  final model = InfluencerModel.fromFirestore(snapshot.data!);

                  return Column(
                    children: [
                      Expanded(
                        child: SingleChildScrollView(
                          child: Column(
                            children: [
                              // 1. Header Gradient & Profile Section
                              Container(
                                width: double.infinity,
                                padding: const EdgeInsets.only(
                                  top: 60,
                                  bottom: 40,
                                ),
                                decoration: const BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      Color(0xFFBD59F3),
                                      Color(0xFFF04AB2),
                                    ],
                                    // Purple to Pink
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                  ),
                                ),
                                child: Column(
                                  children: [
                                    CircleAvatar(
                                      radius: 65,
                                      backgroundColor: Colors.white,
                                      child: ImageView(
                                        circleCrop: true,
                                        radius: 62,
                                        path:
                                            model.imageUrl ??
                                            'https://images.unsplash.com/photo-1494790108377-be9c29b29330',
                                      ),
                                    ),
                                    const SizedBox(height: 16),
                                    Text(
                                      model.name ?? '',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 22,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    Text(
                                      model.username ?? '',
                                      style: TextStyle(
                                        color: Colors.white70,
                                        fontSize: 16,
                                      ),
                                    ),
                                    const SizedBox(height: 16),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 20,
                                        vertical: 8,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Colors.white.withOpacity(0.3),
                                        borderRadius: BorderRadius.circular(25),
                                      ),
                                      child: Text(
                                        model.niche ?? '',
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              // 2. Stats Bar
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 20,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.05),
                                      blurRadius: 10,
                                      offset: const Offset(0, 5),
                                    ),
                                  ],
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: [
                                    _buildStatItem(
                                      model.followers ?? '0',
                                      "Followers",
                                      isVisible: model.showFollowers ?? false,
                                    ),
                                    _buildStatItem(
                                      model.engagement ?? '0',
                                      "Engagement",
                                      isVisible: model.showEngagement ?? false,
                                    ),
                                    _buildStatItem(
                                      model.profileViews ?? '0',
                                      "Avg Views",
                                      isVisible:
                                          model.showAverageViews ?? false,
                                    ),
                                  ],
                                ),
                              ),

                              Padding(
                                padding: const EdgeInsets.all(24.0),
                                child: Column(
                                  children: [
                                    // 3. Bio Description
                                     Text(
                                      model.bio ?? '',
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        fontSize: 16,
                                        color: Color(0xFF4B5563),
                                        height: 1.5,
                                      ),
                                    ),

                                    const SizedBox(height: 32),

                                    Wrap(
                                      runSpacing: 12,
                                      children: [
                                        Visibility(
                                          visible: model.showInsta ?? false,
                                          child: GestureDetector(
                                            onTap: () {
                                              CommonFunction.openInstagram(
                                                model.insta ?? '',
                                              );
                                            },
                                            child: _buildSocialCard(
                                              context,
                                              "Instagram",
                                              Icons.camera_alt,
                                              [
                                                Color(0xFFBD59F3),
                                                Color(0xFFF04AB2),
                                              ],
                                            ),
                                          ),
                                        ),

                                        Visibility(
                                          visible: model.showTikTok ?? false,
                                          child: GestureDetector(
                                            onTap: () {
                                              CommonFunction.openTikTok(
                                                model.tiktok ?? '',
                                              );
                                            },
                                            child: _buildSocialCard(
                                              context,
                                              "TikTok",
                                              Icons.music_note,
                                              [
                                                Color(0xFF121212),
                                                Color(0xFF121212),
                                              ],
                                            ),
                                          ),
                                        ),

                                        Visibility(
                                          visible: model.showYoutube ?? false,
                                          child: GestureDetector(
                                            onTap: () {
                                              CommonFunction.openYoutube(
                                                model.youtube ?? '',
                                              );
                                            },
                                            child: _buildSocialCard(
                                              context,
                                              "YouTube",
                                              Icons.play_arrow,
                                              [Colors.red, Colors.red],
                                            ),
                                          ),
                                        ),

                                        Visibility(
                                          visible: model.showFacebook ?? false,
                                          child: GestureDetector(
                                            onTap: () {
                                              CommonFunction.openFacebook(
                                                model.facebook ?? '',
                                              );
                                            },
                                            child: _buildSocialCard(
                                              context,
                                              "Facebook",
                                              Icons.facebook,
                                              [
                                                Color(0xFF1877F2),
                                                Color(0xFF1877F2),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),

                                    const SizedBox(height: 12),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 24.0),

                        child: PoweredByText(),
                      ),
                    ],
                  );
                },
              ),
      ),
    );
  }

  Widget _buildStatItem(String value, String label, {bool isVisible = true}) {
    return Visibility(
      visible: isVisible,
      child: Column(
        children: [
          Text(
            value,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          Text(label, style: const TextStyle(color: Colors.grey, fontSize: 14)),
        ],
      ),
    );
  }

  Widget _buildSocialCard(
    BuildContext context,
    String name,
    IconData icon,
    List<Color> colors,
  ) {
    return Container(
      height: 100,
      margin: EdgeInsets.only(right: 12),
      width: MediaQuery.of(context).size.width * .3,
      decoration: BoxDecoration(
        gradient: colors.length > 1 ? LinearGradient(colors: colors) : null,
        color: colors.length == 1 ? colors[0] : null,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: Colors.white, size: 30),
          const SizedBox(height: 8),
          Text(
            name,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
