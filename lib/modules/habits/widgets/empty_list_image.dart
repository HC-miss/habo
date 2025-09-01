import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:habo/core/generated/l10n/app_localizations.dart';
import 'package:habo/core/values/assets.dart';
import 'package:habo/routes/app_pages.dart';

class EmptyListImage extends StatelessWidget {
  const EmptyListImage({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Get.toNamed(AppRoutes.editHabitPage);
      },
      child: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox.square(
                dimension: 300,
                child: SvgPicture.asset(
                  AppAssets.imagesEmptyList,
                  semanticsLabel: AppLocalizations.of(context)?.emptyList,
                ),
              ),
              Text(
                AppLocalizations.of(context)?.createYourFirstHabit ?? '',
                style: const TextStyle(color: Colors.grey),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
