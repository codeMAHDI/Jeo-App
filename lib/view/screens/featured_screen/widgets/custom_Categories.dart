import 'package:flutter/material.dart';
import '../../../../utils/app_icons/app_icons.dart';
import '../../../components/custom_image/custom_image.dart';
import '../../../components/custom_text/custom_text.dart';
class CustomCategories extends StatelessWidget {
  final String? imageSrc;
  final String? name;
  const CustomCategories({super.key, this.imageSrc, this.name});

  @override
  Widget build(BuildContext context) {
    return  Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        children: [
          CustomImage(imageSrc: imageSrc?? AppIcons.categoritesBusiness),
          CustomText(
            top: 4,
            text: name?? "Business",
            fontSize: 12,
            fontWeight: FontWeight.w400,
          ),
        ],
      ),
    );
  }
}
