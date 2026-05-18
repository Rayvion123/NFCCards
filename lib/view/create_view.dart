import 'package:digital_business_card/routes.dart';
import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:go_router/go_router.dart';

import '../constants/assets_resource.dart';
import '../constants/color_constants.dart';
import '../helpers/extensions.dart';
import '../widgets/image_view.dart';

class CreateView extends StatelessWidget {
  const CreateView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorConstants.colorFFFFFF,
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 72),
            // Header
            Text(
              'create_new_card'.tr(),
            ).regular(fontSize: 16, color: ColorConstants.color101828),
            const SizedBox(height: 8),
            Text(
              'choose_card_type'.tr(),
            ).regular(fontSize: 16, color: ColorConstants.color4A5565),

            const SizedBox(height: 24),

            // Vertical List of Cards
            GestureDetector(
              onTap: () {
                context.push(AppPaths.createBusinessCardView);
              },
              child: _buildListCard(
                AssetsResource.icBusiness2,
                'business_card'.tr(),
                'business_desc'.tr(),
                ColorConstants.color2B7FFF,
              ),
            ),
            GestureDetector(
              onTap: () {
                context.push(AppPaths.createPetInfo);
              },
              child: _buildListCard(
                AssetsResource.icPet,
                'pet_card'.tr(),
                'pet_desc'.tr(),
                ColorConstants.colorFE9A00,
              ),
            ),
            GestureDetector(
              onTap: () {
                context.push(AppPaths.createInfluencerCardView);
              },
              child: _buildListCard(
                AssetsResource.icInfluencer,
                'influencer_card'.tr(),
                'influencer_desc'.tr(),
                ColorConstants.colorAD46FF,
              ),
            ),
            GestureDetector(
              onTap: () {
                context.push(AppPaths.createVenueInfoView);
              },
              child: _buildListCard(
                AssetsResource.icVenue,
                'venue_card'.tr(),
                'venue_desc'.tr(),
                ColorConstants.color00C950,
              ),
            ),
            GestureDetector(
              onTap: () {
                context.push(AppPaths.createEventFlyerView);
              },
              child: _buildListCard(
                AssetsResource.icFlyer,
                'flyer_card'.tr(),
                'flyer_desc'.tr(),
                ColorConstants.colorFB2C36,
              ),
            ),
            GestureDetector(
              onTap: () {
                context.push(AppPaths.createReviewCardView);
              },
              child: _buildListCard(
                AssetsResource.icReview,
                'review_card'.tr(),
                'review_desc'.tr(),
                ColorConstants.colorF0B100,
              ),
            ),
            GestureDetector(
              onTap: () {
                context.push(AppPaths.createLinksView);
              },
              child: _buildListCard(
                AssetsResource.icLink,
                'links_card'.tr(),
                'links_desc'.tr(),
                ColorConstants.color615FFF,
              ),
            ),

            const SizedBox(height: 24),

            // Help Section
            _buildHelpSection(),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  // Vertical Card Builder
  Widget _buildListCard(
    String iconPath,
    String title,
    String desc,
    Color iconBg,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: ColorConstants.colorFFFFFF,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: ColorConstants.color4A5565.withOpacity(0.1)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: iconBg,
              borderRadius: BorderRadius.circular(12),
            ),
            child: ImageView(path: iconPath),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                ).regular(fontSize: 16, color: ColorConstants.color101828),
                const SizedBox(height: 4),
                Text(
                  desc,
                ).regular(fontSize: 14, color: ColorConstants.color4A5565),
              ],
            ),
          ),
          Icon(Icons.add, color: ColorConstants.color4A5565.withOpacity(0.5)),
        ],
      ),
    );
  }

  // Bottom Help Section
  Widget _buildHelpSection() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: ColorConstants.color615FFF.withOpacity(0.05),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'need_help'.tr(),
          ).regular(fontSize: 16, color: ColorConstants.color101828),
          const SizedBox(height: 10),
          Text(
            'help_desc'.tr(),
          ).regular(fontSize: 14, color: ColorConstants.color4A5565),
        ],
      ),
    );
  }
}
