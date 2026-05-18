import 'package:digital_business_card/widgets/primary_button.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../constants/color_constants.dart';
import '../helpers/extensions.dart';

class CommonDialogView extends StatelessWidget {
  final String title;
  final String subTitle;
  final Widget icon;
  final String okayButtonText;
  final Color okayTextColor;
  final Color okayButtonColor;
  final Color okayButtonBorderColor;
  final VoidCallback okayButtonClick;

  const CommonDialogView({
    super.key,
    required this.title,
    required this.subTitle,
    required this.icon,
    required this.okayTextColor,
    required this.okayButtonText,
    required this.okayButtonClick,
    required this.okayButtonColor,
    required this.okayButtonBorderColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width,
      decoration: BoxDecoration(
        color: ColorConstants.colorFFFFFF,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(30),
          topRight: Radius.circular(30),
        ),
      ),
      child: Stack(
        children: [
          Container(
            height: 165,
            decoration: BoxDecoration(
              color: ColorConstants.colorFFFFFF,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(30),
                topRight: Radius.circular(30),
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(height: 10),
                Container(
                  width: 48,
                  height: 6,
                  decoration: BoxDecoration(
                    color: ColorConstants.colorFFFFFF,
                    borderRadius: BorderRadius.circular(99),
                  ),
                ),
                SizedBox(height: 39),

                icon,
                SizedBox(height: 23),
                Text(
                  title,
                ).semiBold(fontSize: 20, color: ColorConstants.color22262C),
                SizedBox(height: 10),

                Text(subTitle).regular(
                  fontSize: 14,
                  color: ColorConstants.color000000,
                  textAlign: TextAlign.center,
                ),

                SizedBox(height: 28),
                Row(
                  children: [
                    Expanded(
                      child: PrimaryButton(
                        width: MediaQuery.of(context).size.width,
                        borderColor: ColorConstants.colorDADADA,
                        title: 'cancel'.tr(),
                        showBorder: true,
                        color: ColorConstants.colorFFFFFF,
                        textColor: ColorConstants.color000000,
                        onClick: () {
                          context.pop();
                        },
                      ),
                    ),
                    SizedBox(width: 18),
                    Expanded(
                      child: PrimaryButton(
                        width: MediaQuery.of(context).size.width,
                        showBorder: true,
                        borderColor: okayButtonBorderColor,
                        color: okayButtonColor,
                        textColor: okayTextColor,
                        title: okayButtonText,
                        onClick: okayButtonClick,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 30),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
