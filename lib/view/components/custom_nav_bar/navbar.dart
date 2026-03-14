import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../utils/app_colors/app_colors.dart';
import '../../../utils/app_icons/app_icons.dart';
import '../../../utils/app_strings/app_strings.dart';
import '../../screens/featured_screen/featured_screen.dart';
import '../../screens/home_screen/home_screen.dart';
import '../../screens/network_screen/network_screen.dart';
import '../../screens/profile_screen/profile_screen.dart';
import '../custom_image/custom_image.dart';
import '../custom_text/custom_text.dart';

class Navbar extends StatefulWidget {
  final int currentIndex;

  const Navbar({required this.currentIndex, super.key});

  @override
  State<Navbar> createState() => _NavBarState();
}

class _NavBarState extends State<Navbar> {
  var bottomNavIndex = 0;

  List<String> iconList = [
    AppIcons.ShomeIcon,
    AppIcons.sNetwork,
    AppIcons.sBusiness,
    AppIcons.sProfile,
  ];

  final List<String> userNavText = [
    AppStrings.home,
    AppStrings.network,
    AppStrings.business,
    AppStrings.profile
  ];

  @override
  void initState() {
    bottomNavIndex = widget.currentIndex;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80.h,
      decoration: BoxDecoration(
        color: AppColors.primary2,
      ),
      width: MediaQuery.of(context).size.width,
      padding: EdgeInsets.symmetric(horizontal: 20.w,vertical: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: List.generate(
          iconList.length,
              (index) => GestureDetector(
            onTap: () => onTap(index),
            child: SizedBox(
              width: 60.w, // Increased width for more space
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  CustomImage(
                    imageSrc: iconList[index],
                    height: 20.h,
                    width: 24.w,
                    imageColor: index == bottomNavIndex
                        ? AppColors.primary3
                        : AppColors.textClr2,
                  ),
                  CustomText(
                    top: 2,
                    fontWeight: FontWeight.w400,
                    fontSize: 12,
                    text: userNavText[index],
                    maxLines: 1,  // Make sure text is restricted to 1 line
                    overflow: TextOverflow.ellipsis, // Handle overflow
                    color: index == bottomNavIndex
                        ? AppColors.primary3
                        : AppColors.textClr2,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void onTap(int index) {
    if (index == bottomNavIndex) return; // Don't navigate if already on the same screen

    if (index == 0) {
      Get.to(() => const HomeScreen());
    } else if (index == 1) {
      // Uncomment this line and navigate to the Services Screen when needed
       Get.to(() => NetworkScreen());
    } else if (index == 2) {
      // Uncomment this line and navigate to the MyBookings Screen when needed
       Get.to(() => FeaturedScreen());
    } else if (index == 3) {
      // Uncomment this line and navigate to the Profile Screen when needed
      Get.to(() => const ProfileScreen());
    }
  }
}