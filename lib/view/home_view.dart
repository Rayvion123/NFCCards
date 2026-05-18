import 'package:digital_business_card/constants/color_constants.dart';
import 'package:digital_business_card/helpers/extensions.dart';
import 'package:digital_business_card/widgets/image_view.dart';
import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:go_router/go_router.dart';

import '../constants/assets_resource.dart';
import '../enums/card_type.dart';
import '../routes.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 72),
            _buildTopLogo(),
            const SizedBox(height: 16),
            Text(
              'app_title'.tr(),
            ).regular(fontSize: 16, color: ColorConstants.color101828),
            const SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Text(
                'app_subtitle'.tr(),
                textAlign: TextAlign.center,
              ).regular(fontSize: 16, color: ColorConstants.color4A5565),
            ),
            const SizedBox(height: 34),
            Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Text(
                  'quick_access'.tr(),
                ).regular(fontSize: 16, color: ColorConstants.color101828),
              ),
            ),
            const SizedBox(height: 18),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              padding: const EdgeInsets.only(
                left: 24.0,
                right: 24.0,
                bottom: 24.0,
              ),
              crossAxisSpacing: 15,
              mainAxisSpacing: 15,
              childAspectRatio: 1.3,
              children: [
                GestureDetector(
                  onTap: () {
                    context.push(
                      AppPaths.cardsListView,
                      extra: CardType.business,
                    );
                  },
                  child: _buildCard(
                    AssetsResource.icBusiness2,
                    'business_card'.tr(),
                    ColorConstants.color2B7FFF,
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    context.push(AppPaths.cardsListView, extra: CardType.pet);
                  },
                  child: _buildCard(
                    AssetsResource.icPet,
                    'pet_card'.tr(),
                    ColorConstants.colorFE9A00,
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    context.push(
                      AppPaths.cardsListView,
                      extra: CardType.influencer,
                    );
                  },
                  child: _buildCard(
                    AssetsResource.icInfluencer,
                    'influencer_card'.tr(),
                    ColorConstants.colorAD46FF,
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    context.push(AppPaths.cardsListView, extra: CardType.venue);
                  },
                  child: _buildCard(
                    AssetsResource.icVenue,
                    'venue_card'.tr(),
                    ColorConstants.color00C950,
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    context.push(AppPaths.cardsListView, extra: CardType.event);
                  },
                  child: _buildCard(
                    AssetsResource.icFlyer,
                    'flyer_card'.tr(),
                    ColorConstants.colorFB2C36,
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    context.push(
                      AppPaths.cardsListView,
                      extra: CardType.review,
                    );
                  },
                  child: _buildCard(
                    AssetsResource.icReview,
                    'review_card'.tr(),
                    ColorConstants.colorF0B100,
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    context.push(
                      AppPaths.cardsListView,
                      extra: CardType.digital,
                    );
                  },
                  child: _buildCard(
                    AssetsResource.icLink,
                    'links_card'.tr(),
                    ColorConstants.color615FFF,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Common Card Widget
  Widget _buildCard(String iconPath, String title, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: ColorConstants.colorFFFFFF,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: ColorConstants.color000000.withValues(alpha: 0.1),
            blurRadius: 2,
            spreadRadius: -1,
            offset: const Offset(0, 1),
          ),
          BoxShadow(
            color: ColorConstants.color000000.withValues(alpha: 0.1),
            blurRadius: 3,
            spreadRadius: 0,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(12),
            ),
            child: ImageView(path: iconPath),
          ),
          const SizedBox(height: 12),
          Text(title).regular(fontSize: 16, color: ColorConstants.color101828),
        ],
      ),
    );
  }

  Widget _buildTopLogo() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [ColorConstants.color2B7FFF, ColorConstants.color9810FA],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: ImageView(path: AssetsResource.icBusiness),
    );
  }
}
