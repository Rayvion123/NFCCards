import 'package:digital_business_card/constants/assets_resource.dart';
import 'package:digital_business_card/helpers/common_function.dart';
import 'package:digital_business_card/helpers/shared_pref.dart';
import 'package:digital_business_card/provider/profile_provider.dart';
import 'package:digital_business_card/routes.dart';
import 'package:digital_business_card/view/base_view.dart';
import 'package:digital_business_card/widgets/image_view.dart';
import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:go_router/go_router.dart';
import 'package:package_info_plus/package_info_plus.dart';
import '../constants/color_constants.dart';
import '../enums/view_state.dart';
import '../helpers/extensions.dart';
import '../widgets/common_dialog_view.dart';
import '../widgets/custom_bottom_sheet.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseView<ProfileProvider>(
      onModelReady: (provider) async {
        await provider.loadStats();
      },
      builder: (context, provider, _) => Scaffold(
        body: provider.state == ViewState.busy
            ? const Center(child: CircularProgressIndicator())
            : SingleChildScrollView(
                child: Column(
                  children: [
                    const SizedBox(height: 72),
                    // Profile Image & Info
                    Center(
                      child: Column(
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: LinearGradient(
                                colors: [
                                  ColorConstants.color2B7FFF,
                                  ColorConstants.colorAD46FF,
                                ],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                            ),
                            padding: EdgeInsets.all(24),
                            child: ImageView(path: AssetsResource.icProfile2),
                          ),
                          const SizedBox(height: 16),
                          const Text("Super Admin").regular(
                            fontSize: 20,
                            color: ColorConstants.color101828,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            SharedPref.prefs?.getString(SharedPref.email) ?? '',
                          ).regular(
                            fontSize: 16,
                            color: ColorConstants.color4A5565,
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 32),

                    // Stats Section
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24.0),
                      child: Row(
                        children: [
                          _buildStatCard(
                            '${provider.totalCard}',
                            'cards'.tr(),
                            ColorConstants.colorEFF6FF,
                          ),
                          const SizedBox(width: 12),
                          _buildStatCard(
                            CommonFunction.formatNumber(provider.totalViews),
                            'views'.tr(),
                            ColorConstants.colorFAF5FF,
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 32),

                    // Settings List
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 24.0),
                      child: Column(
                        children: [
                          GestureDetector(
                            onTap: () {
                              context.pushNamed(AppPaths.homeView);
                            },
                            child: _buildMenuTile(
                              AssetsResource.icCards2,
                              'cards'.tr(),
                              ColorConstants.colorAD46FF,
                              badge: "${provider.totalCard}",
                            ),
                          ),
                          /*_buildMenuTile(
                      AssetsResource.icAnalytics,
                      'analytics'.tr(),
                      ColorConstants.color00C950,
                    ),*/
                        ],
                      ),
                    ),

                    const SizedBox(height: 24),

                    // Logout Button
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24.0),
                      child: GestureDetector(
                        onTap: () {
                          CustomBottomSheet.show(
                            context: context,
                            isDismissible: true,
                            enableDrag: true,
                            child: CommonDialogView(
                              title: 'logout_'.tr(),
                              subTitle: 'are_you_sure_you_want_to_logout'.tr(),
                              icon: SizedBox(
                                width: 48,
                                height: 48,
                                child: ImageView(
                                  path: AssetsResource.icLogout,
                                  color: Theme.of(context).primaryColor,
                                ),
                              ),
                              okayButtonText: 'yes'.tr(),
                              okayButtonClick: () {
                                context.pop();
                                provider.logout(context);
                              },
                              okayTextColor: ColorConstants.colorFFFFFF,
                              okayButtonColor: Theme.of(context).primaryColor,
                              okayButtonBorderColor: Theme.of(
                                context,
                              ).primaryColor,
                            ),
                          );
                        },
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFF1F1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              ImageView(path: AssetsResource.icLogout),
                              const SizedBox(width: 8),
                              Text(
                                'logout'.tr(),
                              ).regular(fontSize: 16, color: Colors.red),
                            ],
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 24),

                    FutureBuilder<PackageInfo>(
                      future: PackageInfo.fromPlatform(),
                      builder: (context, snapshot) {
                        if (!snapshot.hasData)
                          return CircularProgressIndicator();

                        final info = snapshot.data!;
                        return Text(
                          '${'version'.tr()} ${info.version} (${info.buildNumber})',
                        ).regular(
                          fontSize: 12,
                          color: ColorConstants.color4A5565,
                        );
                      },
                    ),

                    const SizedBox(height: 40),
                  ],
                ),
              ),
      ),
    );
  }

  // Stat Card Widget
  Widget _buildStatCard(String value, String label, Color bgColor) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Text(
              value,
            ).regular(fontSize: 22, color: ColorConstants.color101828),
            const SizedBox(height: 4),
            Text(
              label,
            ).regular(fontSize: 12, color: ColorConstants.color4A5565),
          ],
        ),
      ),
    );
  }

  // Menu Tile Widget
  Widget _buildMenuTile(
    String iconPath,
    String title,
    Color iconColor, {
    String? badge,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: ColorConstants.color4A5565.withOpacity(0.1)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: iconColor,
              borderRadius: BorderRadius.circular(8),
            ),
            child: ImageView(path: iconPath),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              title,
            ).regular(fontSize: 16, color: ColorConstants.color101828),
          ),
          if (badge != null)
            Container(
              padding: const EdgeInsets.all(6),
              decoration: const BoxDecoration(
                color: Colors.red,
                shape: BoxShape.circle,
              ),
              child: Text(
                badge,
                style: const TextStyle(color: Colors.white, fontSize: 10),
              ),
            ),
          const SizedBox(width: 8),
          Icon(
            Icons.chevron_right,
            color: ColorConstants.color4A5565.withOpacity(0.5),
          ),
        ],
      ),
    );
  }
}
