import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:habo/core/generated/l10n/app_localizations.dart';
import 'package:habo/core/generated/l10n/app_localizations_en.dart';
import 'package:habo/core/values/assets.dart';

class EmptyStatisticsImage extends StatelessWidget {
  const EmptyStatisticsImage({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox.square(
              dimension: 300,
              child: SvgPicture.asset(
                AppAssets.imagesNoDataStatistics,
                semanticsLabel: AppLocalizations.of(context)?.emptyList,
              ),
            ),
            Text(
              AppLocalizations.of(context)?.noDataAboutHabits ??
                  AppLocalizationsEn().noDataAboutHabits,
              style: const TextStyle(color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}
