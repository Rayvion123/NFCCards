import 'package:digital_business_card/helpers/common_function.dart';
import 'package:digital_business_card/view/base_view.dart';
import 'package:digital_business_card/widgets/common_appbar.dart';
import 'package:digital_business_card/widgets/custom_switch.dart';
import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import '../constants/color_constants.dart';
import '../enums/view_state.dart';
import '../helpers/common_textfield.dart';
import '../helpers/extensions.dart';
import '../models/venue_model.dart';
import '../provider/create_venue_info_provider.dart';
import '../widgets/common_image_placeholder.dart';
import '../widgets/primary_button.dart';

class CreateVenueInfoView extends StatefulWidget {
  final VenueModel? venueModel;

  const CreateVenueInfoView({super.key, this.venueModel});

  @override
  State<CreateVenueInfoView> createState() => _CreateVenueInfoViewState();
}

class _CreateVenueInfoViewState extends State<CreateVenueInfoView> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final programNameController = TextEditingController();
  final venueNameController = TextEditingController();
  final addressController = TextEditingController();
  final mobileController = TextEditingController();
  final emailController = TextEditingController();
  final websiteController = TextEditingController();
  final stallLinkController = TextEditingController();
  final mapLinkController = TextEditingController();
  final fbLinkController = TextEditingController();
  final instaLinkController = TextEditingController();
  final tiktokLinkController = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.venueModel != null) {
      programNameController.text = widget.venueModel!.programName ?? '';
      venueNameController.text = widget.venueModel!.venueName ?? '';
      addressController.text = widget.venueModel!.address ?? '';
      mobileController.text = widget.venueModel!.mobile ?? '';
      emailController.text = widget.venueModel!.email ?? '';
      websiteController.text = widget.venueModel!.website ?? '';
      stallLinkController.text = widget.venueModel!.stallLink ?? '';
      mapLinkController.text = widget.venueModel!.mapLink ?? '';
      fbLinkController.text = widget.venueModel!.fbLink ?? '';
      instaLinkController.text = widget.venueModel!.instaLink ?? '';
      tiktokLinkController.text = widget.venueModel!.tiktokLink ?? '';
    }
  }

  @override
  void dispose() {
    programNameController.dispose();
    venueNameController.dispose();
    addressController.dispose();
    mobileController.dispose();
    emailController.dispose();
    websiteController.dispose();

    stallLinkController.dispose();
    mapLinkController.dispose();
    fbLinkController.dispose();
    instaLinkController.dispose();
    tiktokLinkController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BaseView<CreateVenueInfoProvider>(
      onModelReady: (provider) {
        if (widget.venueModel != null) {
          provider.docId = widget.venueModel!.id;
          provider.image = widget.venueModel!.imageUrl;
          provider.selectedDate = widget.venueModel!.dateTime;
          provider.showFb = widget.venueModel!.showFb ?? true;
          provider.showInsta = widget.venueModel!.showInsta ?? true;
          provider.showTikTok = widget.venueModel!.showTikTok ?? true;
          if (widget.venueModel!.dateTime != null) {
            provider.selectedTime = TimeOfDay.fromDateTime(
              widget.venueModel!.dateTime!,
            );
          }
        }
      },
      builder: (context, provider, _) => Scaffold(
        backgroundColor: ColorConstants.colorFFFFFF,
        appBar: CommonAppBar(title: 'program_information'.tr()),
        body: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'logo_photo_program'.tr(),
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
                        'upload_logo_photo'.tr(),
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

                // Form Fields
                _buildLabel('name_of_program'.tr()),
                CommonTextField(
                  controller: programNameController,
                  hintText: 'enter_program_name'.tr(),
                  keyboardType: TextInputType.name,
                  textInputAction: TextInputAction.next,
                  textCapitalization: TextCapitalization.words,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'please_enter_program_name'.tr();
                    }
                    return null;
                  },
                ),

                _buildLabel('venue_name'.tr()),
                CommonTextField(
                  controller: venueNameController,
                  keyboardType: TextInputType.name,
                  hintText: 'enter_venue_name'.tr(),
                  textInputAction: TextInputAction.next,
                  textCapitalization: TextCapitalization.words,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'please_enter_venue_name'.tr();
                    }
                    return null;
                  },
                ),

                _buildLabel('address'.tr()),
                CommonTextField(
                  controller: addressController,
                  keyboardType: TextInputType.streetAddress,
                  hintText: 'hint_address'.tr(),
                  maxLines: 2,
                  textInputAction: TextInputAction.newline,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'please_enter_address'.tr();
                    }
                    return null;
                  },
                ),

                _buildLabel('mobile'.tr()),
                CommonTextField(
                  controller: mobileController,
                  hintText: 'hint_mobile'.tr(),
                  keyboardType: TextInputType.phone,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'please_enter_mobile'.tr();
                    }
                    return null;
                  },
                ),

                _buildLabel('email'.tr()),
                CommonTextField(
                  controller: emailController,
                  hintText: 'enter_email'.tr(),
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'please_enter_email'.tr();
                    } else if (!value.isValidEmail) {
                      return 'invalid_email'.tr();
                    }
                    return null;
                  },
                ),

                _buildLabel('website'.tr()),
                CommonTextField(
                  controller: websiteController,
                  hintText: 'hint_website'.tr(),
                  textInputAction: TextInputAction.next,
                  keyboardType: TextInputType.url,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'please_enter_website'.tr();
                    } else if (value.isNotEmpty && !value.isValidWebsite) {
                      return 'Please enter a valid website URL';
                    }
                    return null;
                  },
                ),

                _buildLabel('date'.tr()),
                CommonTextField(
                  controller: TextEditingController(
                    text: CommonFunction.format(provider.selectedDate),
                  ),
                  isRead: true,
                  hintText: 'select_date'.tr(),
                  suffix: Padding(
                    padding: const EdgeInsets.only(right: 8.0),
                    child: const Icon(Icons.calendar_today, size: 18),
                  ),
                  onTap: () {
                    provider.showDatePicker(context);
                  },
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'please_select_date'.tr();
                    }
                    return null;
                  },
                ),

                _buildLabel('timing'.tr()),
                CommonTextField(
                  controller: TextEditingController(
                    text: CommonFunction.formatTime(
                      context,
                      provider.selectedTime,
                    ),
                  ),
                  isRead: true,
                  hintText: 'select_time'.tr(),
                  suffix: Padding(
                    padding: const EdgeInsets.only(right: 8.0),
                    child: const Icon(Icons.access_time, size: 18),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'please_select_time'.tr();
                    }
                    return null;
                  },
                  onTap: () {
                    provider.selectTime(context);
                  },
                ),

                _buildLabel('stall_info_link'.tr()),
                CommonTextField(
                  controller: stallLinkController,
                  hintText: 'hint_stall_link'.tr(),
                  keyboardType: TextInputType.url,
                  textInputAction: TextInputAction.next,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'please_enter_stall_link'.tr();
                    } else if (!value.isValidWebsite) {
                      return 'please_enter_valid_url'.tr();
                    }
                    return null;
                  },
                ),

                _buildLabel('venue_map_link'.tr()),
                CommonTextField(
                  controller: mapLinkController,
                  hintText: 'hint_map_link'.tr(),
                  keyboardType: TextInputType.url,
                  textInputAction: TextInputAction.next,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'please_enter_map_link'.tr();
                    } else if (!value.isValidWebsite) {
                      return 'please_enter_valid_url'.tr();
                    }
                    return null;
                  },
                ),

                _buildLabel('fb_link'.tr()),
                CommonTextField(
                  controller: fbLinkController,
                  hintText: 'hint_fb_link'.tr(),
                  keyboardType: TextInputType.url,
                  textInputAction: TextInputAction.next,
                  validator: (value) {
                    if (provider.showFb && (value == null || value.isEmpty)) {
                      return 'please_enter_fb_link'.tr();
                    } else if (provider.showFb &&
                        value != null &&
                        value.isNotEmpty &&
                        !value.isValidWebsite) {
                      return 'please_enter_valid_url'.tr();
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
                  hintText: 'hint_insta_link'.tr(),
                  keyboardType: TextInputType.url,
                  textInputAction: TextInputAction.next,
                  validator: (value) {
                    if (provider.showInsta &&
                        (value == null || value.isEmpty)) {
                      return 'please_enter_insta_link'.tr();
                    } else if (provider.showInsta &&
                        value != null &&
                        value.isNotEmpty &&
                        !value.isValidWebsite) {
                      return 'please_enter_valid_url'.tr();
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
                  hintText: 'hint_tiktok_link'.tr(),
                  keyboardType: TextInputType.url,
                  textInputAction: TextInputAction.done,
                  validator: (value) {
                    if (provider.showTikTok &&
                        (value == null || value.isEmpty)) {
                      return 'please_enter_tiktok_link'.tr();
                    } else if (provider.showTikTok &&
                        value != null &&
                        value.isNotEmpty &&
                        !value.isValidWebsite) {
                      return 'please_enter_valid_url'.tr();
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
                          programName: programNameController.text,
                          venueName: venueNameController.text,
                          address: addressController.text,
                          mobile: mobileController.text,
                          email: emailController.text,
                          website: websiteController.text,
                          stallLink: stallLinkController.text,
                          mapLink: mapLinkController.text,
                          fbLink: fbLinkController.text,
                          instaLink: instaLinkController.text,
                          tiktokLink: tiktokLinkController.text,
                        );
                      }
                    },
                    title: widget.venueModel == null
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
