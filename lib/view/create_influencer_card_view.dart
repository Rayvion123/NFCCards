import 'package:digital_business_card/enums/view_state.dart';
import 'package:digital_business_card/helpers/extensions.dart';
import 'package:digital_business_card/provider/create_influencer_card_provider.dart';
import 'package:digital_business_card/view/base_view.dart';
import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import '../constants/color_constants.dart';
import '../helpers/common_textfield.dart';
import '../models/influencer_model.dart';
import '../widgets/common_appbar.dart';
import '../widgets/common_image_placeholder.dart';
import '../widgets/custom_switch.dart';
import '../widgets/primary_button.dart';

class CreateInfluencerCardView extends StatefulWidget {
  final InfluencerModel? influencerModel;

  const CreateInfluencerCardView({super.key, this.influencerModel});

  @override
  State<CreateInfluencerCardView> createState() =>
      _CreateInfluencerCardViewState();
}

class _CreateInfluencerCardViewState extends State<CreateInfluencerCardView> {
  // Controllers
  final _formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final usernameController = TextEditingController();
  final nicheController = TextEditingController();
  final bioController = TextEditingController();
  final emailController = TextEditingController();
  final followersController = TextEditingController();
  final engagementController = TextEditingController();
  final viewsController = TextEditingController();
  final instaController = TextEditingController();
  final tiktokController = TextEditingController();
  final youtubeController = TextEditingController();
  final facebookController = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.influencerModel != null) {
      nameController.text = widget.influencerModel!.name ?? '';
      usernameController.text = widget.influencerModel!.username ?? '';
      nicheController.text = widget.influencerModel!.niche ?? '';
      bioController.text = widget.influencerModel!.bio ?? '';
      emailController.text = widget.influencerModel!.email ?? '';
      followersController.text = widget.influencerModel!.followers ?? '';
      engagementController.text = widget.influencerModel!.engagement ?? '';
      viewsController.text = widget.influencerModel!.profileViews ?? '';
      instaController.text = widget.influencerModel!.insta ?? '';
      tiktokController.text = widget.influencerModel!.tiktok ?? '';
      youtubeController.text = widget.influencerModel!.youtube ?? '';
      facebookController.text = widget.influencerModel!.facebook ?? '';
    }
  }

  @override
  Widget build(BuildContext context) {
    return BaseView<CreateInfluencerCardProvider>(
      onModelReady: (provider) {
        if (widget.influencerModel != null) {
          provider.docId = widget.influencerModel!.id;
          provider.image = widget.influencerModel!.imageUrl;
          provider.showEmail = widget.influencerModel?.showEmail ?? false;
          provider.showFollowers =
              widget.influencerModel?.showFollowers ?? false;
          provider.showEngagement =
              widget.influencerModel?.showEngagement ?? false;
          provider.showAverageViews =
              widget.influencerModel?.showAverageViews ?? false;
          provider.showInsta = widget.influencerModel?.showInsta ?? false;
          provider.showTikTok = widget.influencerModel?.showTikTok ?? false;
          provider.showYoutube = widget.influencerModel?.showYoutube ?? false;
          provider.showFacebook = widget.influencerModel?.showFacebook ?? false;
        }
      },
      builder: (context, provider, _) => Scaffold(
        backgroundColor: const Color(0xFFF8F9FB),
        appBar: CommonAppBar(
          title: 'create_influencer_card'.tr(),
          centerTitle: false,
        ),
        body: Form(
          key: _formKey,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Profile Information Section
                _buildHeaderLabel('profile_information'.tr()),

                Text(
                  'profile_photo'.tr(),
                ).regular(fontSize: 14, color: ColorConstants.color101828),
                const SizedBox(height: 12),
                Row(
                  children: [
                    CommonImagePlaceholder(image: provider.image),
                    const SizedBox(width: 16),
                    ElevatedButton.icon(
                      onPressed: () async {
                        await provider.selectPhoto(context);
                      },
                      icon: const Icon(
                        Icons.cloud_upload_outlined,
                        size: 20,
                        color: Colors.white,
                      ),
                      label: Text(
                        'upload_photo'.tr(),
                      ).medium(color: ColorConstants.colorFFFFFF),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: ColorConstants.color2B7FFF,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                  ],
                ),

                Divider(height: 40, color: ColorConstants.colorE5E7EB),

                _buildFieldLabel('full_name'.tr()),
                CommonTextField(
                  controller: nameController,
                  hintText: "Enter Name",
                  textCapitalization: TextCapitalization.words,
                  textInputAction: TextInputAction.next,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'please_enter_name'.tr();
                    }

                    return null;
                  },
                ),

                _buildFieldLabel('username'.tr()),
                CommonTextField(
                  controller: usernameController,
                  hintText: "@alexrivera",
                  textInputAction: TextInputAction.next,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'please_enter_username'.tr();
                    }
                    return null;
                  },
                ),

                _buildFieldLabel('niche_category'.tr()),
                CommonTextField(
                  controller: nicheController,
                  hintText: 'hint_niche'.tr(),
                  textInputAction: TextInputAction.next,
                  textCapitalization: TextCapitalization.words,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter category';
                    }
                    return null;
                  },
                ),

                _buildFieldLabel('bio'.tr()),
                CommonTextField(
                  controller: bioController,
                  hintText: 'hint_bio'.tr(),
                  maxLines: 4,
                  textInputAction: TextInputAction.newline,
                  keyboardType: TextInputType.multiline,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter bio';
                    }
                    return null;
                  },
                ),

                _buildFieldLabel('email'.tr()),
                CommonTextField(
                  controller: emailController,
                  hintText: "Enter Email",
                  textInputAction: TextInputAction.next,
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) {
                    if (provider.showEmail &&
                        (value == null || value.trim().isEmpty)) {
                      return 'Please enter email';
                    } else if (provider.showEmail &&
                        value != null &&
                        value.isNotEmpty &&
                        !value.isValidEmail) {
                      return 'invalid_email'.tr();
                    }

                    return null;
                  },
                  suffix: CustomSwitch(
                    value: provider.showEmail,
                    onChanged: (value) {
                      provider.showEmail = value;
                    },
                  ),
                ),

                // Stats Section
                _buildFieldLabel('followers'.tr()),
                CommonTextField(
                  controller: followersController,
                  hintText: "1.2M",
                  keyboardType: TextInputType.text,
                  textInputAction: TextInputAction.next,
                  textCapitalization: TextCapitalization.characters,
                  validator: (value) {
                    if (provider.showFollowers &&
                        (value == null || value.trim().isEmpty)) {
                      return 'Please enter followers';
                    }
                    return null;
                  },
                  suffix: CustomSwitch(
                    value: provider.showFollowers,
                    onChanged: (value) {
                      provider.showFollowers = value;
                    },
                  ),
                ),

                _buildFieldLabel('engagement_rate'.tr()),
                CommonTextField(
                  controller: engagementController,
                  hintText: "8.5%",
                  keyboardType: TextInputType.text,
                  textInputAction: TextInputAction.next,

                  validator: (value) {
                    if (provider.showEngagement &&
                        (value == null || value.trim().isEmpty)) {
                      return 'Please enter engagement rate';
                    }

                    return null;
                  },
                  suffix: CustomSwitch(
                    value: provider.showEngagement,
                    onChanged: (value) {
                      provider.showEngagement = value;
                    },
                  ),
                ),

                _buildFieldLabel('average_views'.tr()),
                CommonTextField(
                  controller: viewsController,
                  hintText: "500K",
                  keyboardType: TextInputType.text,
                  textInputAction: TextInputAction.next,
                  textCapitalization: TextCapitalization.characters,
                  validator: (value) {
                    if (provider.showAverageViews &&
                        (value == null || value.trim().isEmpty)) {
                      return 'Please enter average views';
                    }
                    return null;
                  },
                  suffix: CustomSwitch(
                    value: provider.showAverageViews,
                    onChanged: (bool value) {
                      provider.showAverageViews = value;
                    },
                  ),
                ),

                const SizedBox(height: 32),

                // Social Media Section
                _buildHeaderLabel('social_media'.tr()),

                _buildFieldLabel('insta_username'.tr()),
                CommonTextField(
                  controller: instaController,
                  hintText: "alexrivera",
                  textInputAction: TextInputAction.next,
                  validator: (value) {
                    if (provider.showInsta &&
                        (value == null || value.trim().isEmpty)) {
                      return 'Please enter Instagram username';
                    }
                    return null;
                  },
                  suffix: CustomSwitch(
                    value: provider.showInsta,
                    onChanged: (value) {
                      provider.showInsta = value;
                    },
                  ),
                ),

                _buildFieldLabel('tiktok_username'.tr()),
                CommonTextField(
                  controller: tiktokController,
                  hintText: "alexrivera",
                  textInputAction: TextInputAction.next,
                  validator: (value) {
                    if (provider.showTikTok &&
                        (value == null || value.trim().isEmpty)) {
                      return 'Please enter TikTok username';
                    }
                    return null;
                  },
                  suffix: CustomSwitch(
                    value: provider.showTikTok,
                    onChanged: (value) {
                      provider.showTikTok = value;
                    },
                  ),
                ),

                _buildFieldLabel('yt_channel'.tr()),
                CommonTextField(
                  controller: youtubeController,
                  hintText: "alexrivera",
                  textInputAction: TextInputAction.done,
                  validator: (value) {
                    if (provider.showYoutube &&
                        (value == null || value.trim().isEmpty)) {
                      return 'Please enter YouTube channel';
                    }
                    return null;
                  },
                  suffix: CustomSwitch(
                    value: provider.showYoutube,
                    onChanged: (value) {
                      provider.showYoutube = value;
                    },
                  ),
                ),

                _buildFieldLabel('Facebook Username'),
                CommonTextField(
                  controller: facebookController,
                  hintText: "alexrivera",
                  textInputAction: TextInputAction.done,
                  validator: (value) {
                    if (provider.showFacebook &&
                        (value == null || value.trim().isEmpty)) {
                      return 'Please enter Facebook username';
                    }
                    return null;
                  },
                  suffix: CustomSwitch(
                    value: provider.showFacebook,
                    onChanged: (value) {
                      provider.showFacebook = value;
                    },
                  ),
                ),

                const SizedBox(height: 24),

                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: PrimaryButton(
                    isLoading: provider.state == ViewState.busy,
                    onClick: () async {
                      if (_formKey.currentState!.validate()) {
                        context.hideKeyboard();
                        await provider.saveCard(
                          context,
                          name: nameController.text.trim(),
                          username: usernameController.text.trim(),
                          niche: nicheController.text.trim(),
                          bio: bioController.text.trim(),
                          email: emailController.text.trim(),
                          followers: followersController.text.trim(),
                          engagement: engagementController.text.trim(),
                          views: viewsController.text.trim(),
                          insta: instaController.text.trim(),
                          tiktok: tiktokController.text.trim(),
                          youtube: youtubeController.text.trim(),
                          facebook: facebookController.text.trim(),
                        );
                      }
                    },
                    title: widget.influencerModel == null
                        ? 'Save Card'
                        : 'Update Card',
                  ),
                ),

                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Header Style (Purple-ish background label)
  Widget _buildHeaderLabel(String text) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F3FF), // Light purple background
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(text).bold(fontSize: 16, color: const Color(0xFF1E1B4B)),
    );
  }

  Widget _buildFieldLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(top: 16, bottom: 8),
      child: Text(text).regular(fontSize: 14, color: const Color(0xFF374151)),
    );
  }
}
