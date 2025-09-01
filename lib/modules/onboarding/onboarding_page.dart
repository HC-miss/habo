import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:habo/core/generated/l10n/app_localizations.dart';
import 'package:habo/core/generated/l10n/app_localizations_en.dart';
import 'package:habo/core/values/assets.dart';
import 'package:habo/core/values/colors.dart';
import 'package:introduction_screen/introduction_screen.dart';

import 'onboarding_controller.dart';

class OnboardingPage extends GetView<OnboardingController> {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return IntroductionScreen(
      pages: _buildPageViewModels(context),
      next: const Icon(Icons.arrow_forward),
      showSkipButton: true,
      skip: Text(AppLocalizations.of(context)?.skip ?? 'Skip'),
      dotsDecorator: const DotsDecorator(activeColor: AppColors.primary),
      done: Text(
        AppLocalizations.of(context)?.done ?? 'Done',
        style: const TextStyle(fontWeight: FontWeight.w600),
      ),
      onDone: controller.handleIntroDone,
    );
  }

  List<PageViewModel> _buildPageViewModels(BuildContext context) {
    return [
      PageViewModel(
        image: SvgPicture.asset(
          AppAssets.imagesOnboard1,
          semanticsLabel: AppLocalizations.of(context)?.emptyList,
          width: 250,
        ),
        titleWidget: Text(
          AppLocalizations.of(context)?.defineYourHabits ??
              AppLocalizationsEn().defineYourHabits,
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        bodyWidget: Center(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                Text(
                  AppLocalizations.of(context)?.defineYourHabitsDescription ??
                      AppLocalizationsEn().defineYourHabitsDescription,
                  style: const TextStyle(fontSize: 18),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),
                Column(
                  children: [
                    Text(
                      AppLocalizations.of(context)?.cueNumbered ??
                          AppLocalizationsEn().cueNumbered,
                      style: const TextStyle(fontSize: 18),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      AppLocalizations.of(context)?.routineNumbered ??
                          AppLocalizationsEn().routineNumbered,
                      style: const TextStyle(fontSize: 18),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      AppLocalizations.of(context)?.rewardNumbered ??
                          AppLocalizationsEn().rewardNumbered,
                      style: const TextStyle(fontSize: 18),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
      PageViewModel(
        image: SvgPicture.asset(
          AppAssets.imagesOnboard2,
          semanticsLabel: AppLocalizations.of(context)?.emptyList,
          width: 250,
        ),
        titleWidget: Text(
          AppLocalizations.of(context)?.logYourDays ??
              AppLocalizationsEn().logYourDays,
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        bodyWidget: Center(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.check, color: AppColors.primary),
                    const SizedBox(width: 10),
                    Text(
                      AppLocalizations.of(context)?.successful ??
                          AppLocalizationsEn().successful,
                      style: const TextStyle(fontSize: 18),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.close, color: AppColors.red),
                    const SizedBox(width: 10),
                    Text(
                      AppLocalizations.of(context)?.notSoSuccessful ??
                          AppLocalizationsEn().notSoSuccessful,
                      style: const TextStyle(fontSize: 18),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.last_page, color: AppColors.skip),
                    const SizedBox(width: 10),
                    Text(
                      AppLocalizations.of(context)?.skipDoesNotAffectStreaks ??
                          AppLocalizationsEn().skipDoesNotAffectStreaks,
                      style: const TextStyle(fontSize: 18),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.chat_bubble_outline,
                      color: AppColors.orange,
                    ),
                    const SizedBox(width: 10),
                    Text(
                      AppLocalizations.of(context)?.note ??
                          AppLocalizationsEn().note,
                      style: const TextStyle(fontSize: 18),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
      PageViewModel(
        title:
            AppLocalizations.of(context)?.observeYourProgress ??
            AppLocalizationsEn().observeYourProgress,
        image: SvgPicture.asset(
          AppAssets.imagesOnboard3,
          semanticsLabel:
              AppLocalizations.of(context)?.emptyList ??
              AppLocalizationsEn().emptyList,
          width: 250,
        ),
        bodyWidget: Center(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              AppLocalizations.of(context)?.trackYourProgress ??
                  AppLocalizationsEn().trackYourProgress,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 18),
            ),
          ),
        ),
      ),
    ];
  }
}
