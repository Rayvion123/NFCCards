import 'package:digital_business_card/provider/create_business_card_provider.dart';
import 'package:digital_business_card/view/base_view.dart';
import 'package:digital_business_card/widgets/custom_switch.dart';
import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import '../constants/color_constants.dart';
import '../enums/view_state.dart';
import '../helpers/common_textfield.dart';
import '../helpers/extensions.dart';
import '../models/business_model.dart';
import '../widgets/common_appbar.dart';
import '../widgets/common_image_placeholder.dart';
import '../widgets/primary_button.dart';

class CreateBusinessCardView extends StatefulWidget {
  final BusinessModel? businessModel;

  const CreateBusinessCardView({super.key, this.businessModel});

  @override
  State<CreateBusinessCardView> createState() => _CreateBusinessCardViewState();
}

class _CreateBusinessCardViewState extends State<CreateBusinessCardView> {
  // Controllers
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final jobController = TextEditingController();
  final companyNameController = TextEditingController();
  final addressController = TextEditingController();
  final contactController = TextEditingController();
  final emailController = TextEditingController();
  final websiteController = TextEditingController();
  final otherLinkController = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.businessModel != null) {
      nameController.text = widget.businessModel!.name ?? '';
      jobController.text = widget.businessModel!.job ?? '';
      companyNameController.text = widget.businessModel!.company ?? '';
      addressController.text = widget.businessModel!.address ?? '';
      contactController.text = widget.businessModel!.contact ?? '';
      emailController.text = widget.businessModel!.email ?? '';
      websiteController.text = widget.businessModel!.website ?? '';
      otherLinkController.text = widget.businessModel!.otherLink ?? '';
    }
  }

  @override
  Widget build(BuildContext context) {
    return BaseView<CreateBusinessCardProvider>(
      onModelReady: (provider) {
        if (widget.businessModel != null) {
          provider.docId = widget.businessModel!.id;
          provider.image = widget.businessModel!.imageUrl;
          provider.isContactOn = widget.businessModel?.isContactOn ?? true;
          provider.isEmailOn = widget.businessModel?.isEmailOn ?? true;
          provider.isWebOn = widget.businessModel?.isWebOn ?? true;
          provider.isOtherLinkOn = widget.businessModel?.isOtherLinkOn ?? true;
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
                // Header Description
                Text(
                  'edit_business_card_info'.tr(),
                ).regular(fontSize: 14, color: ColorConstants.color4A5565),
                const SizedBox(height: 24),

                // 1. Photo Section
                Text(
                  'card_holder_photo'.tr(),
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

                _buildSectionWrapper(
                  label: 'card_holder_name'.tr(),
                  icon: Icons.person_outline,
                  child: CommonTextField(
                    controller: nameController,
                    hintText: 'Full Name',
                    textInputAction: TextInputAction.next,
                    textCapitalization: TextCapitalization.words,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter name';
                      }
                      return null;
                    },
                  ),
                ),

                _buildSectionWrapper(
                  label: 'job_position'.tr(),
                  icon: Icons.work_outline,
                  child: CommonTextField(
                    controller: jobController,
                    hintText: 'Engineer',
                    textInputAction: TextInputAction.next,
                    textCapitalization: TextCapitalization.words,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter job position';
                      }
                      return null;
                    },
                  ),
                ),

                _buildSectionWrapper(
                  label: 'company_name'.tr(),
                  icon: Icons.business,
                  child: CommonTextField(
                    controller: companyNameController,
                    hintText: 'Tech Corporation',
                    textInputAction: TextInputAction.next,
                    textCapitalization: TextCapitalization.words,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter company name';
                      }
                      return null;
                    },
                  ),
                ),

                _buildSectionWrapper(
                  label: 'address'.tr(),
                  icon: Icons.location_on_outlined,
                  child: CommonTextField(
                    controller: addressController,
                    hintText: '123 Main Street, City, Country',
                    maxLines: 3,
                    textInputAction: TextInputAction.newline,
                    keyboardType: TextInputType.multiline,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter address';
                      }
                      return null;
                    },
                  ),
                ),

                _buildSectionWrapper(
                  label: 'contact_number'.tr(),
                  icon: Icons.phone_outlined,
                  child: CommonTextField(
                    controller: contactController,
                    hintText: '+1 (555) 123-4567',
                    textInputAction: TextInputAction.next,
                    keyboardType: TextInputType.phone,
                    validator: (value) {
                      if (provider.isContactOn &&
                          (value == null || value.isEmpty)) {
                        return 'Please enter contact number';
                      }
                      return null;
                    },
                    suffix: CustomSwitch(
                      value: provider.isContactOn,
                      onChanged: (bool value) {
                        provider.isContactOn = value;
                      },
                    ),
                  ),
                ),

                _buildSectionWrapper(
                  label: 'email'.tr(),
                  icon: Icons.email_outlined,
                  child: CommonTextField(
                    controller: emailController,
                    hintText: 'contact@example.com',
                    textInputAction: TextInputAction.next,
                    keyboardType: TextInputType.emailAddress,
                    validator: (value) {
                      if (provider.isEmailOn &&
                          (value == null || value.isEmpty)) {
                        return 'Please enter email';
                      } else if (provider.isEmailOn &&
                          value != null &&
                          value.isNotEmpty &&
                          !value.isValidEmail) {
                        return 'Please enter valid email';
                      }
                      return null;
                    },
                    suffix: CustomSwitch(
                      value: provider.isEmailOn,
                      onChanged: (value) {
                        provider.isEmailOn = value;
                      },
                    ),
                  ),
                ),

                _buildSectionWrapper(
                  label: 'website_link'.tr(),
                  icon: Icons.language_outlined,
                  child: CommonTextField(
                    controller: websiteController,
                    hintText: 'https://www.example.com',
                    textInputAction: TextInputAction.next,
                    keyboardType: TextInputType.url,
                    validator: (value) {
                      if (provider.isWebOn &&
                          (value == null || value.isEmpty)) {
                        return 'Please enter website link';
                      } else if (provider.isWebOn &&
                          value != null &&
                          value.isNotEmpty &&
                          !value.isValidWebsite) {
                        return 'Please enter valid website link';
                      }
                      return null;
                    },
                    suffix: CustomSwitch(
                      value: provider.isWebOn,
                      onChanged: (bool value) {
                        provider.isWebOn = value;
                      },
                    ),
                  ),
                ),

                _buildSectionWrapper(
                  label: 'other_link'.tr(),
                  icon: Icons.link_outlined,
                  child: CommonTextField(
                    controller: otherLinkController,
                    hintText: 'https://www.example.com',
                    textInputAction: TextInputAction.done,
                    keyboardType: TextInputType.url,
                    validator: (value) {
                      if (provider.isOtherLinkOn &&
                          (value == null || value.isEmpty)) {
                        return 'Please enter other link';
                      } else if (provider.isOtherLinkOn &&
                          value != null &&
                          value.isNotEmpty &&
                          !value.isValidWebsite) {
                        return 'Please enter valid website link';
                      }

                      return null;
                    },
                    suffix: CustomSwitch(
                      value: provider.isOtherLinkOn,
                      onChanged: (bool value) {
                        provider.isOtherLinkOn = value;
                      },
                    ),
                  ),
                ),

                const SizedBox(height: 32),

                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: PrimaryButton(
                    onClick: () async {
                      if (_formKey.currentState!.validate()) {
                        context.hideKeyboard();
                        await provider.saveCard(
                          context,
                          name: nameController.text.trim(),
                          job: jobController.text.trim(),
                          company: companyNameController.text.trim(),
                          address: addressController.text.trim(),
                          contact: contactController.text.trim(),
                          email: emailController.text.trim(),
                          website: websiteController.text.trim(),
                          otherLink: otherLinkController.text.trim(),
                        );
                      }
                    },
                    title: widget.businessModel == null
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

  // Common Card Wrapper
  Widget _buildSectionWrapper({
    required String label,
    required IconData icon,
    required Widget child,
  }) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.black.withOpacity(0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 18, color: const Color(0xFF374151)),
              const SizedBox(width: 8),
              Text(label).bold(fontSize: 13, color: const Color(0xFF111827)),
            ],
          ),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }
}
