import 'package:digital_business_card/enums/view_state.dart';
import 'package:digital_business_card/models/pet_model.dart';
import 'package:digital_business_card/provider/create_pet_info_provider.dart';
import 'package:digital_business_card/view/base_view.dart';
import 'package:digital_business_card/widgets/custom_switch.dart';
import 'package:digital_business_card/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/services.dart';
import '../constants/color_constants.dart';
import '../helpers/common_textfield.dart';
import '../helpers/extensions.dart';
import '../widgets/common_appbar.dart';
import '../widgets/common_image_placeholder.dart';

class CreatePetInfoView extends StatefulWidget {
  final PetModel? petModel;

  const CreatePetInfoView({super.key, this.petModel});

  @override
  State<CreatePetInfoView> createState() => _CreatePetInfoViewState();
}

class _CreatePetInfoViewState extends State<CreatePetInfoView> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final petNameController = TextEditingController();
  final ownerNameController = TextEditingController();
  final contactController = TextEditingController();
  final emailController = TextEditingController();
  final vetNameController = TextEditingController();
  final vetAddressController = TextEditingController();
  final vaccineController = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.petModel != null) {
      petNameController.text = widget.petModel!.petName;
      ownerNameController.text = widget.petModel!.ownerName;
      contactController.text = widget.petModel!.contactNumber;
      emailController.text = widget.petModel!.email;
      vetNameController.text = widget.petModel!.vetName;
      vetAddressController.text = widget.petModel!.vetAddress;
      vaccineController.text = widget.petModel!.vaccineInfo;
    }
  }

  @override
  void dispose() {
    petNameController.dispose();
    ownerNameController.dispose();
    contactController.dispose();
    emailController.dispose();
    vetNameController.dispose();
    vetAddressController.dispose();
    vaccineController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BaseView<CreatePetInfoProvider>(
      onModelReady: (provider) {
        if (widget.petModel != null) {
          provider.docId = widget.petModel!.id;
          provider.image = widget.petModel!.imageUrl;
          provider.showEmail = widget.petModel!.showEmail;
          provider.showVetName = widget.petModel!.showVetName;
          provider.showVetAddress = widget.petModel!.showVetAddress;
          provider.showVaccineInfo = widget.petModel!.showVaccineInfo;
        }
      },
      builder: (context, provider, _) => Scaffold(
        backgroundColor: ColorConstants.colorFFFFFF,
        appBar: CommonAppBar(title: 'pet_information'.tr()),
        body: GestureDetector(
          onTap: () {
            context.hideKeyboard();
          },
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'pet_photo'.tr(),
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

                  _buildLabel('pet_name'.tr()),
                  CommonTextField(
                    controller: petNameController,
                    keyboardType: TextInputType.name,
                    maxLines: 1,
                    textInputAction: TextInputAction.next,
                    hintText: 'hint_pet_name'.tr(),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'please_enter_pet_name'.tr();
                      }
                      return null;
                    },
                    textCapitalization: TextCapitalization.words,
                  ),

                  _buildLabel('owner_name'.tr()),
                  CommonTextField(
                    controller: ownerNameController,
                    hintText: 'hint_full_name'.tr(),
                    keyboardType: TextInputType.name,
                    textInputAction: TextInputAction.next,
                    maxLines: 1,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'please_enter_owner_name'.tr();
                      }
                      return null;
                    },
                    textCapitalization: TextCapitalization.words,
                  ),

                  _buildLabel('contact_number'.tr()),
                  CommonTextField(
                    controller: contactController,
                    hintText: 'hint_contact'.tr(),
                    keyboardType: TextInputType.phone,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    textInputAction: TextInputAction.next,
                    maxLines: 1,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'please_enter_contact'.tr();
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
                    maxLines: 1,
                    validator: (value) {
                      if (provider.showEmail &&
                          (value == null || value.isEmpty)) {
                        return "please_enter_email".tr();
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

                  _buildLabel('vet_name'.tr()),
                  CommonTextField(
                    controller: vetNameController,
                    hintText: 'hint_vet_name'.tr(),
                    keyboardType: TextInputType.name,
                    textInputAction: TextInputAction.next,
                    maxLines: 1,
                    validator: (value) {
                      if (provider.showVetName &&
                          (value == null || value.isEmpty)) {
                        return 'please_enter_vet_name'.tr();
                      }
                      return null;
                    },
                    textCapitalization: TextCapitalization.words,
                    suffix: CustomSwitch(
                      value: provider.showVetName,
                      onChanged: (value) {
                        provider.showVetName = value;
                      },
                    ),
                  ),

                  _buildLabel('vet_address'.tr()),
                  CommonTextField(
                    keyboardType: TextInputType.streetAddress,
                    controller: vetAddressController,
                    hintText: 'hint_vet_address'.tr(),
                    textCapitalization: TextCapitalization.sentences,
                    maxLines: 3,
                    textInputAction: TextInputAction.newline,
                    validator: (value) {
                      if (provider.showVetAddress &&
                          (value == null || value.isEmpty)) {
                        return 'please_enter_vet_address'.tr();
                      }
                      return null;
                    },
                    suffix: CustomSwitch(
                      value: provider.showVetAddress,
                      onChanged: (value) {
                        provider.showVetAddress = value;
                      },
                    ),
                  ),

                  _buildLabel('vaccine_info'.tr()),
                  CommonTextField(
                    controller: vaccineController,
                    keyboardType: TextInputType.multiline,
                    textInputAction: TextInputAction.newline,
                    hintText: 'hint_vaccine'.tr(),
                    maxLines: 4,
                    validator: (value) {
                      if (provider.showVaccineInfo &&
                          (value == null || value.isEmpty)) {
                        return 'please_enter_vaccine'.tr();
                      }

                      return null;
                    },
                    textCapitalization: TextCapitalization.sentences,
                    suffix: CustomSwitch(
                      value: provider.showVaccineInfo,
                      onChanged: (value) {
                        provider.showVaccineInfo = value;
                      },
                    ),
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
                            petNameController.text,
                            ownerNameController.text,
                            contactController.text,
                            emailController.text,
                            vetNameController.text,
                            vetAddressController.text,
                            vaccineController.text,
                          );
                        }
                      },
                      title: widget.petModel == null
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
      ),
    );
  }

  // Label UI Helper
  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(top: 20, bottom: 8),
      child: Text(
        text,
      ).regular(fontSize: 14, color: ColorConstants.color101828),
    );
  }
}
