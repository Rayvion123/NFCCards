import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';

import '../constants/string_constants.dart';
import '../helpers/common_function.dart';

class PoweredByText extends StatelessWidget {
  const PoweredByText({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        CommonFunction.openUrl(StringConstants.companyWebsite);
      },
      child: Center(
        child: Text(
          'powered_by'.tr(),
          style: const TextStyle(
            fontSize: 14,
            color: Color(0xFF374151),
            decoration: TextDecoration.underline,
          ),
          overflow: TextOverflow.ellipsis,
        ),
      ),
    );
  }
}
