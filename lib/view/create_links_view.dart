import 'package:digital_business_card/enums/view_state.dart';
import 'package:digital_business_card/models/digital_model.dart';
import 'package:digital_business_card/provider/create_links_provider.dart';
import 'package:digital_business_card/view/base_view.dart';
import 'package:digital_business_card/widgets/common_image_placeholder.dart';
import 'package:digital_business_card/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import '../constants/color_constants.dart';
import '../helpers/common_textfield.dart';
import '../helpers/extensions.dart';
import '../widgets/common_appbar.dart';

class CreateLinksView extends StatefulWidget {
  final DigitalModel? digitalModel;

  const CreateLinksView({super.key, this.digitalModel});

  @override
  State<CreateLinksView> createState() => _CreateLinksViewState();
}

class _CreateLinksViewState extends State<CreateLinksView> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  // Controllers
  final nameController = TextEditingController();
  final jobController = TextEditingController();
  final addressController = TextEditingController();
  final contactController = TextEditingController();
  final websiteController = TextEditingController();
  final emailController = TextEditingController();
  final linkedInController = TextEditingController();
  final githubController = TextEditingController();
  final twitterController = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.digitalModel != null) {
      nameController.text = widget.digitalModel!.name ?? '';
      jobController.text = widget.digitalModel!.job ?? '';
      addressController.text = widget.digitalModel!.address ?? '';
      contactController.text = widget.digitalModel!.contact ?? '';
      websiteController.text = widget.digitalModel!.website ?? '';
      emailController.text = widget.digitalModel!.email ?? '';
      linkedInController.text = widget.digitalModel!.linkedIn ?? '';
      githubController.text = widget.digitalModel!.github ?? '';
      twitterController.text = widget.digitalModel!.twitter ?? '';
    }
  }

  @override
  void dispose() {
    nameController.dispose();
    jobController.dispose();
    addressController.dispose();
    contactController.dispose();
    websiteController.dispose();
    emailController.dispose();
    linkedInController.dispose();
    githubController.dispose();
    twitterController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BaseView<CreateLinksProvider>(
      onModelReady: (provider) {
        if (widget.digitalModel != null) {
          provider.docId = widget.digitalModel!.id;
          provider.image = widget.digitalModel!.imageUrl;
          provider.isContactOn = widget.digitalModel?.isContactOn ?? true;
          provider.isWebOn = widget.digitalModel?.isWebOn ?? true;
          provider.isEmailOn = widget.digitalModel?.isEmailOn ?? true;
          provider.isLinkedInOn = widget.digitalModel?.isLinkedInOn ?? true;
          provider.isGitHubOn = widget.digitalModel?.isGitHubOn ?? true;
          provider.isTwitterOn = widget.digitalModel?.isTwitterOn ?? true;
        }
      },
      builder: (context, provider, _) => Scaffold(
        backgroundColor: const Color(0xFFF8F9FB),
        appBar: CommonAppBar(
          title: 'business_card_editor'.tr(),
          centerTitle: false,
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildSectionWrapper(
                  label: 'card_holder_photo'.tr(),
                  child: Row(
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
                ),

                _buildSectionWrapper(
                  label: 'card_holder_name'.tr(),
                  child: CommonTextField(
                    controller: nameController,
                    hintText: 'hint_full_name'.tr(),
                    textCapitalization: TextCapitalization.words,
                    textInputAction: TextInputAction.next,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'please_enter_name'.tr();
                      }
                      return null;
                    },
                  ),
                ),

                _buildSectionWrapper(
                  label: 'job_position'.tr(),
                  child: CommonTextField(
                    controller: jobController,
                    hintText: 'hint_job'.tr(),
                    textCapitalization: TextCapitalization.words,
                    textInputAction: TextInputAction.next,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'please_enter_job'.tr();
                      }
                      return null;
                    },
                  ),
                ),

                _buildSectionWrapper(
                  label: 'address'.tr(),
                  child: CommonTextField(
                    controller: addressController,
                    hintText: 'hint_address'.tr(),
                    maxLines: 2,
                    textCapitalization: TextCapitalization.words,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'please_enter_address'.tr();
                      }
                      return null;
                    },
                  ),
                ),

                _buildFieldWithToggle(
                  'contact_number'.tr(),
                  contactController,
                  'hint_contact'.tr(),
                  provider.isContactOn,
                  (val) => provider.isContactOn = val,
                  keyboardType: TextInputType.phone,
                  textInputAction: TextInputAction.next,
                  validator: (String? value) {
                    if (provider.isContactOn &&
                        (value == null || value.isEmpty)) {
                      return 'please_enter_contact'.tr();
                    }
                    return null;
                  },
                ),
                _buildFieldWithToggle(
                  'website_link'.tr(),
                  websiteController,
                  'hint_website'.tr(),
                  provider.isWebOn,
                  (val) => provider.isWebOn = val,
                  keyboardType: TextInputType.url,
                  textInputAction: TextInputAction.next,
                  validator: (String? value) {
                    if (provider.isWebOn && (value == null || value.isEmpty)) {
                      return 'please_enter_website'.tr();
                    } else if (provider.isWebOn && !value!.isValidWebsite) {
                      return 'please_enter_valid_url'.tr();
                    }
                    return null;
                  },
                ),
                _buildFieldWithToggle(
                  'email'.tr(),
                  emailController,
                  'enter_email'.tr(),
                  provider.isEmailOn,
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.next,
                  (val) => provider.isEmailOn = val,
                  validator: (value) {
                    if (provider.isEmailOn && (value == null || value.isEmpty)) {
                      return 'please_enter_email'.tr();
                    } else if (provider.isEmailOn &&  !value!.isValidEmail) {
                      return 'invalid_email'.tr();
                    }
                    return null;
                  },
                ),
                _buildFieldWithToggle(
                  'linked_in'.tr(),
                  linkedInController,
                  'hint_linkedin'.tr(),
                  provider.isLinkedInOn,
                  (val) => provider.isLinkedInOn = val,
                  keyboardType: TextInputType.url,
                  textInputAction: TextInputAction.next,
                  validator: (String? value) {
                    if (provider.isLinkedInOn && (value == null || value.isEmpty)) {
                      return 'please_enter_linkedin'.tr();
                    } else if (provider.isLinkedInOn && !value!.isValidWebsite) {
                      return 'please_enter_valid_url'.tr();
                    }
                    return null;
                  },
                ),
                _buildFieldWithToggle(
                  'github'.tr(),
                  githubController,
                  'hint_github'.tr(),
                  provider.isGitHubOn,
                  (val) => provider.isGitHubOn = val,
                  keyboardType: TextInputType.url,
                  textInputAction: TextInputAction.next,
                  validator: (String? value) {
                    if (provider.isGitHubOn && (value == null || value.isEmpty)) {
                      return 'please_enter_github'.tr();
                    } else if (provider.isGitHubOn && !value!.isValidWebsite) {
                      return 'please_enter_valid_url'.tr();
                    }
                    return null;
                  },
                ),
                _buildFieldWithToggle(
                  'twitter'.tr(),
                  twitterController,
                  'hint_twitter'.tr(),
                  provider.isTwitterOn,
                  (val) => provider.isTwitterOn = val,
                  keyboardType: TextInputType.url,
                  textInputAction: TextInputAction.done,
                  validator: (String? value) {
                    if ( provider.isTwitterOn && (value == null || value.isEmpty)) {
                      return 'please_enter_twitter'.tr();
                    } else if (provider.isTwitterOn && !value!.isValidWebsite) {
                      return 'please_enter_valid_url'.tr();
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 32),

                // Save Button
                PrimaryButton(
                  width: double.infinity,
                  title: widget.digitalModel == null
                      ? 'Save Card'
                      : 'Update Card',
                  isLoading: provider.state == ViewState.busy,
                  onClick: () async {
                    if (_formKey.currentState!.validate()) {
                      context.hideKeyboard();
                      await provider.saveCard(
                        context,
                        name: nameController.text.trim(),
                        job: jobController.text.trim(),
                        address: addressController.text.trim(),
                        contact: contactController.text.trim(),
                        website: websiteController.text.trim(),
                        email: emailController.text.trim(),
                        linkedIn: linkedInController.text.trim(),
                        github: githubController.text.trim(),
                        twitter: twitterController.text.trim(),
                      );
                    }
                  },
                ),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Wrapper for fields WITH toggle
  Widget _buildFieldWithToggle(
    String label,
    TextEditingController controller,
    String hint,
    bool isEnabled,
    Function(bool) onToggle, {
    TextInputType keyboardType = TextInputType.text,
    TextInputAction textInputAction = TextInputAction.none,
    TextCapitalization textCapitalization = TextCapitalization.none,
    String? Function(String?)? validator,
  }) {
    return _buildSectionWrapper(
      label: label,
      child: CommonTextField(
        controller: controller,
        keyboardType: keyboardType,
        textInputAction: textInputAction,
        textCapitalization: textCapitalization,
        hintText: hint,
        validator: validator,
        fillColor: isEnabled
            ? null
            : ColorConstants.color4A5565.withValues(alpha: 0.05),
        suffix: Padding(
          padding: const EdgeInsets.only(right: 8.0),
          child: Transform.scale(
            scale: 0.8,
            child: Switch(
              value: isEnabled,
              onChanged: onToggle,
              activeThumbColor: ColorConstants.color2B7FFF,
              inactiveThumbColor: ColorConstants.color4A5565,
              inactiveTrackColor: ColorConstants.color4A5565.withAlpha(100),
            ),
          ),
        ),
      ),
    );
  }

  // Common UI Wrapper
  Widget _buildSectionWrapper({required String label, required Widget child}) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label).semiBold(fontSize: 13, color: ColorConstants.color101828),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }
}
