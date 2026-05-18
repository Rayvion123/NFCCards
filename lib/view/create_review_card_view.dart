import 'package:digital_business_card/models/review_model.dart';
import 'package:digital_business_card/provider/create_review_provider.dart';
import 'package:digital_business_card/view/base_view.dart';
import 'package:digital_business_card/widgets/custom_switch.dart';
import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import '../constants/color_constants.dart';
import '../enums/view_state.dart';
import '../helpers/common_textfield.dart';
import '../helpers/extensions.dart';
import '../widgets/business_hours_widget.dart';
import '../widgets/common_appbar.dart';
import '../widgets/common_image_placeholder.dart';
import '../widgets/primary_button.dart';

class CreateReviewCardView extends StatefulWidget {
  final ReviewModel? reviewModel;

  const CreateReviewCardView({super.key, this.reviewModel});

  @override
  State<CreateReviewCardView> createState() => _CreateReviewCardViewState();
}

class _CreateReviewCardViewState extends State<CreateReviewCardView> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  // Controllers as per the reference image
  final businessNameController = TextEditingController();
  final taglineController = TextEditingController();
  final addressController = TextEditingController();
  final mobileController = TextEditingController();
  final emailController = TextEditingController();
  final websiteController = TextEditingController();
  final fbLinkController = TextEditingController();
  final instaLinkController = TextEditingController();
  final tiktokLinkController = TextEditingController();
  final reviewLinkController = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.reviewModel != null) {
      businessNameController.text = widget.reviewModel?.businessName ?? '';
      taglineController.text = widget.reviewModel!.tagline ?? '';
      addressController.text = widget.reviewModel!.address ?? '';
      mobileController.text = widget.reviewModel!.mobile ?? '';
      emailController.text = widget.reviewModel!.email ?? '';
      websiteController.text = widget.reviewModel!.website ?? '';
      fbLinkController.text = widget.reviewModel!.fbLink ?? '';
      instaLinkController.text = widget.reviewModel!.instaLink ?? '';
      tiktokLinkController.text = widget.reviewModel!.tiktokLink ?? '';
      reviewLinkController.text = widget.reviewModel!.reviewLink ?? '';
    }
  }

  @override
  void dispose() {
    businessNameController.dispose();
    taglineController.dispose();
    addressController.dispose();
    mobileController.dispose();
    emailController.dispose();
    websiteController.dispose();
    fbLinkController.dispose();
    instaLinkController.dispose();
    tiktokLinkController.dispose();
    reviewLinkController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BaseView<CreateReviewProvider>(
      onModelReady: (provider) {
        if (widget.reviewModel != null) {
          provider.docId = widget.reviewModel!.id;
          provider.image = widget.reviewModel!.imageUrl;
          provider.hours = widget.reviewModel!.hours;
          provider.showFb = widget.reviewModel!.showFb ?? true;
          provider.showInsta = widget.reviewModel!.showInsta ?? true;
          provider.showTikTok = widget.reviewModel!.showTikTok ?? true;
        }
      },
      builder: (context, provider, _) => Scaffold(
        backgroundColor: ColorConstants.colorFFFFFF,
        appBar: CommonAppBar(
          title: 'business_information'.tr(),
          centerTitle: false,
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Basic Info
                _buildLabel('name_of_business'.tr()),
                CommonTextField(
                  controller: businessNameController,
                  hintText: 'hint_business_name'.tr(),
                  textCapitalization: TextCapitalization.words,
                  textInputAction: TextInputAction.next,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter business name';
                    }
                    return null;
                  },
                ),

                _buildLabel('tag_line'.tr()),
                CommonTextField(
                  controller: taglineController,
                  hintText: 'hint_tagline'.tr(),
                  textInputAction: TextInputAction.next,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter tagline';
                    }
                    return null;
                  },
                ),

                // Business Photo Section
                _buildLabel('business_photo'.tr()),
                const SizedBox(height: 8),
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

                // Contact & Details
                _buildLabel('address'.tr()),
                CommonTextField(
                  controller: addressController,
                  hintText: 'hint_address'.tr(),
                  maxLines: 2,
                  textInputAction: TextInputAction.newline,
                  keyboardType: TextInputType.multiline,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter address';
                    }
                    return null;
                  },
                ),

                _buildLabel('mobile'.tr()),
                CommonTextField(
                  controller: mobileController,
                  hintText: 'hint_mobile'.tr(),
                  keyboardType: TextInputType.phone,
                  textInputAction: TextInputAction.next,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter mobile number';
                    }
                    return null;
                  },
                ),

                _buildLabel('email'.tr()),
                CommonTextField(
                  controller: emailController,
                  hintText: 'enter_email'.tr(),
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.next,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter email';
                    } else if (!value.isValidEmail) {
                      return 'Invalid email';
                    }
                    return null;
                  },
                ),

                _buildLabel('website'.tr()),
                CommonTextField(
                  controller: websiteController,
                  hintText: 'hint_website'.tr(),
                  keyboardType: TextInputType.url,
                  textInputAction: TextInputAction.next,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter website';
                    } else if (!value.isValidWebsite) {
                      return 'Invalid website';
                    }
                    return null;
                  },
                ),

                _buildLabel('Business Hours'),
                BusinessHoursWidget(hours: provider.hours),

                _buildLabel('fb_link'.tr()),
                CommonTextField(
                  controller: fbLinkController,
                  hintText: "https://facebook.com/abccoffee",
                  keyboardType: TextInputType.url,
                  textInputAction: TextInputAction.next,
                  validator: (value) {
                    if (provider.showFb && (value == null || value.trim().isEmpty)) {
                      return 'Please enter Facebook link';
                    } else if ( provider.showFb && value != null &&
                        value.isNotEmpty &&
                        !value.isValidWebsite) {
                      return 'Invalid Facebook link';
                    }
                    return null;
                  },
                  suffix: CustomSwitch(
                    value: provider.showFb,
                    onChanged: (value) {
                      provider.showFb = value;
                    },
                  ),
                ),

                _buildLabel('insta_link'.tr()),
                CommonTextField(
                  controller: instaLinkController,
                  hintText: "https://instagram.com/abccoffee",
                  keyboardType: TextInputType.url,
                  textInputAction: TextInputAction.next,
                  validator: (value) {
                     if (provider.showInsta && (value == null || value.trim().isEmpty)) {
                      return 'Please enter Instagram link';
                    } else
                    if (value != null &&
                        value.isNotEmpty &&
                        !value.isValidWebsite) {
                      return 'Invalid Instagram link';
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

                _buildLabel('tiktok_link'.tr()),
                CommonTextField(
                  controller: tiktokLinkController,
                  hintText: "https://tiktok.com/@abccoffee",
                  keyboardType: TextInputType.url,
                  textInputAction: TextInputAction.next,
                  validator: (value) {
                     if (provider.showTikTok && (value == null || value.trim().isEmpty)) {
                      return 'Please enter TikTok link';
                    } else
                    if (provider.showTikTok && value != null &&
                        value.isNotEmpty &&
                        !value.isValidWebsite) {
                      return 'Invalid TikTok link';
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

                _buildLabel('review_feedback_link'.tr()),
                CommonTextField(
                  controller: reviewLinkController,
                  hintText: 'hint_review_link'.tr(),
                  keyboardType: TextInputType.url,
                  textInputAction: TextInputAction.done,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter review link';
                    } else if (!value.isValidWebsite) {
                      return 'Invalid review link';
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 40),

                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: PrimaryButton(
                    onClick: () async {
                      if (_formKey.currentState!.validate()) {
                        context.hideKeyboard();

                        await provider.saveCard(
                          context,
                          businessNameController.text.trim(),
                          taglineController.text.trim(),
                          addressController.text.trim(),
                          mobileController.text.trim(),
                          emailController.text.trim(),
                          websiteController.text.trim(),
                          fbLinkController.text.trim(),
                          instaLinkController.text.trim(),
                          tiktokLinkController.text.trim(),
                          reviewLinkController.text.trim(),
                        );
                      }
                    },
                    title: widget.reviewModel == null
                        ? 'Save Card'
                        : 'Update Card',
                    isLoading: provider.state == ViewState.busy,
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

  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(top: 20, bottom: 8),
      child: Text(
        text,
      ).regular(fontSize: 14, color: ColorConstants.color101828),
    );
  }
}
