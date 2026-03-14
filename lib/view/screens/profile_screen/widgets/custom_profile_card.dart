import 'package:flutter/material.dart';
import '../../../../../utils/app_colors/app_colors.dart';
import '../../../components/custom_text/custom_text.dart';

class CustomProfileCard extends StatelessWidget {
  final String? nameTitle;
  final Function()? onTap;
const CustomProfileCard({super.key, this.nameTitle, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4.0),
      child: GestureDetector(
        onTap: onTap,
        child: Card(
          elevation: 0,
          color: Colors.transparent,
          child: Container(
            width: MediaQuery.sizeOf(context).width,
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              color: AppColors.primary2
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CustomText(
                  text: nameTitle ?? "",
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  color: AppColors.white,
                ),
                Icon(Icons.arrow_forward_ios_rounded,color: AppColors.white,size: 18,)
              ],
            ),
          ),
        ),
      ),
    );
  }
}
