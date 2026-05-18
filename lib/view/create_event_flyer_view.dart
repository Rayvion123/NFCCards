import 'package:digital_business_card/helpers/extensions.dart';
import 'package:digital_business_card/models/event_model.dart';
import 'package:digital_business_card/view/base_view.dart';
import 'package:digital_business_card/widgets/custom_switch.dart';
import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';

import '../constants/color_constants.dart';
import '../enums/view_state.dart';
import '../helpers/common_function.dart';
import '../helpers/common_textfield.dart';
import '../provider/create_event_flyer_provider.dart';
import '../widgets/common_appbar.dart';
import '../widgets/common_image_placeholder.dart';
import '../widgets/primary_button.dart';

class CreateEventFlyerView extends StatefulWidget {
  final EventModel? eventModel;

  const CreateEventFlyerView({super.key, this.eventModel});

  @override
  State<CreateEventFlyerView> createState() => _CreateEventFlyerViewState();
}

class _CreateEventFlyerViewState extends State<CreateEventFlyerView> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final eventNameController = TextEditingController();
  final aboutController = TextEditingController();
  final highlightsController = TextEditingController();
  final venueNameController = TextEditingController();
  final addressController = TextEditingController();
  final mobileController = TextEditingController();
  final emailController = TextEditingController();
  final websiteController = TextEditingController();
  final ticketLinkController = TextEditingController();
  final fbLinkController = TextEditingController();
  final instaLinkController = TextEditingController();
  final tiktokLinkController = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.eventModel != null) {
      eventNameController.text = widget.eventModel!.eventName ?? '';
      aboutController.text = widget.eventModel!.about ?? '';
      highlightsController.text = widget.eventModel!.highlights ?? '';
      venueNameController.text = widget.eventModel!.venueName ?? '';
      addressController.text = widget.eventModel!.address ?? '';
      mobileController.text = widget.eventModel!.mobile ?? '';
      emailController.text = widget.eventModel!.email ?? '';
      websiteController.text = widget.eventModel!.website ?? '';
      ticketLinkController.text = widget.eventModel!.ticketLink ?? '';
      fbLinkController.text = widget.eventModel!.fbLink ?? '';
      instaLinkController.text = widget.eventModel!.instaLink ?? '';
      tiktokLinkController.text = widget.eventModel!.tiktokLink ?? '';
    }
  }

  @override
  void dispose() {
    eventNameController.dispose();
    aboutController.dispose();
    highlightsController.dispose();
    venueNameController.dispose();
    addressController.dispose();
    mobileController.dispose();
    emailController.dispose();
    websiteController.dispose();
    ticketLinkController.dispose();
    fbLinkController.dispose();
    instaLinkController.dispose();
    tiktokLinkController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BaseView<CreateEventFlyerProvider>(
      onModelReady: (provider) {
        if (widget.eventModel != null) {
          provider.docId = widget.eventModel!.id;
          provider.image = widget.eventModel!.imageUrl;
          provider.selectedDate = widget.eventModel!.dateTime;
          provider.showFb = widget.eventModel!.showFb ?? true;
          provider.showInsta = widget.eventModel!.showInsta ?? true;
          provider.showTikTok = widget.eventModel!.showTikTok ?? true;

          if (widget.eventModel!.dateTime != null) {
            provider.selectedTime = TimeOfDay.fromDateTime(
              widget.eventModel!.dateTime!,
            );
          }
        }
      },
      builder: (context, provider, _) => Scaffold(
        backgroundColor: const Color(0xFFF8F9FB), // Light grey background
        appBar: CommonAppBar(
          title: 'event_flyer_editor'.tr(),
          centerTitle: false,
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'edit_event_toggle'.tr(),
                ).regular(fontSize: 14, color: ColorConstants.color4A5565),
                const SizedBox(height: 24),

                _buildSection(
                  label: 'name_of_flyer'.tr(),
                  child: CommonTextField(
                    controller: eventNameController,
                    hintText: 'Enter name of event',
                    textInputAction: TextInputAction.next,
                    textCapitalization: TextCapitalization.words,
                    maxLines: 1,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter name of event';
                      }
                      return null;
                    },
                  ),
                ),

                Text(
                  'logo_photo_event'.tr(),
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

                _buildSection(
                  label: 'about_event'.tr(),
                  child: CommonTextField(
                    controller: aboutController,

                    hintText: 'hint_event_desc'.tr(),
                    maxLines: 3,
                    keyboardType: TextInputType.multiline,
                    textInputAction: TextInputAction.newline,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter about event';
                      }
                      return null;
                    },
                  ),
                ),
                _buildSection(
                  label: 'event_highlights'.tr(),
                  child: CommonTextField(
                    controller: highlightsController,
                    hintText: 'hint_highlights'.tr(),
                    maxLines: 3,
                    keyboardType: TextInputType.multiline,
                    textInputAction: TextInputAction.newline,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter event highlights';
                      }
                      return null;
                    },
                  ),
                ),

                _buildSection(
                  label: 'venue_name'.tr(),
                  child: CommonTextField(
                    controller: venueNameController,
                    hintText: 'Enter Venue Name',
                    textInputAction: TextInputAction.next,
                    textCapitalization: TextCapitalization.words,
                    maxLines: 1,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter venue name';
                      }
                      return null;
                    },
                  ),
                ),
                _buildSection(
                  label: 'date'.tr(),
                  child: CommonTextField(
                    controller: TextEditingController(
                      text: CommonFunction.format(provider.selectedDate),
                    ),
                    hintText: 'select_date'.tr(),
                    textInputAction: TextInputAction.next,
                    keyboardType: TextInputType.name,
                    maxLines: 1,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'please_select_date'.tr();
                      }
                      return null;
                    },
                    isRead: true,
                    onTap: () {
                      provider.showDatePicker(context);
                    },
                  ),
                ),
                _buildSection(
                  label: 'timing'.tr(),
                  child: CommonTextField(
                    controller: TextEditingController(
                      text: CommonFunction.formatTime(
                        context,
                        provider.selectedTime,
                      ),
                    ),
                    hintText: 'select_time'.tr(),
                    textInputAction: TextInputAction.next,
                    keyboardType: TextInputType.name,
                    maxLines: 1,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please select time';
                      }
                      return null;
                    },
                    isRead: true,
                    onTap: () {
                      provider.selectTime(context);
                    },
                  ),
                ),
                _buildSection(
                  label: 'address'.tr(),
                  child: CommonTextField(
                    controller: addressController,
                    hintText: 'hint_address'.tr(),
                    maxLines: 2,
                    keyboardType: TextInputType.streetAddress,
                    textInputAction: TextInputAction.newline,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter address';
                      }
                      return null;
                    },
                  ),
                ),
                _buildSection(
                  label: 'mobile'.tr(),
                  child: CommonTextField(
                    controller: mobileController,
                    hintText: 'hint_mobile'.tr(),
                    keyboardType: TextInputType.phone,
                    textInputAction: TextInputAction.next,
                    maxLines: 1,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter mobile number';
                      }
                      return null;
                    },
                  ),
                ),
                _buildSection(
                  label: 'email'.tr(),
                  child: CommonTextField(
                    controller: emailController,
                    hintText: 'enter_email'.tr(),
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.next,
                    maxLines: 1,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter email';
                      } else if (!value.isValidEmail) {
                        return 'invalid_email'.tr();
                      }
                      return null;
                    },
                  ),
                ),
                _buildSection(
                  label: 'website'.tr(),
                  child: CommonTextField(
                    controller: websiteController,
                    hintText: 'hint_website'.tr(),
                    keyboardType: TextInputType.url,
                    textInputAction: TextInputAction.next,
                    maxLines: 1,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter website';
                      } else if (!value.isValidWebsite) {
                        return 'please_enter_valid_url'.tr();
                      }
                      return null;
                    },
                  ),
                ),

                _buildSection(
                  label: 'get_ticket_link'.tr(),
                  child: CommonTextField(
                    controller: ticketLinkController,
                    hintText: 'hint_ticket_url'.tr(),
                    keyboardType: TextInputType.url,
                    textInputAction: TextInputAction.next,
                    maxLines: 1,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter ticket link';
                      } else if (!value.isValidWebsite) {
                        return 'please_enter_valid_url'.tr();
                      }
                      return null;
                    },
                  ),
                ),
                _buildSection(
                  label: 'fb_link'.tr(),
                  child: CommonTextField(
                    controller: fbLinkController,
                    hintText: 'Enter Facebook page URL',
                    keyboardType: TextInputType.url,
                    textInputAction: TextInputAction.next,
                    validator: (value) {
                      if (provider.showFb && (value == null || value.isEmpty)) {
                        return 'Please enter Facebook link';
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
                ),
                _buildSection(
                  label: 'insta_link'.tr(),
                  child: CommonTextField(
                    controller: instaLinkController,
                    hintText: 'Enter Instagram profile URL',
                    keyboardType: TextInputType.url,
                    textInputAction: TextInputAction.next,
                    validator: (value) {
                      if (provider.showInsta &&
                          (value == null || value.isEmpty)) {
                        return 'Please enter Instagram link';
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
                ),
                _buildSection(
                  label:'TikTok Link',
                  child: CommonTextField(
                    controller: tiktokLinkController,
                    hintText: 'Enter TikTok URL',
                    keyboardType: TextInputType.url,
                    textInputAction: TextInputAction.next,
                    validator: (value) {
                      if (provider.showTikTok &&
                          (value == null || value.isEmpty)) {
                        return 'Please enter TikTok link';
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
                          eventName: eventNameController.text.trim(),
                          about: aboutController.text.trim(),
                          highlights: highlightsController.text.trim(),
                          venueName: venueNameController.text.trim(),
                          address: addressController.text.trim(),
                          mobile: mobileController.text.trim(),
                          email: emailController.text.trim(),
                          website: websiteController.text.trim(),
                          ticketLink: ticketLinkController.text.trim(),
                          fbLink: fbLinkController.text.trim(),
                          instaLink: instaLinkController.text.trim(),
                          tiktokLink: tiktokLinkController.text.trim(),
                        );
                      }
                    },
                    title: widget.eventModel == null
                        ? 'Save Card'
                        : 'Update Card',
                    isLoading: provider.state == ViewState.busy,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Simplified Wrapper (No Toggle)
  Widget _buildSection({required String label, required Widget child}) {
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
          Text(label).bold(fontSize: 13, color: ColorConstants.color101828),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }
}
