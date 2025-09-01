import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_ca.dart';
import 'app_localizations_cs.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_eo.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_he.dart';
import 'app_localizations_ia.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ku.dart';
import 'app_localizations_pl.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_sk.dart';
import 'app_localizations_sv.dart';
import 'app_localizations_ta.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_uk.dart';
import 'app_localizations_vi.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('ca'),
    Locale('cs'),
    Locale('de'),
    Locale('en'),
    Locale('eo'),
    Locale('es'),
    Locale('fr'),
    Locale('he'),
    Locale('ia'),
    Locale('it'),
    Locale('ku'),
    Locale('pl'),
    Locale('pt'),
    Locale('pt', 'BR'),
    Locale('ru'),
    Locale('sk'),
    Locale('sv'),
    Locale('ta'),
    Locale('tr'),
    Locale('uk'),
    Locale('vi'),
    Locale('zh'),
    Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant'),
  ];

  /// No description provided for @habits.
  ///
  /// In en, this message translates to:
  /// **'Habits:'**
  String get habits;

  /// No description provided for @statistics.
  ///
  /// In en, this message translates to:
  /// **'Statistics'**
  String get statistics;

  /// No description provided for @emptyList.
  ///
  /// In en, this message translates to:
  /// **'Empty list'**
  String get emptyList;

  /// No description provided for @noDataAboutHabits.
  ///
  /// In en, this message translates to:
  /// **'There is no data about habits.'**
  String get noDataAboutHabits;

  /// No description provided for @topStreak.
  ///
  /// In en, this message translates to:
  /// **'Top streak'**
  String get topStreak;

  /// No description provided for @currentStreak.
  ///
  /// In en, this message translates to:
  /// **'Current streak'**
  String get currentStreak;

  /// No description provided for @total.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get total;

  /// No description provided for @unknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get unknown;

  /// No description provided for @warning.
  ///
  /// In en, this message translates to:
  /// **'Warning'**
  String get warning;

  /// No description provided for @allHabitsWillBeReplaced.
  ///
  /// In en, this message translates to:
  /// **'All habits will be replaced with habits from backup.'**
  String get allHabitsWillBeReplaced;

  /// No description provided for @restore.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get restore;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @theme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get theme;

  /// No description provided for @firstDayOfWeek.
  ///
  /// In en, this message translates to:
  /// **'First day of the week'**
  String get firstDayOfWeek;

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @notificationTime.
  ///
  /// In en, this message translates to:
  /// **'Notification time'**
  String get notificationTime;

  /// No description provided for @soundEffects.
  ///
  /// In en, this message translates to:
  /// **'Sound effects'**
  String get soundEffects;

  /// No description provided for @showMonthName.
  ///
  /// In en, this message translates to:
  /// **'Show month name'**
  String get showMonthName;

  /// No description provided for @setColors.
  ///
  /// In en, this message translates to:
  /// **'Set colors'**
  String get setColors;

  /// No description provided for @backup.
  ///
  /// In en, this message translates to:
  /// **'Backup'**
  String get backup;

  /// No description provided for @create.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get create;

  /// No description provided for @onboarding.
  ///
  /// In en, this message translates to:
  /// **'Onboarding'**
  String get onboarding;

  /// No description provided for @about.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get about;

  /// No description provided for @habo.
  ///
  /// In en, this message translates to:
  /// **'Habo'**
  String get habo;

  /// No description provided for @copyright.
  ///
  /// In en, this message translates to:
  /// **'©2023 Habo'**
  String get copyright;

  /// No description provided for @termsAndConditions.
  ///
  /// In en, this message translates to:
  /// **'Terms and Conditions'**
  String get termsAndConditions;

  /// No description provided for @privacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacyPolicy;

  /// No description provided for @disclaimer.
  ///
  /// In en, this message translates to:
  /// **'Disclaimer'**
  String get disclaimer;

  /// No description provided for @sourceCode.
  ///
  /// In en, this message translates to:
  /// **'Source code (GitHub)'**
  String get sourceCode;

  /// No description provided for @ifYouWantToSupport.
  ///
  /// In en, this message translates to:
  /// **'If you want to support Habo you can:'**
  String get ifYouWantToSupport;

  /// No description provided for @buyMeACoffee.
  ///
  /// In en, this message translates to:
  /// **'Buy me a coffee'**
  String get buyMeACoffee;

  /// No description provided for @reset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get reset;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @congratulationsReward.
  ///
  /// In en, this message translates to:
  /// **'Congratulations! Your reward:'**
  String get congratulationsReward;

  /// No description provided for @ohNoSanction.
  ///
  /// In en, this message translates to:
  /// **'Oh no! Your sanction:'**
  String get ohNoSanction;

  /// No description provided for @month.
  ///
  /// In en, this message translates to:
  /// **'Month'**
  String get month;

  /// No description provided for @week.
  ///
  /// In en, this message translates to:
  /// **'Week'**
  String get week;

  /// No description provided for @habitLoop.
  ///
  /// In en, this message translates to:
  /// **'Habit loop'**
  String get habitLoop;

  /// No description provided for @habitLoopDescription.
  ///
  /// In en, this message translates to:
  /// **'Habit Loop is a psychological model describing the process of habit formation. It consists of three components: Cue, Routine, and Reward. The Cue triggers the Routine (habitual action), which is then reinforced by the Reward, creating a loop that makes the habit more ingrained and likely to be repeated.'**
  String get habitLoopDescription;

  /// No description provided for @cue.
  ///
  /// In en, this message translates to:
  /// **'Cue'**
  String get cue;

  /// No description provided for @cueDescription.
  ///
  /// In en, this message translates to:
  /// **'is the trigger that initiates your habit. It could be a specific time, location, feeling, or an event.'**
  String get cueDescription;

  /// No description provided for @routine.
  ///
  /// In en, this message translates to:
  /// **'Routine'**
  String get routine;

  /// No description provided for @routineDescription.
  ///
  /// In en, this message translates to:
  /// **'is the action you take in response to the cue. This is the habit itself.'**
  String get routineDescription;

  /// No description provided for @reward.
  ///
  /// In en, this message translates to:
  /// **'Reward'**
  String get reward;

  /// No description provided for @rewardDescription.
  ///
  /// In en, this message translates to:
  /// **'is the benefit or positive feeling you experience after performing the routine. It reinforces the habit.'**
  String get rewardDescription;

  /// No description provided for @editHabit.
  ///
  /// In en, this message translates to:
  /// **'Edit Habit'**
  String get editHabit;

  /// No description provided for @createHabit.
  ///
  /// In en, this message translates to:
  /// **'Create Habit'**
  String get createHabit;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @habitTitleEmptyError.
  ///
  /// In en, this message translates to:
  /// **'The habit title can not be empty.'**
  String get habitTitleEmptyError;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @exercise.
  ///
  /// In en, this message translates to:
  /// **'Exercise'**
  String get exercise;

  /// No description provided for @habit.
  ///
  /// In en, this message translates to:
  /// **'Habit'**
  String get habit;

  /// No description provided for @useTwoDayRule.
  ///
  /// In en, this message translates to:
  /// **'Use Two day rule'**
  String get useTwoDayRule;

  /// No description provided for @twoDayRule.
  ///
  /// In en, this message translates to:
  /// **'Two day rule'**
  String get twoDayRule;

  /// No description provided for @twoDayRuleDescription.
  ///
  /// In en, this message translates to:
  /// **'With two day rule, you can miss one day and do not lose a streak if the next day is successful.'**
  String get twoDayRuleDescription;

  /// No description provided for @advancedHabitBuilding.
  ///
  /// In en, this message translates to:
  /// **'Advanced habit building'**
  String get advancedHabitBuilding;

  /// No description provided for @advancedHabitBuildingDescription.
  ///
  /// In en, this message translates to:
  /// **'This section helps you better define your habits utilizing the Habit loop. You should define cues, routines, and rewards for every habit.'**
  String get advancedHabitBuildingDescription;

  /// No description provided for @at7AM.
  ///
  /// In en, this message translates to:
  /// **'At 7:00AM'**
  String get at7AM;

  /// No description provided for @do50PushUps.
  ///
  /// In en, this message translates to:
  /// **'Do 50 push ups'**
  String get do50PushUps;

  /// No description provided for @fifteenMinOfVideoGames.
  ///
  /// In en, this message translates to:
  /// **'15 min. of video games'**
  String get fifteenMinOfVideoGames;

  /// No description provided for @showReward.
  ///
  /// In en, this message translates to:
  /// **'Show reward'**
  String get showReward;

  /// No description provided for @remainderOfReward.
  ///
  /// In en, this message translates to:
  /// **'The reminder of the reward after a successful routine.'**
  String get remainderOfReward;

  /// No description provided for @habitContract.
  ///
  /// In en, this message translates to:
  /// **'Habit contract'**
  String get habitContract;

  /// No description provided for @habitContractDescription.
  ///
  /// In en, this message translates to:
  /// **'While positive reinforcement is recommended, some people may opt for a habit contract. A habit contract allows you to specify a sanction that will be imposed if you miss your habit, and may involve an accountability partner who helps supervise your goals.'**
  String get habitContractDescription;

  /// No description provided for @donateToCharity.
  ///
  /// In en, this message translates to:
  /// **'Donate 10\$ to charity'**
  String get donateToCharity;

  /// No description provided for @sanction.
  ///
  /// In en, this message translates to:
  /// **'Sanction'**
  String get sanction;

  /// No description provided for @showSanction.
  ///
  /// In en, this message translates to:
  /// **'Show sanction'**
  String get showSanction;

  /// No description provided for @remainderOfSanction.
  ///
  /// In en, this message translates to:
  /// **'The reminder of the sanction after a unsuccessful routine.'**
  String get remainderOfSanction;

  /// No description provided for @dan.
  ///
  /// In en, this message translates to:
  /// **'Dan'**
  String get dan;

  /// No description provided for @accountabilityPartner.
  ///
  /// In en, this message translates to:
  /// **'Accountability partner'**
  String get accountabilityPartner;

  /// No description provided for @add.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get add;

  /// No description provided for @haboNeedsPermission.
  ///
  /// In en, this message translates to:
  /// **'Habo needs permission to send notifications to work properly.'**
  String get haboNeedsPermission;

  /// No description provided for @allow.
  ///
  /// In en, this message translates to:
  /// **'Allow'**
  String get allow;

  /// No description provided for @date.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get date;

  /// No description provided for @check.
  ///
  /// In en, this message translates to:
  /// **'Check'**
  String get check;

  /// No description provided for @fail.
  ///
  /// In en, this message translates to:
  /// **'Fail'**
  String get fail;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @note.
  ///
  /// In en, this message translates to:
  /// **'Note'**
  String get note;

  /// No description provided for @yourCommentHere.
  ///
  /// In en, this message translates to:
  /// **'Your note here'**
  String get yourCommentHere;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @createYourFirstHabit.
  ///
  /// In en, this message translates to:
  /// **'Create your first habit.'**
  String get createYourFirstHabit;

  /// No description provided for @modify.
  ///
  /// In en, this message translates to:
  /// **'Modify'**
  String get modify;

  /// No description provided for @backupFailedError.
  ///
  /// In en, this message translates to:
  /// **'ERROR: Creating backup failed.'**
  String get backupFailedError;

  /// No description provided for @restoreFailedError.
  ///
  /// In en, this message translates to:
  /// **'ERROR: Restoring backup failed.'**
  String get restoreFailedError;

  /// No description provided for @habitDeleted.
  ///
  /// In en, this message translates to:
  /// **'Habit deleted.'**
  String get habitDeleted;

  /// No description provided for @undo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get undo;

  /// No description provided for @appNotifications.
  ///
  /// In en, this message translates to:
  /// **'App notifications'**
  String get appNotifications;

  /// No description provided for @appNotificationsChannel.
  ///
  /// In en, this message translates to:
  /// **'Notification channel for application notifications'**
  String get appNotificationsChannel;

  /// No description provided for @habitNotifications.
  ///
  /// In en, this message translates to:
  /// **'Habit notifications'**
  String get habitNotifications;

  /// No description provided for @habitNotificationsChannel.
  ///
  /// In en, this message translates to:
  /// **'Notification channel for habit notifications'**
  String get habitNotificationsChannel;

  /// No description provided for @doNotForgetToCheckYourHabits.
  ///
  /// In en, this message translates to:
  /// **'Do not forget to check your habits.'**
  String get doNotForgetToCheckYourHabits;

  /// No description provided for @themeSelect.
  ///
  /// In en, this message translates to:
  /// **'{theme, select, device {Device} light {Light} dark {Dark} oled {OLED black} other{Device}}'**
  String themeSelect(String theme);

  /// No description provided for @defineYourHabits.
  ///
  /// In en, this message translates to:
  /// **'Define your habits'**
  String get defineYourHabits;

  /// No description provided for @defineYourHabitsDescription.
  ///
  /// In en, this message translates to:
  /// **'To better stick to your habits, you can define:'**
  String get defineYourHabitsDescription;

  /// No description provided for @cueNumbered.
  ///
  /// In en, this message translates to:
  /// **'1. Cue'**
  String get cueNumbered;

  /// No description provided for @routineNumbered.
  ///
  /// In en, this message translates to:
  /// **'2. Routine'**
  String get routineNumbered;

  /// No description provided for @rewardNumbered.
  ///
  /// In en, this message translates to:
  /// **'3. Reward'**
  String get rewardNumbered;

  /// No description provided for @logYourDays.
  ///
  /// In en, this message translates to:
  /// **'Log your days'**
  String get logYourDays;

  /// No description provided for @successful.
  ///
  /// In en, this message translates to:
  /// **'Successful'**
  String get successful;

  /// No description provided for @notSoSuccessful.
  ///
  /// In en, this message translates to:
  /// **'Not so successful'**
  String get notSoSuccessful;

  /// No description provided for @skipDoesNotAffectStreaks.
  ///
  /// In en, this message translates to:
  /// **'Skip (does not affect streaks)'**
  String get skipDoesNotAffectStreaks;

  /// No description provided for @observeYourProgress.
  ///
  /// In en, this message translates to:
  /// **'Observe your progress'**
  String get observeYourProgress;

  /// No description provided for @trackYourProgress.
  ///
  /// In en, this message translates to:
  /// **'You can track your progress through the calendar view in every habit or on the statistics page.'**
  String get trackYourProgress;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'ar',
    'ca',
    'cs',
    'de',
    'en',
    'eo',
    'es',
    'fr',
    'he',
    'ia',
    'it',
    'ku',
    'pl',
    'pt',
    'ru',
    'sk',
    'sv',
    'ta',
    'tr',
    'uk',
    'vi',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+script codes are specified.
  switch (locale.languageCode) {
    case 'zh':
      {
        switch (locale.scriptCode) {
          case 'Hant':
            return AppLocalizationsZhHant();
        }
        break;
      }
  }

  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'pt':
      {
        switch (locale.countryCode) {
          case 'BR':
            return AppLocalizationsPtBr();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'ca':
      return AppLocalizationsCa();
    case 'cs':
      return AppLocalizationsCs();
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'eo':
      return AppLocalizationsEo();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'he':
      return AppLocalizationsHe();
    case 'ia':
      return AppLocalizationsIa();
    case 'it':
      return AppLocalizationsIt();
    case 'ku':
      return AppLocalizationsKu();
    case 'pl':
      return AppLocalizationsPl();
    case 'pt':
      return AppLocalizationsPt();
    case 'ru':
      return AppLocalizationsRu();
    case 'sk':
      return AppLocalizationsSk();
    case 'sv':
      return AppLocalizationsSv();
    case 'ta':
      return AppLocalizationsTa();
    case 'tr':
      return AppLocalizationsTr();
    case 'uk':
      return AppLocalizationsUk();
    case 'vi':
      return AppLocalizationsVi();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
