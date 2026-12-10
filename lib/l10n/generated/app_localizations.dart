import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_it.dart';
import 'app_localizations_nb.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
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

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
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
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('it'),
    Locale('nb'),
  ];

  /// No description provided for @accTitle.
  ///
  /// In en, this message translates to:
  /// **'Account & backup'**
  String get accTitle;

  /// No description provided for @accRowSignedOut.
  ///
  /// In en, this message translates to:
  /// **'Back up your data'**
  String get accRowSignedOut;

  /// No description provided for @accHeroTitle.
  ///
  /// In en, this message translates to:
  /// **'Keep your data safe'**
  String get accHeroTitle;

  /// No description provided for @accHeroBody.
  ///
  /// In en, this message translates to:
  /// **'Petaly works without an account, and your data stays on this phone. Sign in to keep a private backup and get everything back on a new phone.'**
  String get accHeroBody;

  /// No description provided for @accPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Only your account can read your backup, and you can delete it anytime.'**
  String get accPrivacy;

  /// No description provided for @accApple.
  ///
  /// In en, this message translates to:
  /// **'Continue with Apple'**
  String get accApple;

  /// No description provided for @accGoogle.
  ///
  /// In en, this message translates to:
  /// **'Continue with Google'**
  String get accGoogle;

  /// No description provided for @accOr.
  ///
  /// In en, this message translates to:
  /// **'or'**
  String get accOr;

  /// No description provided for @accEmailHint.
  ///
  /// In en, this message translates to:
  /// **'Your email'**
  String get accEmailHint;

  /// No description provided for @accSendLink.
  ///
  /// In en, this message translates to:
  /// **'Email me a sign-in link'**
  String get accSendLink;

  /// No description provided for @accEmailInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email address.'**
  String get accEmailInvalid;

  /// No description provided for @accSentTitle.
  ///
  /// In en, this message translates to:
  /// **'Check your email'**
  String get accSentTitle;

  /// No description provided for @accResend.
  ///
  /// In en, this message translates to:
  /// **'Send again'**
  String get accResend;

  /// No description provided for @accUseOther.
  ///
  /// In en, this message translates to:
  /// **'Use another email'**
  String get accUseOther;

  /// No description provided for @accBackupTitle.
  ///
  /// In en, this message translates to:
  /// **'Backup'**
  String get accBackupTitle;

  /// No description provided for @accNever.
  ///
  /// In en, this message translates to:
  /// **'Not backed up yet'**
  String get accNever;

  /// No description provided for @accSaving.
  ///
  /// In en, this message translates to:
  /// **'Backing up…'**
  String get accSaving;

  /// No description provided for @accFailed.
  ///
  /// In en, this message translates to:
  /// **'Backup failed. Check your connection and try again.'**
  String get accFailed;

  /// No description provided for @accAuto.
  ///
  /// In en, this message translates to:
  /// **'Automatic backup'**
  String get accAuto;

  /// No description provided for @accAutoHint.
  ///
  /// In en, this message translates to:
  /// **'A few seconds after each change.'**
  String get accAutoHint;

  /// No description provided for @accBackUpNow.
  ///
  /// In en, this message translates to:
  /// **'Back up now'**
  String get accBackUpNow;

  /// No description provided for @accRestore.
  ///
  /// In en, this message translates to:
  /// **'Restore from backup'**
  String get accRestore;

  /// No description provided for @accRestoreTitle.
  ///
  /// In en, this message translates to:
  /// **'Restore your backup?'**
  String get accRestoreTitle;

  /// No description provided for @accRestoreBody.
  ///
  /// In en, this message translates to:
  /// **'The data on this phone will be replaced by your account’s backup.'**
  String get accRestoreBody;

  /// No description provided for @accRestoreConfirm.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get accRestoreConfirm;

  /// No description provided for @accSignOut.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get accSignOut;

  /// No description provided for @accSignOutHint.
  ///
  /// In en, this message translates to:
  /// **'Your data stays on this phone.'**
  String get accSignOutHint;

  /// No description provided for @accDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete account'**
  String get accDelete;

  /// No description provided for @accDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete your account?'**
  String get accDeleteTitle;

  /// No description provided for @accDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'This deletes your account and its backup for good. The data on this phone stays.'**
  String get accDeleteBody;

  /// No description provided for @accDeleted.
  ///
  /// In en, this message translates to:
  /// **'Your account was deleted.'**
  String get accDeleted;

  /// No description provided for @accSignedOutToast.
  ///
  /// In en, this message translates to:
  /// **'Signed out. Your data is still on this phone.'**
  String get accSignedOutToast;

  /// No description provided for @accRestored.
  ///
  /// In en, this message translates to:
  /// **'Your backup is restored.'**
  String get accRestored;

  /// No description provided for @accBackedUp.
  ///
  /// In en, this message translates to:
  /// **'Backed up.'**
  String get accBackedUp;

  /// No description provided for @accChoiceTitle.
  ///
  /// In en, this message translates to:
  /// **'A backup was found'**
  String get accChoiceTitle;

  /// No description provided for @accUseBackup.
  ///
  /// In en, this message translates to:
  /// **'Use the backup'**
  String get accUseBackup;

  /// No description provided for @accKeepPhone.
  ///
  /// In en, this message translates to:
  /// **'Keep this phone’s data'**
  String get accKeepPhone;

  /// No description provided for @accKeepPhoneHint.
  ///
  /// In en, this message translates to:
  /// **'The backup will be replaced by this phone’s data.'**
  String get accKeepPhoneHint;

  /// No description provided for @accErrUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Accounts aren’t available in this version.'**
  String get accErrUnavailable;

  /// No description provided for @accErrOffline.
  ///
  /// In en, this message translates to:
  /// **'Can’t connect. Check your internet and try again.'**
  String get accErrOffline;

  /// No description provided for @accErrFailed.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get accErrFailed;

  /// No description provided for @accCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get accCancel;

  /// No description provided for @accSentBody.
  ///
  /// In en, this message translates to:
  /// **'We sent a sign-in link to {email}. Open it on this phone to sign in. It may take a minute.'**
  String accSentBody(String email);

  /// No description provided for @accSignedInAs.
  ///
  /// In en, this message translates to:
  /// **'Signed in as {name}'**
  String accSignedInAs(String name);

  /// No description provided for @accLast.
  ///
  /// In en, this message translates to:
  /// **'Last backup: {time}'**
  String accLast(String time);

  /// No description provided for @accChoiceBody.
  ///
  /// In en, this message translates to:
  /// **'Your account has a backup from {date}, and this phone has data too. Which one do you want to keep?'**
  String accChoiceBody(String date);

  /// No description provided for @advTitle.
  ///
  /// In en, this message translates to:
  /// **'Daily advice'**
  String get advTitle;

  /// No description provided for @advSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Short, plain reads about your cycle and your body.'**
  String get advSubtitle;

  /// No description provided for @advSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search articles'**
  String get advSearchHint;

  /// No description provided for @advClearSearch.
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get advClearSearch;

  /// No description provided for @advAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get advAll;

  /// No description provided for @advSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get advSaved;

  /// No description provided for @advGettingStarted.
  ///
  /// In en, this message translates to:
  /// **'Getting started'**
  String get advGettingStarted;

  /// No description provided for @advSeeAll.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get advSeeAll;

  /// No description provided for @advSeeAllIn.
  ///
  /// In en, this message translates to:
  /// **'See all in {section}'**
  String advSeeAllIn(String section);

  /// No description provided for @advFeatured.
  ///
  /// In en, this message translates to:
  /// **'Featured · {category}'**
  String advFeatured(String category);

  /// No description provided for @advFeaturedLabel.
  ///
  /// In en, this message translates to:
  /// **'Featured: {title}'**
  String advFeaturedLabel(String title);

  /// No description provided for @advRead.
  ///
  /// In en, this message translates to:
  /// **'Read'**
  String get advRead;

  /// No description provided for @advReadingTime.
  ///
  /// In en, this message translates to:
  /// **'{minutes, plural, other{{minutes} min read}}'**
  String advReadingTime(int minutes);

  /// No description provided for @advReadingTimeLong.
  ///
  /// In en, this message translates to:
  /// **'{minutes, plural, =1{1 minute read} other{{minutes} minute read}}'**
  String advReadingTimeLong(int minutes);

  /// No description provided for @advArticleCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 article} other{{count} articles}}'**
  String advArticleCount(int count);

  /// No description provided for @advNoMatchTitle.
  ///
  /// In en, this message translates to:
  /// **'No articles match \"{query}\".'**
  String advNoMatchTitle(String query);

  /// No description provided for @advNoMatchHint.
  ///
  /// In en, this message translates to:
  /// **'Try another word, like cramps, sleep or ovulation.'**
  String get advNoMatchHint;

  /// No description provided for @advSavedEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Nothing saved yet.'**
  String get advSavedEmptyTitle;

  /// No description provided for @advSavedEmptyHint.
  ///
  /// In en, this message translates to:
  /// **'Tap the bookmark at the top of any article to keep it here for later.'**
  String get advSavedEmptyHint;

  /// No description provided for @advSaveArticle.
  ///
  /// In en, this message translates to:
  /// **'Save article'**
  String get advSaveArticle;

  /// No description provided for @advRemoveSaved.
  ///
  /// In en, this message translates to:
  /// **'Remove from saved'**
  String get advRemoveSaved;

  /// No description provided for @advDoctorTitle.
  ///
  /// In en, this message translates to:
  /// **'When to see a doctor'**
  String get advDoctorTitle;

  /// No description provided for @advSources.
  ///
  /// In en, this message translates to:
  /// **'Sources'**
  String get advSources;

  /// No description provided for @advEducationNote.
  ///
  /// In en, this message translates to:
  /// **'Education only, not medical advice. If something worries you, talk to a doctor or nurse.'**
  String get advEducationNote;

  /// No description provided for @advKeepReading.
  ///
  /// In en, this message translates to:
  /// **'Keep reading'**
  String get advKeepReading;

  /// No description provided for @advCatCycle.
  ///
  /// In en, this message translates to:
  /// **'Your cycle'**
  String get advCatCycle;

  /// No description provided for @advCatPeriods.
  ///
  /// In en, this message translates to:
  /// **'Periods'**
  String get advCatPeriods;

  /// No description provided for @advCatSymptoms.
  ///
  /// In en, this message translates to:
  /// **'Symptoms & body'**
  String get advCatSymptoms;

  /// No description provided for @advCatFertility.
  ///
  /// In en, this message translates to:
  /// **'Fertility & trying'**
  String get advCatFertility;

  /// No description provided for @advCatPregnancy.
  ///
  /// In en, this message translates to:
  /// **'Pregnancy basics'**
  String get advCatPregnancy;

  /// No description provided for @advCatMind.
  ///
  /// In en, this message translates to:
  /// **'Mind & mood'**
  String get advCatMind;

  /// No description provided for @advCatNutrition.
  ///
  /// In en, this message translates to:
  /// **'Nutrition & movement'**
  String get advCatNutrition;

  /// No description provided for @advCatApp.
  ///
  /// In en, this message translates to:
  /// **'Using Petaly'**
  String get advCatApp;

  /// No description provided for @askTitle.
  ///
  /// In en, this message translates to:
  /// **'Ask Petaly'**
  String get askTitle;

  /// No description provided for @askIntro.
  ///
  /// In en, this message translates to:
  /// **'Why do you feel like this today? Answers based on your own logs.'**
  String get askIntro;

  /// No description provided for @askEducation.
  ///
  /// In en, this message translates to:
  /// **'Education only, not medical advice.'**
  String get askEducation;

  /// No description provided for @askSuggestToday.
  ///
  /// In en, this message translates to:
  /// **'Why do I feel like this today?'**
  String get askSuggestToday;

  /// No description provided for @askSuggestTired.
  ///
  /// In en, this message translates to:
  /// **'Why am I so tired?'**
  String get askSuggestTired;

  /// No description provided for @askSuggestNormal.
  ///
  /// In en, this message translates to:
  /// **'What’s normal during my cycle?'**
  String get askSuggestNormal;

  /// No description provided for @askSuggestCravings.
  ///
  /// In en, this message translates to:
  /// **'Why do I get cravings before my period?'**
  String get askSuggestCravings;

  /// No description provided for @askHint.
  ///
  /// In en, this message translates to:
  /// **'Ask about your body or your cycle…'**
  String get askHint;

  /// No description provided for @askSend.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get askSend;

  /// No description provided for @askThinking.
  ///
  /// In en, this message translates to:
  /// **'Petaly is thinking… this can take up to a minute.'**
  String get askThinking;

  /// No description provided for @askConsentTitle.
  ///
  /// In en, this message translates to:
  /// **'Before your first question'**
  String get askConsentTitle;

  /// No description provided for @askConsentBody.
  ///
  /// In en, this message translates to:
  /// **'To answer, Petaly sends your question and a summary of your logs (cycle day and phase, cycle lengths, and what you logged in the last 7 days, such as flow, symptoms, moods and habits) to an AI service run by Google. Never your name, notes, sex or weight. Petaly stores nothing. Answers are education only, not medical advice.'**
  String get askConsentBody;

  /// No description provided for @askConsentAgree.
  ///
  /// In en, this message translates to:
  /// **'I agree'**
  String get askConsentAgree;

  /// No description provided for @askConsentNotNow.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get askConsentNotNow;

  /// No description provided for @askLimit.
  ///
  /// In en, this message translates to:
  /// **'You’ve used today’s free questions. Come back tomorrow.'**
  String get askLimit;

  /// No description provided for @askErrNotConfigured.
  ///
  /// In en, this message translates to:
  /// **'The assistant isn’t ready yet. Please try again later.'**
  String get askErrNotConfigured;

  /// No description provided for @askErrBusy.
  ///
  /// In en, this message translates to:
  /// **'Lots of questions right now. Try again in a minute.'**
  String get askErrBusy;

  /// No description provided for @askErrOffline.
  ///
  /// In en, this message translates to:
  /// **'Can’t reach the assistant. Check your connection.'**
  String get askErrOffline;

  /// No description provided for @askErrFailed.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get askErrFailed;

  /// No description provided for @askNewChat.
  ///
  /// In en, this message translates to:
  /// **'New conversation'**
  String get askNewChat;

  /// No description provided for @askNotSaved.
  ///
  /// In en, this message translates to:
  /// **'This conversation is not saved.'**
  String get askNotSaved;

  /// No description provided for @askLeft.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 free question left today} other{{count} free questions left today}}'**
  String askLeft(int count);

  /// No description provided for @bdEnergy.
  ///
  /// In en, this message translates to:
  /// **'Energy'**
  String get bdEnergy;

  /// No description provided for @bdSleep.
  ///
  /// In en, this message translates to:
  /// **'Sleep'**
  String get bdSleep;

  /// No description provided for @bdMood.
  ///
  /// In en, this message translates to:
  /// **'Mood'**
  String get bdMood;

  /// No description provided for @bdFromLog.
  ///
  /// In en, this message translates to:
  /// **'From your log'**
  String get bdFromLog;

  /// No description provided for @bdEnergyV0.
  ///
  /// In en, this message translates to:
  /// **'Lower'**
  String get bdEnergyV0;

  /// No description provided for @bdEnergyV1.
  ///
  /// In en, this message translates to:
  /// **'Rising'**
  String get bdEnergyV1;

  /// No description provided for @bdEnergyV2.
  ///
  /// In en, this message translates to:
  /// **'At its peak'**
  String get bdEnergyV2;

  /// No description provided for @bdEnergyV3.
  ///
  /// In en, this message translates to:
  /// **'Winding down'**
  String get bdEnergyV3;

  /// No description provided for @bdSleepV0.
  ///
  /// In en, this message translates to:
  /// **'Needs more rest'**
  String get bdSleepV0;

  /// No description provided for @bdSleepV1.
  ///
  /// In en, this message translates to:
  /// **'Restful'**
  String get bdSleepV1;

  /// No description provided for @bdSleepV2.
  ///
  /// In en, this message translates to:
  /// **'Usually steady'**
  String get bdSleepV2;

  /// No description provided for @bdSleepV3.
  ///
  /// In en, this message translates to:
  /// **'Lighter'**
  String get bdSleepV3;

  /// No description provided for @bdMoodV0.
  ///
  /// In en, this message translates to:
  /// **'Turned inward'**
  String get bdMoodV0;

  /// No description provided for @bdMoodV1.
  ///
  /// In en, this message translates to:
  /// **'Brighter'**
  String get bdMoodV1;

  /// No description provided for @bdMoodV2.
  ///
  /// In en, this message translates to:
  /// **'Outgoing'**
  String get bdMoodV2;

  /// No description provided for @bdMoodV3.
  ///
  /// In en, this message translates to:
  /// **'More sensitive'**
  String get bdMoodV3;

  /// No description provided for @bdEnergyB0.
  ///
  /// In en, this message translates to:
  /// **'Hormones are at their lowest during your period, so many people feel slower. Gentle movement and iron-rich meals can help.'**
  String get bdEnergyB0;

  /// No description provided for @bdEnergyB1.
  ///
  /// In en, this message translates to:
  /// **'Estrogen climbs after your period. Many people feel more energy and focus: a good time to start new things.'**
  String get bdEnergyB1;

  /// No description provided for @bdEnergyB2.
  ///
  /// In en, this message translates to:
  /// **'Around ovulation estrogen peaks. Many people feel at their most energetic and social.'**
  String get bdEnergyB2;

  /// No description provided for @bdEnergyB3.
  ///
  /// In en, this message translates to:
  /// **'Progesterone rises after ovulation. Energy often softens, especially in the last days before your period.'**
  String get bdEnergyB3;

  /// No description provided for @bdSleepB0.
  ///
  /// In en, this message translates to:
  /// **'Cramps and hormone shifts can disturb sleep during your period. An earlier night and some warmth can help.'**
  String get bdSleepB0;

  /// No description provided for @bdSleepB1.
  ///
  /// In en, this message translates to:
  /// **'Many people sleep well in this phase. A steady bedtime helps you bank good rest.'**
  String get bdSleepB1;

  /// No description provided for @bdSleepB2.
  ///
  /// In en, this message translates to:
  /// **'Sleep is often steady around ovulation. Morning light helps keep your rhythm.'**
  String get bdSleepB2;

  /// No description provided for @bdSleepB3.
  ///
  /// In en, this message translates to:
  /// **'Progesterone warms your body a little, so sleep can feel lighter before your period. A cooler room can help.'**
  String get bdSleepB3;

  /// No description provided for @bdMoodB0.
  ///
  /// In en, this message translates to:
  /// **'Many people want more quiet during their period. It\'s a good time to slow down and check in with yourself.'**
  String get bdMoodB0;

  /// No description provided for @bdMoodB1.
  ///
  /// In en, this message translates to:
  /// **'Rising estrogen often lifts mood and motivation. Notice what feels easy this week.'**
  String get bdMoodB1;

  /// No description provided for @bdMoodB2.
  ///
  /// In en, this message translates to:
  /// **'Many people feel more confident and social around ovulation.'**
  String get bdMoodB2;

  /// No description provided for @bdMoodB3.
  ///
  /// In en, this message translates to:
  /// **'Shifting hormones can make feelings stronger before your period. That\'s common, and it passes.'**
  String get bdMoodB3;

  /// No description provided for @bdAskEnergy.
  ///
  /// In en, this message translates to:
  /// **'Why is my energy like this today?'**
  String get bdAskEnergy;

  /// No description provided for @bdAskSleep.
  ///
  /// In en, this message translates to:
  /// **'Why does my sleep change during my cycle?'**
  String get bdAskSleep;

  /// No description provided for @bdAskMood.
  ///
  /// In en, this message translates to:
  /// **'Why does my mood change during my cycle?'**
  String get bdAskMood;

  /// No description provided for @cvPredicted.
  ///
  /// In en, this message translates to:
  /// **'Predicted'**
  String get cvPredicted;

  /// No description provided for @cvFertile.
  ///
  /// In en, this message translates to:
  /// **'Fertile'**
  String get cvFertile;

  /// No description provided for @cvMayStart.
  ///
  /// In en, this message translates to:
  /// **'May start'**
  String get cvMayStart;

  /// No description provided for @cvEstimates.
  ///
  /// In en, this message translates to:
  /// **'Predicted days, fertile window and ovulation are estimates.'**
  String get cvEstimates;

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'Petaly'**
  String get appName;

  /// No description provided for @commonContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get commonContinue;

  /// No description provided for @commonDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get commonDone;

  /// No description provided for @commonCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get commonCancel;

  /// No description provided for @commonSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get commonSave;

  /// No description provided for @commonBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get commonBack;

  /// No description provided for @commonClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get commonClose;

  /// No description provided for @commonSkipForNow.
  ///
  /// In en, this message translates to:
  /// **'Skip for now'**
  String get commonSkipForNow;

  /// No description provided for @commonGotIt.
  ///
  /// In en, this message translates to:
  /// **'Got it'**
  String get commonGotIt;

  /// No description provided for @commonTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again.'**
  String get commonTryAgain;

  /// No description provided for @commonToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get commonToday;

  /// No description provided for @settingsLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguage;

  /// No description provided for @settingsLanguageSystem.
  ///
  /// In en, this message translates to:
  /// **'Phone language'**
  String get settingsLanguageSystem;

  /// No description provided for @settingsLanguageSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose your language'**
  String get settingsLanguageSheetTitle;

  /// No description provided for @settingsLanguageSystemHint.
  ///
  /// In en, this message translates to:
  /// **'Follows your phone: {language}'**
  String settingsLanguageSystemHint(String language);

  /// No description provided for @logPrevDay.
  ///
  /// In en, this message translates to:
  /// **'Previous day'**
  String get logPrevDay;

  /// No description provided for @logNextDay.
  ///
  /// In en, this message translates to:
  /// **'Next day'**
  String get logNextDay;

  /// No description provided for @logCycleDay.
  ///
  /// In en, this message translates to:
  /// **'Cycle day {day}'**
  String logCycleDay(int day);

  /// No description provided for @logSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search symptoms, mood, tests…'**
  String get logSearchHint;

  /// No description provided for @logSearchClear.
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get logSearchClear;

  /// No description provided for @logNoMatch.
  ///
  /// In en, this message translates to:
  /// **'Nothing matches “{query}”. Try another word.'**
  String logNoMatch(String query);

  /// No description provided for @logCategories.
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get logCategories;

  /// No description provided for @logEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get logEdit;

  /// No description provided for @logEditCategories.
  ///
  /// In en, this message translates to:
  /// **'Edit categories'**
  String get logEditCategories;

  /// No description provided for @logSaveDay.
  ///
  /// In en, this message translates to:
  /// **'Save day'**
  String get logSaveDay;

  /// No description provided for @logSavedToday.
  ///
  /// In en, this message translates to:
  /// **'Saved for today.'**
  String get logSavedToday;

  /// No description provided for @logSavedOn.
  ///
  /// In en, this message translates to:
  /// **'Saved for {date}.'**
  String logSavedOn(String date);

  /// No description provided for @logSaveDayError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save this day. Try again.'**
  String get logSaveDayError;

  /// No description provided for @logSaveStorageError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save. Your phone may be out of storage. Free some space and try again.'**
  String get logSaveStorageError;

  /// No description provided for @logCatPeriod.
  ///
  /// In en, this message translates to:
  /// **'Period'**
  String get logCatPeriod;

  /// No description provided for @logCatMood.
  ///
  /// In en, this message translates to:
  /// **'Mood'**
  String get logCatMood;

  /// No description provided for @logCatSymptoms.
  ///
  /// In en, this message translates to:
  /// **'Symptoms'**
  String get logCatSymptoms;

  /// No description provided for @logCatDischarge.
  ///
  /// In en, this message translates to:
  /// **'Vaginal discharge'**
  String get logCatDischarge;

  /// No description provided for @logCatSex.
  ///
  /// In en, this message translates to:
  /// **'Sex and sex drive'**
  String get logCatSex;

  /// No description provided for @logCatActivity.
  ///
  /// In en, this message translates to:
  /// **'Physical activity'**
  String get logCatActivity;

  /// No description provided for @logCatTests.
  ///
  /// In en, this message translates to:
  /// **'Tests'**
  String get logCatTests;

  /// No description provided for @logCatPills.
  ///
  /// In en, this message translates to:
  /// **'Pills'**
  String get logCatPills;

  /// No description provided for @logCatWater.
  ///
  /// In en, this message translates to:
  /// **'Water'**
  String get logCatWater;

  /// No description provided for @logCatWeight.
  ///
  /// In en, this message translates to:
  /// **'Weight'**
  String get logCatWeight;

  /// No description provided for @logCatTemperature.
  ///
  /// In en, this message translates to:
  /// **'Basal temperature'**
  String get logCatTemperature;

  /// No description provided for @logCatNotes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get logCatNotes;

  /// No description provided for @logKwPeriod.
  ///
  /// In en, this message translates to:
  /// **'flow started bleeding'**
  String get logKwPeriod;

  /// No description provided for @logKwWater.
  ///
  /// In en, this message translates to:
  /// **'drink glasses'**
  String get logKwWater;

  /// No description provided for @logKwWeight.
  ///
  /// In en, this message translates to:
  /// **'kg lb'**
  String get logKwWeight;

  /// No description provided for @logKwTemperature.
  ///
  /// In en, this message translates to:
  /// **'body temperature'**
  String get logKwTemperature;

  /// No description provided for @logKwTests.
  ///
  /// In en, this message translates to:
  /// **'ovulation pregnancy test'**
  String get logKwTests;

  /// No description provided for @logKwPills.
  ///
  /// In en, this message translates to:
  /// **'add pill birth control'**
  String get logKwPills;

  /// No description provided for @logPeriodStarted.
  ///
  /// In en, this message translates to:
  /// **'Period started this day'**
  String get logPeriodStarted;

  /// No description provided for @logOvulationTest.
  ///
  /// In en, this message translates to:
  /// **'Ovulation test result'**
  String get logOvulationTest;

  /// No description provided for @logPregnancyTest.
  ///
  /// In en, this message translates to:
  /// **'Pregnancy test result'**
  String get logPregnancyTest;

  /// No description provided for @logWaterServing.
  ///
  /// In en, this message translates to:
  /// **'1 glass = 250 ml'**
  String get logWaterServing;

  /// No description provided for @logWaterLess.
  ///
  /// In en, this message translates to:
  /// **'One glass less'**
  String get logWaterLess;

  /// No description provided for @logWaterMore.
  ///
  /// In en, this message translates to:
  /// **'One glass more'**
  String get logWaterMore;

  /// No description provided for @logWaterGoal.
  ///
  /// In en, this message translates to:
  /// **'{goal, plural, =1{/ 1 glass} other{/ {goal} glasses}}'**
  String logWaterGoal(int goal);

  /// No description provided for @logWaterValue.
  ///
  /// In en, this message translates to:
  /// **'{goal, plural, =1{{count} of 1 glass} other{{count} of {goal} glasses}}'**
  String logWaterValue(int count, int goal);

  /// No description provided for @logWeightPrompt.
  ///
  /// In en, this message translates to:
  /// **'Log your weight'**
  String get logWeightPrompt;

  /// No description provided for @logWeightPicker.
  ///
  /// In en, this message translates to:
  /// **'Your weight'**
  String get logWeightPicker;

  /// No description provided for @logTempPrompt.
  ///
  /// In en, this message translates to:
  /// **'Log your temperature'**
  String get logTempPrompt;

  /// No description provided for @logClearWeight.
  ///
  /// In en, this message translates to:
  /// **'Clear weight'**
  String get logClearWeight;

  /// No description provided for @logEditWeight.
  ///
  /// In en, this message translates to:
  /// **'Edit weight'**
  String get logEditWeight;

  /// No description provided for @logClearTemp.
  ///
  /// In en, this message translates to:
  /// **'Clear basal temperature'**
  String get logClearTemp;

  /// No description provided for @logEditTemp.
  ///
  /// In en, this message translates to:
  /// **'Edit basal temperature'**
  String get logEditTemp;

  /// No description provided for @logUnitKg.
  ///
  /// In en, this message translates to:
  /// **'kg'**
  String get logUnitKg;

  /// No description provided for @logUnitLb.
  ///
  /// In en, this message translates to:
  /// **'lb'**
  String get logUnitLb;

  /// No description provided for @logBirthControl.
  ///
  /// In en, this message translates to:
  /// **'Birth control pill'**
  String get logBirthControl;

  /// No description provided for @logOtherPills.
  ///
  /// In en, this message translates to:
  /// **'Other pills'**
  String get logOtherPills;

  /// No description provided for @logAddPill.
  ///
  /// In en, this message translates to:
  /// **'Add pill'**
  String get logAddPill;

  /// No description provided for @logEditPills.
  ///
  /// In en, this message translates to:
  /// **'Edit pills'**
  String get logEditPills;

  /// No description provided for @logNotesHintToday.
  ///
  /// In en, this message translates to:
  /// **'Anything else about today?'**
  String get logNotesHintToday;

  /// No description provided for @logNotesHintDay.
  ///
  /// In en, this message translates to:
  /// **'Anything else about this day?'**
  String get logNotesHintDay;

  /// No description provided for @logLayoutHint.
  ///
  /// In en, this message translates to:
  /// **'Drag to reorder. Turn off what you don’t track.'**
  String get logLayoutHint;

  /// No description provided for @logReorder.
  ///
  /// In en, this message translates to:
  /// **'Reorder {category}'**
  String logReorder(String category);

  /// No description provided for @logAlwaysOn.
  ///
  /// In en, this message translates to:
  /// **'Always on'**
  String get logAlwaysOn;

  /// No description provided for @logShowCategory.
  ///
  /// In en, this message translates to:
  /// **'Show {category}'**
  String logShowCategory(String category);

  /// No description provided for @logResetDefault.
  ///
  /// In en, this message translates to:
  /// **'Reset to default'**
  String get logResetDefault;

  /// No description provided for @logPillsHint.
  ///
  /// In en, this message translates to:
  /// **'Vitamins, iron, pain relief… Add the ones you take, then tick them in your log.'**
  String get logPillsHint;

  /// No description provided for @logPillName.
  ///
  /// In en, this message translates to:
  /// **'Pill name'**
  String get logPillName;

  /// No description provided for @logPillDuplicate.
  ///
  /// In en, this message translates to:
  /// **'This pill is already in your list.'**
  String get logPillDuplicate;

  /// No description provided for @logNoPills.
  ///
  /// In en, this message translates to:
  /// **'No pills yet.'**
  String get logNoPills;

  /// No description provided for @logRemovePill.
  ///
  /// In en, this message translates to:
  /// **'Remove {pill}'**
  String logRemovePill(String pill);

  /// No description provided for @remPatterns.
  ///
  /// In en, this message translates to:
  /// **'Symptom heads-up'**
  String get remPatterns;

  /// No description provided for @remPatternsHint.
  ///
  /// In en, this message translates to:
  /// **'The morning a symptom you often log may come back (from your patterns).'**
  String get remPatternsHint;

  /// No description provided for @notifPatternBody.
  ///
  /// In en, this message translates to:
  /// **'You often log it at this point in your cycle. Plan something gentle for yourself today.'**
  String get notifPatternBody;

  /// No description provided for @ciGood.
  ///
  /// In en, this message translates to:
  /// **'😊 Good'**
  String get ciGood;

  /// No description provided for @ciOkay.
  ///
  /// In en, this message translates to:
  /// **'😐 Okay'**
  String get ciOkay;

  /// No description provided for @ciLow.
  ///
  /// In en, this message translates to:
  /// **'😔 Low'**
  String get ciLow;

  /// No description provided for @notifPatternTitle.
  ///
  /// In en, this message translates to:
  /// **'{symptom} may come back today'**
  String notifPatternTitle(String symptom);

  /// No description provided for @hlRowHint.
  ///
  /// In en, this message translates to:
  /// **'Sleep, steps and weight'**
  String get hlRowHint;

  /// No description provided for @hlIntro.
  ///
  /// In en, this message translates to:
  /// **'Connect to see your sleep and steps next to your cycle, and to add your weight to your log automatically. Petaly only reads this data. It stays on your phone, unless you turn on backup in your account.'**
  String get hlIntro;

  /// No description provided for @hlConnect.
  ///
  /// In en, this message translates to:
  /// **'Connect'**
  String get hlConnect;

  /// No description provided for @hlConnected.
  ///
  /// In en, this message translates to:
  /// **'Connected'**
  String get hlConnected;

  /// No description provided for @hlDisconnect.
  ///
  /// In en, this message translates to:
  /// **'Disconnect'**
  String get hlDisconnect;

  /// No description provided for @hlRevokeNote.
  ///
  /// In en, this message translates to:
  /// **'To remove access completely, open your phone’s Health settings.'**
  String get hlRevokeNote;

  /// No description provided for @hlDenied.
  ///
  /// In en, this message translates to:
  /// **'Access was not given. You can allow it in your phone’s Health settings.'**
  String get hlDenied;

  /// No description provided for @hlUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Health data isn’t available on this phone. On Android, install Health Connect.'**
  String get hlUnavailable;

  /// No description provided for @hlCardTitle.
  ///
  /// In en, this message translates to:
  /// **'From your health data'**
  String get hlCardTitle;

  /// No description provided for @hlNoData.
  ///
  /// In en, this message translates to:
  /// **'No sleep or steps recorded yet today.'**
  String get hlNoData;

  /// No description provided for @hlSleep.
  ///
  /// In en, this message translates to:
  /// **'{hours} h {minutes} min sleep'**
  String hlSleep(int hours, int minutes);

  /// No description provided for @hlSteps.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 step} other{{count} steps}}'**
  String hlSteps(int count);

  /// No description provided for @hlWeightsAdded.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 weight added to your log} other{{count} weights added to your log}}'**
  String hlWeightsAdded(int count);

  /// No description provided for @ins2AvgCycle.
  ///
  /// In en, this message translates to:
  /// **'Average cycle length'**
  String get ins2AvgCycle;

  /// No description provided for @ins2AvgPeriod.
  ///
  /// In en, this message translates to:
  /// **'Average period length'**
  String get ins2AvgPeriod;

  /// No description provided for @ins2Variation.
  ///
  /// In en, this message translates to:
  /// **'Cycle length variation'**
  String get ins2Variation;

  /// No description provided for @ins2Regular.
  ///
  /// In en, this message translates to:
  /// **'Regular'**
  String get ins2Regular;

  /// No description provided for @ins2Irregular.
  ///
  /// In en, this message translates to:
  /// **'Irregular'**
  String get ins2Irregular;

  /// No description provided for @ins2NeedMore.
  ///
  /// In en, this message translates to:
  /// **'Needs 3 cycles'**
  String get ins2NeedMore;

  /// No description provided for @ins2InfoCycle.
  ///
  /// In en, this message translates to:
  /// **'A cycle runs from the first day of one period to the day before the next. For adults, 21 to 35 days is usual, and it can change a little from month to month.'**
  String get ins2InfoCycle;

  /// No description provided for @ins2InfoPeriod.
  ///
  /// In en, this message translates to:
  /// **'Bleeding usually lasts 2 to 7 days. Periods longer than 7 days, or very heavy ones, are worth mentioning to a doctor.'**
  String get ins2InfoPeriod;

  /// No description provided for @ins2InfoVariation.
  ///
  /// In en, this message translates to:
  /// **'The difference between your longest and shortest recent cycles. Up to 7 days is considered regular. Stress, travel, illness or changes in weight can make it vary.'**
  String get ins2InfoVariation;

  /// No description provided for @ins2GotIt.
  ///
  /// In en, this message translates to:
  /// **'Got it'**
  String get ins2GotIt;

  /// No description provided for @ins2Trends.
  ///
  /// In en, this message translates to:
  /// **'Cycle trends'**
  String get ins2Trends;

  /// No description provided for @ins2TrendEmpty.
  ///
  /// In en, this message translates to:
  /// **'Log 2 periods to see how your cycle length changes.'**
  String get ins2TrendEmpty;

  /// No description provided for @ins2Band.
  ///
  /// In en, this message translates to:
  /// **'Usual range (21–35 days)'**
  String get ins2Band;

  /// No description provided for @ins2LegOvulation.
  ///
  /// In en, this message translates to:
  /// **'Ovulation'**
  String get ins2LegOvulation;

  /// No description provided for @ins2Last3.
  ///
  /// In en, this message translates to:
  /// **'Last 3'**
  String get ins2Last3;

  /// No description provided for @ins2All.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get ins2All;

  /// No description provided for @ins2History.
  ///
  /// In en, this message translates to:
  /// **'Cycle history'**
  String get ins2History;

  /// No description provided for @ins2Report.
  ///
  /// In en, this message translates to:
  /// **'Report for a doctor'**
  String get ins2Report;

  /// No description provided for @ins2ReportBody.
  ///
  /// In en, this message translates to:
  /// **'A clear summary of your cycles and symptoms to share at your next appointment.'**
  String get ins2ReportBody;

  /// No description provided for @ins2ReportCta.
  ///
  /// In en, this message translates to:
  /// **'Create report'**
  String get ins2ReportCta;

  /// No description provided for @ins2AskTitle.
  ///
  /// In en, this message translates to:
  /// **'Questions about your cycle?'**
  String get ins2AskTitle;

  /// No description provided for @ins2AskBody.
  ///
  /// In en, this message translates to:
  /// **'Petaly explains your own patterns in plain words.'**
  String get ins2AskBody;

  /// No description provided for @repPreview.
  ///
  /// In en, this message translates to:
  /// **'Report preview'**
  String get repPreview;

  /// No description provided for @repShare.
  ///
  /// In en, this message translates to:
  /// **'Share PDF'**
  String get repShare;

  /// No description provided for @repTitle.
  ///
  /// In en, this message translates to:
  /// **'Cycle report'**
  String get repTitle;

  /// No description provided for @repSummary.
  ///
  /// In en, this message translates to:
  /// **'Summary'**
  String get repSummary;

  /// No description provided for @repCycles.
  ///
  /// In en, this message translates to:
  /// **'Cycles'**
  String get repCycles;

  /// No description provided for @repColStart.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get repColStart;

  /// No description provided for @repColCycle.
  ///
  /// In en, this message translates to:
  /// **'Cycle'**
  String get repColCycle;

  /// No description provided for @repColPeriod.
  ///
  /// In en, this message translates to:
  /// **'Period'**
  String get repColPeriod;

  /// No description provided for @repInProgress.
  ///
  /// In en, this message translates to:
  /// **'in progress'**
  String get repInProgress;

  /// No description provided for @repSymptoms.
  ///
  /// In en, this message translates to:
  /// **'Most logged symptoms'**
  String get repSymptoms;

  /// No description provided for @repMoods.
  ///
  /// In en, this message translates to:
  /// **'Most logged moods'**
  String get repMoods;

  /// No description provided for @repNone.
  ///
  /// In en, this message translates to:
  /// **'Nothing logged yet.'**
  String get repNone;

  /// No description provided for @repDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Made with Petaly from the user’s own logs. Predictions are estimates. This report is not a diagnosis.'**
  String get repDisclaimer;

  /// No description provided for @repNoData.
  ///
  /// In en, this message translates to:
  /// **'Log at least one period to create a report.'**
  String get repNoData;

  /// No description provided for @repError.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t create the report. Please try again.'**
  String get repError;

  /// No description provided for @ins2Based.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Log your periods to see your insights} =1{Based on 1 cycle you logged} other{Based on {count} cycles you logged}}'**
  String ins2Based(int count);

  /// No description provided for @ins2VarDays.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =0{No variation} =1{1 day} other{{days} days}}'**
  String ins2VarDays(int days);

  /// No description provided for @ins2TrendAllIn.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Your last complete cycle was within the usual range.} other{Your last {count} complete cycles were within the usual range.}}'**
  String ins2TrendAllIn(int count);

  /// No description provided for @ins2TrendSomeOut.
  ///
  /// In en, this message translates to:
  /// **'{out, plural, =1{1 of your last {total} cycles was outside the usual range. This can happen; if it keeps happening, talk to a doctor.} other{{out} of your last {total} cycles were outside the usual range. If it keeps happening, talk to a doctor.}}'**
  String ins2TrendSomeOut(int out, int total);

  /// No description provided for @repCoverage.
  ///
  /// In en, this message translates to:
  /// **'Covers {from} – {to}'**
  String repCoverage(String from, String to);

  /// No description provided for @repCreated.
  ///
  /// In en, this message translates to:
  /// **'Created on {date}'**
  String repCreated(String date);

  /// No description provided for @repFor.
  ///
  /// In en, this message translates to:
  /// **'For {name}'**
  String repFor(String name);

  /// No description provided for @repTimesDays.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 time · cycle day {from}} other{{count} times · cycle days {from}–{to}}}'**
  String repTimesDays(int count, int from, int to);

  /// No description provided for @insCycleSetting.
  ///
  /// In en, this message translates to:
  /// **'Cycle length (setting)'**
  String get insCycleSetting;

  /// No description provided for @iv3Typical.
  ///
  /// In en, this message translates to:
  /// **'Your typical cycle'**
  String get iv3Typical;

  /// No description provided for @iv3Cycle.
  ///
  /// In en, this message translates to:
  /// **'Cycle'**
  String get iv3Cycle;

  /// No description provided for @iv3Period.
  ///
  /// In en, this message translates to:
  /// **'Period'**
  String get iv3Period;

  /// No description provided for @iv3Variation.
  ///
  /// In en, this message translates to:
  /// **'Variation'**
  String get iv3Variation;

  /// No description provided for @iv3Glance.
  ///
  /// In en, this message translates to:
  /// **'Your cycle at a glance'**
  String get iv3Glance;

  /// No description provided for @iv3GlanceNote.
  ///
  /// In en, this message translates to:
  /// **'From your average cycle. Fertile days and ovulation are estimates.'**
  String get iv3GlanceNote;

  /// No description provided for @iv3ByPhase.
  ///
  /// In en, this message translates to:
  /// **'How you feel across your cycle'**
  String get iv3ByPhase;

  /// No description provided for @iv3ByPhaseSub.
  ///
  /// In en, this message translates to:
  /// **'Your most logged mood and symptom in each phase, from your own logs.'**
  String get iv3ByPhaseSub;

  /// No description provided for @iv3ByPhaseEmpty.
  ///
  /// In en, this message translates to:
  /// **'Log your mood or symptoms on a few days in each phase to see your own pattern here.'**
  String get iv3ByPhaseEmpty;

  /// No description provided for @iv3NothingYet.
  ///
  /// In en, this message translates to:
  /// **'Nothing logged yet'**
  String get iv3NothingYet;

  /// No description provided for @iv3AskPattern.
  ///
  /// In en, this message translates to:
  /// **'Ask Petaly about my pattern'**
  String get iv3AskPattern;

  /// No description provided for @iv3AskPatternQ.
  ///
  /// In en, this message translates to:
  /// **'Why do I feel different in each phase of my cycle?'**
  String get iv3AskPatternQ;

  /// No description provided for @iv3MostLogged.
  ///
  /// In en, this message translates to:
  /// **'Most logged'**
  String get iv3MostLogged;

  /// No description provided for @iv3Symptoms.
  ///
  /// In en, this message translates to:
  /// **'Symptoms'**
  String get iv3Symptoms;

  /// No description provided for @iv3Moods.
  ///
  /// In en, this message translates to:
  /// **'Moods'**
  String get iv3Moods;

  /// No description provided for @iv3More.
  ///
  /// In en, this message translates to:
  /// **'Go further'**
  String get iv3More;

  /// No description provided for @iv3TodayPin.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get iv3TodayPin;

  /// No description provided for @iv3DaysUnit.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{day} other{days}}'**
  String iv3DaysUnit(int count);

  /// No description provided for @iv4Unlock.
  ///
  /// In en, this message translates to:
  /// **'See with Premium'**
  String get iv4Unlock;

  /// No description provided for @iv4MoodTitle.
  ///
  /// In en, this message translates to:
  /// **'Mood over time'**
  String get iv4MoodTitle;

  /// No description provided for @iv4Last30.
  ///
  /// In en, this message translates to:
  /// **'Last 30 days'**
  String get iv4Last30;

  /// No description provided for @iv4MoodEmpty.
  ///
  /// In en, this message translates to:
  /// **'Log your mood on a few days to see your curve here.'**
  String get iv4MoodEmpty;

  /// No description provided for @iv4FeelTitle.
  ///
  /// In en, this message translates to:
  /// **'When your feelings show up'**
  String get iv4FeelTitle;

  /// No description provided for @iv4FeelSub.
  ///
  /// In en, this message translates to:
  /// **'How often you logged each one on each day of your cycle.'**
  String get iv4FeelSub;

  /// No description provided for @iv4Often.
  ///
  /// In en, this message translates to:
  /// **'Often'**
  String get iv4Often;

  /// No description provided for @iv4Rarely.
  ///
  /// In en, this message translates to:
  /// **'Rarely'**
  String get iv4Rarely;

  /// No description provided for @iv4FeelEmpty.
  ///
  /// In en, this message translates to:
  /// **'Log moods or symptoms through a cycle to see this chart.'**
  String get iv4FeelEmpty;

  /// No description provided for @iv4TimeTitle.
  ///
  /// In en, this message translates to:
  /// **'Your symptoms, cycle by cycle'**
  String get iv4TimeTitle;

  /// No description provided for @iv4TimeSub.
  ///
  /// In en, this message translates to:
  /// **'Each mark is a day you logged it, over your last cycles.'**
  String get iv4TimeSub;

  /// No description provided for @iv4TimeEmpty.
  ///
  /// In en, this message translates to:
  /// **'Log symptoms through a cycle to see this chart.'**
  String get iv4TimeEmpty;

  /// No description provided for @iv4CycleDay.
  ///
  /// In en, this message translates to:
  /// **'Cycle day'**
  String get iv4CycleDay;

  /// No description provided for @iv4Now.
  ///
  /// In en, this message translates to:
  /// **'Now'**
  String get iv4Now;

  /// No description provided for @iv4Logs.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 log} other{{count} logs}}'**
  String iv4Logs(int count);

  /// No description provided for @lblMoodCalm.
  ///
  /// In en, this message translates to:
  /// **'Calm'**
  String get lblMoodCalm;

  /// No description provided for @lblMoodHappy.
  ///
  /// In en, this message translates to:
  /// **'Happy'**
  String get lblMoodHappy;

  /// No description provided for @lblMoodEnergetic.
  ///
  /// In en, this message translates to:
  /// **'Energetic'**
  String get lblMoodEnergetic;

  /// No description provided for @lblMoodLow.
  ///
  /// In en, this message translates to:
  /// **'Low'**
  String get lblMoodLow;

  /// No description provided for @lblMoodIrritable.
  ///
  /// In en, this message translates to:
  /// **'Irritable'**
  String get lblMoodIrritable;

  /// No description provided for @lblMoodAnxious.
  ///
  /// In en, this message translates to:
  /// **'Anxious'**
  String get lblMoodAnxious;

  /// No description provided for @lblMoodSensitive.
  ///
  /// In en, this message translates to:
  /// **'Sensitive'**
  String get lblMoodSensitive;

  /// No description provided for @lblMoodSwings.
  ///
  /// In en, this message translates to:
  /// **'Mood swings'**
  String get lblMoodSwings;

  /// No description provided for @lblSymNone.
  ///
  /// In en, this message translates to:
  /// **'Everything is fine'**
  String get lblSymNone;

  /// No description provided for @lblSymCramps.
  ///
  /// In en, this message translates to:
  /// **'Cramps'**
  String get lblSymCramps;

  /// No description provided for @lblSymHeadache.
  ///
  /// In en, this message translates to:
  /// **'Headache'**
  String get lblSymHeadache;

  /// No description provided for @lblSymBloating.
  ///
  /// In en, this message translates to:
  /// **'Bloating'**
  String get lblSymBloating;

  /// No description provided for @lblSymFatigue.
  ///
  /// In en, this message translates to:
  /// **'Fatigue'**
  String get lblSymFatigue;

  /// No description provided for @lblSymAcne.
  ///
  /// In en, this message translates to:
  /// **'Acne'**
  String get lblSymAcne;

  /// No description provided for @lblSymBackPain.
  ///
  /// In en, this message translates to:
  /// **'Back pain'**
  String get lblSymBackPain;

  /// No description provided for @lblSymNausea.
  ///
  /// In en, this message translates to:
  /// **'Nausea'**
  String get lblSymNausea;

  /// No description provided for @lblSymCravings.
  ///
  /// In en, this message translates to:
  /// **'Cravings'**
  String get lblSymCravings;

  /// No description provided for @lblSymTenderBreasts.
  ///
  /// In en, this message translates to:
  /// **'Tender breasts'**
  String get lblSymTenderBreasts;

  /// No description provided for @lblSymAbdominalPain.
  ///
  /// In en, this message translates to:
  /// **'Abdominal pain'**
  String get lblSymAbdominalPain;

  /// No description provided for @lblSymInsomnia.
  ///
  /// In en, this message translates to:
  /// **'Insomnia'**
  String get lblSymInsomnia;

  /// No description provided for @lblSymDizziness.
  ///
  /// In en, this message translates to:
  /// **'Dizziness'**
  String get lblSymDizziness;

  /// No description provided for @lblSymDiarrhea.
  ///
  /// In en, this message translates to:
  /// **'Diarrhea'**
  String get lblSymDiarrhea;

  /// No description provided for @lblSymConstipation.
  ///
  /// In en, this message translates to:
  /// **'Constipation'**
  String get lblSymConstipation;

  /// No description provided for @lblSymJointPain.
  ///
  /// In en, this message translates to:
  /// **'Joint pain'**
  String get lblSymJointPain;

  /// No description provided for @lblFlowNone.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get lblFlowNone;

  /// No description provided for @lblFlowLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get lblFlowLight;

  /// No description provided for @lblFlowMedium.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get lblFlowMedium;

  /// No description provided for @lblFlowHeavy.
  ///
  /// In en, this message translates to:
  /// **'Heavy'**
  String get lblFlowHeavy;

  /// No description provided for @lblDisNone.
  ///
  /// In en, this message translates to:
  /// **'No discharge'**
  String get lblDisNone;

  /// No description provided for @lblDisCreamy.
  ///
  /// In en, this message translates to:
  /// **'Creamy'**
  String get lblDisCreamy;

  /// No description provided for @lblDisWatery.
  ///
  /// In en, this message translates to:
  /// **'Watery'**
  String get lblDisWatery;

  /// No description provided for @lblDisSticky.
  ///
  /// In en, this message translates to:
  /// **'Sticky'**
  String get lblDisSticky;

  /// No description provided for @lblDisEggWhite.
  ///
  /// In en, this message translates to:
  /// **'Egg white'**
  String get lblDisEggWhite;

  /// No description provided for @lblDisSpotting.
  ///
  /// In en, this message translates to:
  /// **'Spotting'**
  String get lblDisSpotting;

  /// No description provided for @lblDisUnusual.
  ///
  /// In en, this message translates to:
  /// **'Unusual'**
  String get lblDisUnusual;

  /// No description provided for @lblSexNone.
  ///
  /// In en, this message translates to:
  /// **'Didn’t have sex'**
  String get lblSexNone;

  /// No description provided for @lblSexProtected.
  ///
  /// In en, this message translates to:
  /// **'Protected sex'**
  String get lblSexProtected;

  /// No description provided for @lblSexUnprotected.
  ///
  /// In en, this message translates to:
  /// **'Unprotected sex'**
  String get lblSexUnprotected;

  /// No description provided for @lblSexMasturbation.
  ///
  /// In en, this message translates to:
  /// **'Masturbation'**
  String get lblSexMasturbation;

  /// No description provided for @lblSexHighDrive.
  ///
  /// In en, this message translates to:
  /// **'High sex drive'**
  String get lblSexHighDrive;

  /// No description provided for @lblSexNeutralDrive.
  ///
  /// In en, this message translates to:
  /// **'Neutral sex drive'**
  String get lblSexNeutralDrive;

  /// No description provided for @lblSexLowDrive.
  ///
  /// In en, this message translates to:
  /// **'Low sex drive'**
  String get lblSexLowDrive;

  /// No description provided for @lblActNone.
  ///
  /// In en, this message translates to:
  /// **'Didn’t exercise'**
  String get lblActNone;

  /// No description provided for @lblActWalking.
  ///
  /// In en, this message translates to:
  /// **'Walking'**
  String get lblActWalking;

  /// No description provided for @lblActYoga.
  ///
  /// In en, this message translates to:
  /// **'Yoga'**
  String get lblActYoga;

  /// No description provided for @lblActGym.
  ///
  /// In en, this message translates to:
  /// **'Gym'**
  String get lblActGym;

  /// No description provided for @lblActRunning.
  ///
  /// In en, this message translates to:
  /// **'Running'**
  String get lblActRunning;

  /// No description provided for @lblActCycling.
  ///
  /// In en, this message translates to:
  /// **'Cycling'**
  String get lblActCycling;

  /// No description provided for @lblActSwimming.
  ///
  /// In en, this message translates to:
  /// **'Swimming'**
  String get lblActSwimming;

  /// No description provided for @lblActDancing.
  ///
  /// In en, this message translates to:
  /// **'Dancing'**
  String get lblActDancing;

  /// No description provided for @lblActTeamSports.
  ///
  /// In en, this message translates to:
  /// **'Team sports'**
  String get lblActTeamSports;

  /// No description provided for @lblPillOnTime.
  ///
  /// In en, this message translates to:
  /// **'Taken on time'**
  String get lblPillOnTime;

  /// No description provided for @lblPillLate.
  ///
  /// In en, this message translates to:
  /// **'Taken late'**
  String get lblPillLate;

  /// No description provided for @lblPillMissed.
  ///
  /// In en, this message translates to:
  /// **'Missed'**
  String get lblPillMissed;

  /// No description provided for @lblTestPositive.
  ///
  /// In en, this message translates to:
  /// **'Positive'**
  String get lblTestPositive;

  /// No description provided for @lblTestNegative.
  ///
  /// In en, this message translates to:
  /// **'Negative'**
  String get lblTestNegative;

  /// No description provided for @lblTestUnclear.
  ///
  /// In en, this message translates to:
  /// **'Unclear'**
  String get lblTestUnclear;

  /// No description provided for @lblTestFaintLine.
  ///
  /// In en, this message translates to:
  /// **'Faint line'**
  String get lblTestFaintLine;

  /// No description provided for @lblGoalTrack.
  ///
  /// In en, this message translates to:
  /// **'Track my cycle'**
  String get lblGoalTrack;

  /// No description provided for @lblGoalBody.
  ///
  /// In en, this message translates to:
  /// **'Understand my energy'**
  String get lblGoalBody;

  /// No description provided for @lblGoalTrying.
  ///
  /// In en, this message translates to:
  /// **'Trying to conceive'**
  String get lblGoalTrying;

  /// No description provided for @lblGoalPregnancy.
  ///
  /// In en, this message translates to:
  /// **'Follow my pregnancy'**
  String get lblGoalPregnancy;

  /// No description provided for @lblHealthTrack.
  ///
  /// In en, this message translates to:
  /// **'Track my cycle'**
  String get lblHealthTrack;

  /// No description provided for @lblHealthSymptoms.
  ///
  /// In en, this message translates to:
  /// **'Understand my symptoms'**
  String get lblHealthSymptoms;

  /// No description provided for @lblHealthLearn.
  ///
  /// In en, this message translates to:
  /// **'Learn about my health'**
  String get lblHealthLearn;

  /// No description provided for @lblHealthPregnancy.
  ///
  /// In en, this message translates to:
  /// **'Pregnancy planning'**
  String get lblHealthPregnancy;

  /// No description provided for @lblFocusCycle.
  ///
  /// In en, this message translates to:
  /// **'Cycle Tracking'**
  String get lblFocusCycle;

  /// No description provided for @lblFocusSymptoms.
  ///
  /// In en, this message translates to:
  /// **'Symptom Insights'**
  String get lblFocusSymptoms;

  /// No description provided for @lblFocusPregnancy.
  ///
  /// In en, this message translates to:
  /// **'Pregnancy Journey'**
  String get lblFocusPregnancy;

  /// No description provided for @lblPatternRegular.
  ///
  /// In en, this message translates to:
  /// **'Regular'**
  String get lblPatternRegular;

  /// No description provided for @lblPatternIrregular.
  ///
  /// In en, this message translates to:
  /// **'Irregular'**
  String get lblPatternIrregular;

  /// No description provided for @lblPatternNone.
  ///
  /// In en, this message translates to:
  /// **'No periods right now'**
  String get lblPatternNone;

  /// No description provided for @logCatOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get logCatOther;

  /// No description provided for @lblOthStress.
  ///
  /// In en, this message translates to:
  /// **'Stress'**
  String get lblOthStress;

  /// No description provided for @lblOthTravel.
  ///
  /// In en, this message translates to:
  /// **'Travel'**
  String get lblOthTravel;

  /// No description provided for @lblOthMeditation.
  ///
  /// In en, this message translates to:
  /// **'Meditation'**
  String get lblOthMeditation;

  /// No description provided for @lblOthJournaling.
  ///
  /// In en, this message translates to:
  /// **'Journaling'**
  String get lblOthJournaling;

  /// No description provided for @lblOthPelvic.
  ///
  /// In en, this message translates to:
  /// **'Pelvic floor exercises'**
  String get lblOthPelvic;

  /// No description provided for @lblOthBreathing.
  ///
  /// In en, this message translates to:
  /// **'Breathing exercises'**
  String get lblOthBreathing;

  /// No description provided for @lblOthIllness.
  ///
  /// In en, this message translates to:
  /// **'Illness or injury'**
  String get lblOthIllness;

  /// No description provided for @lblOthAlcohol.
  ///
  /// In en, this message translates to:
  /// **'Alcohol'**
  String get lblOthAlcohol;

  /// No description provided for @lblOthPoorSleep.
  ///
  /// In en, this message translates to:
  /// **'Poor sleep'**
  String get lblOthPoorSleep;

  /// No description provided for @logKwOther.
  ///
  /// In en, this message translates to:
  /// **'lifestyle habits'**
  String get logKwOther;

  /// No description provided for @logViewChart.
  ///
  /// In en, this message translates to:
  /// **'View chart'**
  String get logViewChart;

  /// No description provided for @chartLast90.
  ///
  /// In en, this message translates to:
  /// **'Last 90 days'**
  String get chartLast90;

  /// No description provided for @chartEmpty.
  ///
  /// In en, this message translates to:
  /// **'Log at least 2 days to see your chart.'**
  String get chartEmpty;

  /// No description provided for @chartTempNote.
  ///
  /// In en, this message translates to:
  /// **'After ovulation, temperature often rises by about 0.2–0.5 °C and stays up until the next period. Measure at the same time each morning, before getting up. This is not a form of contraception.'**
  String get chartTempNote;

  /// No description provided for @chartWeightNote.
  ///
  /// In en, this message translates to:
  /// **'Weight can go up a little before and during your period, mostly from water. Look at the trend, not one day.'**
  String get chartWeightNote;

  /// No description provided for @chartPeriodBand.
  ///
  /// In en, this message translates to:
  /// **'Period days'**
  String get chartPeriodBand;

  /// No description provided for @patTitle.
  ///
  /// In en, this message translates to:
  /// **'My symptom patterns'**
  String get patTitle;

  /// No description provided for @patCurrent.
  ///
  /// In en, this message translates to:
  /// **'Current'**
  String get patCurrent;

  /// No description provided for @patLegPeriod.
  ///
  /// In en, this message translates to:
  /// **'Period'**
  String get patLegPeriod;

  /// No description provided for @patLegFertile.
  ///
  /// In en, this message translates to:
  /// **'Fertile days'**
  String get patLegFertile;

  /// No description provided for @patLegLogged.
  ///
  /// In en, this message translates to:
  /// **'Logged'**
  String get patLegLogged;

  /// No description provided for @patAsk.
  ///
  /// In en, this message translates to:
  /// **'Ask Petaly about this'**
  String get patAsk;

  /// No description provided for @patEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Track your symptoms to:'**
  String get patEmptyTitle;

  /// No description provided for @patEmpty1.
  ///
  /// In en, this message translates to:
  /// **'See them across your cycles'**
  String get patEmpty1;

  /// No description provided for @patEmpty2.
  ///
  /// In en, this message translates to:
  /// **'Spot when they come back'**
  String get patEmpty2;

  /// No description provided for @patEmpty3.
  ///
  /// In en, this message translates to:
  /// **'Understand them with Petaly'**
  String get patEmpty3;

  /// No description provided for @patPeriod.
  ///
  /// In en, this message translates to:
  /// **'{total, plural, other{You logged it during your period in {count} of your last {total} cycles.}}'**
  String patPeriod(int count, int total);

  /// No description provided for @patAfter.
  ///
  /// In en, this message translates to:
  /// **'{total, plural, other{You logged it in the days after your period in {count} of your last {total} cycles.}}'**
  String patAfter(int count, int total);

  /// No description provided for @patFertile.
  ///
  /// In en, this message translates to:
  /// **'{total, plural, other{You logged it around your fertile window in {count} of your last {total} cycles.}}'**
  String patFertile(int count, int total);

  /// No description provided for @patBefore.
  ///
  /// In en, this message translates to:
  /// **'{total, plural, other{You logged it between your fertile window and your next period in {count} of your last {total} cycles.}}'**
  String patBefore(int count, int total);

  /// No description provided for @patNotYet.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Logged once so far. Log it in 2 cycles to spot a pattern.} other{Logged {count} times so far. Log it in 2 cycles to spot a pattern.}}'**
  String patNotYet(int count);

  /// No description provided for @patQuestion.
  ///
  /// In en, this message translates to:
  /// **'I often log {symptom} at the same time in my cycle. Why might that be, and what can help?'**
  String patQuestion(String symptom);

  /// No description provided for @patPage.
  ///
  /// In en, this message translates to:
  /// **'{index} of {total}'**
  String patPage(int index, int total);

  /// No description provided for @msgFromLuma.
  ///
  /// In en, this message translates to:
  /// **'From Petaly'**
  String get msgFromLuma;

  /// No description provided for @msgEmpty.
  ///
  /// In en, this message translates to:
  /// **'Petaly will write to you here as your cycle moves on and when you log symptoms.'**
  String get msgEmpty;

  /// No description provided for @msgToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get msgToday;

  /// No description provided for @msgYesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get msgYesterday;

  /// No description provided for @msgUnread.
  ///
  /// In en, this message translates to:
  /// **'Unread'**
  String get msgUnread;

  /// No description provided for @msgThPeriod.
  ///
  /// In en, this message translates to:
  /// **'Your period is here'**
  String get msgThPeriod;

  /// No description provided for @msgThFollicular.
  ///
  /// In en, this message translates to:
  /// **'Energy coming back'**
  String get msgThFollicular;

  /// No description provided for @msgThFertile.
  ///
  /// In en, this message translates to:
  /// **'It’s your fertile window'**
  String get msgThFertile;

  /// No description provided for @msgThOvulation.
  ///
  /// In en, this message translates to:
  /// **'It’s ovulation time'**
  String get msgThOvulation;

  /// No description provided for @msgThLuteal.
  ///
  /// In en, this message translates to:
  /// **'Your luteal phase'**
  String get msgThLuteal;

  /// No description provided for @msgSymAsk.
  ///
  /// In en, this message translates to:
  /// **'How strong is it today?'**
  String get msgSymAsk;

  /// No description provided for @msgMild.
  ///
  /// In en, this message translates to:
  /// **'Mild'**
  String get msgMild;

  /// No description provided for @msgStrong.
  ///
  /// In en, this message translates to:
  /// **'Strong'**
  String get msgStrong;

  /// No description provided for @msgSevere.
  ///
  /// In en, this message translates to:
  /// **'Very strong'**
  String get msgSevere;

  /// No description provided for @msgRespMild.
  ///
  /// In en, this message translates to:
  /// **'Good to hear it’s mild. Here’s something that often helps:'**
  String get msgRespMild;

  /// No description provided for @msgRespStrong.
  ///
  /// In en, this message translates to:
  /// **'Sorry it’s strong today. Rest if you can. A pharmacist can advise on pain relief that suits you. This often helps too:'**
  String get msgRespStrong;

  /// No description provided for @msgRespSevere.
  ///
  /// In en, this message translates to:
  /// **'If it’s very strong, sudden, or not like your usual, please contact a doctor. Get urgent help for severe pain with fever, fainting, or very heavy bleeding.'**
  String get msgRespSevere;

  /// No description provided for @msgSymPreview.
  ///
  /// In en, this message translates to:
  /// **'A quick check-in, and a few things that can help.'**
  String get msgSymPreview;

  /// No description provided for @msgAskMore.
  ///
  /// In en, this message translates to:
  /// **'Ask Petaly more'**
  String get msgAskMore;

  /// No description provided for @msgThanks.
  ///
  /// In en, this message translates to:
  /// **'Thanks'**
  String get msgThanks;

  /// No description provided for @msgTyping.
  ///
  /// In en, this message translates to:
  /// **'Petaly is typing…'**
  String get msgTyping;

  /// No description provided for @msgTipCramps.
  ///
  /// In en, this message translates to:
  /// **'Warmth on your lower belly, gentle stretching or a short walk can ease cramps.'**
  String get msgTipCramps;

  /// No description provided for @msgTipHeadache.
  ///
  /// In en, this message translates to:
  /// **'Drink water, rest in a quiet, dim room, and try to keep regular meals and sleep.'**
  String get msgTipHeadache;

  /// No description provided for @msgTipBloating.
  ///
  /// In en, this message translates to:
  /// **'Less salt, small meals, plenty of water and a gentle walk often help with bloating.'**
  String get msgTipBloating;

  /// No description provided for @msgTipFatigue.
  ///
  /// In en, this message translates to:
  /// **'Go to bed a little earlier, eat iron-rich foods like lentils or spinach, and get some daylight.'**
  String get msgTipFatigue;

  /// No description provided for @msgTipAcne.
  ///
  /// In en, this message translates to:
  /// **'Wash gently twice a day, avoid picking, and choose non-comedogenic products.'**
  String get msgTipAcne;

  /// No description provided for @msgTipBackPain.
  ///
  /// In en, this message translates to:
  /// **'Warmth, gentle stretches and changing position often can ease back pain.'**
  String get msgTipBackPain;

  /// No description provided for @msgTipNausea.
  ///
  /// In en, this message translates to:
  /// **'Small, frequent meals, ginger and fresh air can help. Get medical help if you can’t keep fluids down.'**
  String get msgTipNausea;

  /// No description provided for @msgTipCravings.
  ///
  /// In en, this message translates to:
  /// **'Regular meals with protein and fibre keep your energy steadier; a small treat is fine too.'**
  String get msgTipCravings;

  /// No description provided for @msgSymTitle.
  ///
  /// In en, this message translates to:
  /// **'{symptom}: a quick check-in'**
  String msgSymTitle(String symptom);

  /// No description provided for @msgSymIntro.
  ///
  /// In en, this message translates to:
  /// **'Hi! You logged {symptom}. Let’s look at it together.'**
  String msgSymIntro(String symptom);

  /// No description provided for @ncTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get ncTitle;

  /// No description provided for @ncNew.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get ncNew;

  /// No description provided for @ncEarlier.
  ///
  /// In en, this message translates to:
  /// **'Earlier'**
  String get ncEarlier;

  /// No description provided for @ncUpcoming.
  ///
  /// In en, this message translates to:
  /// **'Coming up'**
  String get ncUpcoming;

  /// No description provided for @ncEmpty.
  ///
  /// In en, this message translates to:
  /// **'You’re all caught up.'**
  String get ncEmpty;

  /// No description provided for @ncReminderSettings.
  ///
  /// In en, this message translates to:
  /// **'Reminder settings'**
  String get ncReminderSettings;

  /// No description provided for @ncNoUpcoming.
  ///
  /// In en, this message translates to:
  /// **'Turn on reminders to plan check-ins and cycle alerts.'**
  String get ncNoUpcoming;

  /// No description provided for @ncNextPeriod.
  ///
  /// In en, this message translates to:
  /// **'Next period (estimate): {date}'**
  String ncNextPeriod(String date);

  /// No description provided for @ncNextFertile.
  ///
  /// In en, this message translates to:
  /// **'Fertile window from {date} (estimate)'**
  String ncNextFertile(String date);

  /// No description provided for @ncDailyAt.
  ///
  /// In en, this message translates to:
  /// **'Daily check-in reminder at {time}'**
  String ncDailyAt(String time);

  /// No description provided for @ncPillAt.
  ///
  /// In en, this message translates to:
  /// **'Pill reminder at {time}'**
  String ncPillAt(String time);

  /// No description provided for @ncBellNew.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Notifications} =1{Notifications, 1 new} other{Notifications, {count} new}}'**
  String ncBellNew(int count);

  /// No description provided for @onbGetStarted.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get onbGetStarted;

  /// No description provided for @onbIAgree.
  ///
  /// In en, this message translates to:
  /// **'I agree'**
  String get onbIAgree;

  /// No description provided for @onbGoToDashboard.
  ///
  /// In en, this message translates to:
  /// **'Go to My Dashboard'**
  String get onbGoToDashboard;

  /// No description provided for @onbSkipDontRemember.
  ///
  /// In en, this message translates to:
  /// **'I don\'t remember'**
  String get onbSkipDontRemember;

  /// No description provided for @onbSkipNotSure.
  ///
  /// In en, this message translates to:
  /// **'I\'m not sure'**
  String get onbSkipNotSure;

  /// No description provided for @onbSkipFeelGood.
  ///
  /// In en, this message translates to:
  /// **'I feel good today'**
  String get onbSkipFeelGood;

  /// No description provided for @onbSaveError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save your answers. Try again.'**
  String get onbSaveError;

  /// No description provided for @onbWelcomeTagline.
  ///
  /// In en, this message translates to:
  /// **'Know your body.\nLove your journey.'**
  String get onbWelcomeTagline;

  /// No description provided for @onbWelcomeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Track your cycle, understand\nyour health, and feel your best.'**
  String get onbWelcomeSubtitle;

  /// No description provided for @onbPrivacyTitle.
  ///
  /// In en, this message translates to:
  /// **'Your body.\nYour data.'**
  String get onbPrivacyTitle;

  /// No description provided for @onbPrivacySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Petaly is private by design.'**
  String get onbPrivacySubtitle;

  /// No description provided for @onbPrivacyFactPhone.
  ///
  /// In en, this message translates to:
  /// **'Your entries are saved on this phone.'**
  String get onbPrivacyFactPhone;

  /// No description provided for @onbPrivacyFactShare.
  ///
  /// In en, this message translates to:
  /// **'Nothing is shared unless you ask the assistant, and we ask you first.'**
  String get onbPrivacyFactShare;

  /// No description provided for @onbPrivacyFactDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete everything anytime in Settings.'**
  String get onbPrivacyFactDelete;

  /// No description provided for @onbPrivacyData.
  ///
  /// In en, this message translates to:
  /// **'I agree that Petaly processes my health data (periods, symptoms and notes) to run the app for me.'**
  String get onbPrivacyData;

  /// No description provided for @onbPrivacyEstimates.
  ///
  /// In en, this message translates to:
  /// **'I understand that predictions are estimates, not medical advice or a method of contraception.'**
  String get onbPrivacyEstimates;

  /// No description provided for @onbAcceptAll.
  ///
  /// In en, this message translates to:
  /// **'Accept all'**
  String get onbAcceptAll;

  /// No description provided for @onbNameTitle.
  ///
  /// In en, this message translates to:
  /// **'What should we\ncall you?'**
  String get onbNameTitle;

  /// No description provided for @onbNameSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Optional. Your name stays inside the app.'**
  String get onbNameSubtitle;

  /// No description provided for @onbNameHint.
  ///
  /// In en, this message translates to:
  /// **'First name or nickname'**
  String get onbNameHint;

  /// No description provided for @onbGreet.
  ///
  /// In en, this message translates to:
  /// **'Nice to meet you,\n{name}!'**
  String onbGreet(String name);

  /// No description provided for @onbFocusTitle.
  ///
  /// In en, this message translates to:
  /// **'What would you\nlike to focus on?'**
  String get onbFocusTitle;

  /// No description provided for @onbFocusSubtitle.
  ///
  /// In en, this message translates to:
  /// **'You can always change this later.'**
  String get onbFocusSubtitle;

  /// No description provided for @onbFocusCycle.
  ///
  /// In en, this message translates to:
  /// **'Cycle\nTracking'**
  String get onbFocusCycle;

  /// No description provided for @onbFocusSymptoms.
  ///
  /// In en, this message translates to:
  /// **'Symptom\nInsights'**
  String get onbFocusSymptoms;

  /// No description provided for @onbFocusPregnancy.
  ///
  /// In en, this message translates to:
  /// **'Pregnancy\nJourney'**
  String get onbFocusPregnancy;

  /// No description provided for @onbGoalsTitle.
  ///
  /// In en, this message translates to:
  /// **'What are your\nhealth goals?'**
  String get onbGoalsTitle;

  /// No description provided for @onbGoalsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose what matters to you.'**
  String get onbGoalsSubtitle;

  /// No description provided for @onbGoalTrack.
  ///
  /// In en, this message translates to:
  /// **'Track my\ncycle'**
  String get onbGoalTrack;

  /// No description provided for @onbGoalSymptoms.
  ///
  /// In en, this message translates to:
  /// **'Understand\nmy symptoms'**
  String get onbGoalSymptoms;

  /// No description provided for @onbGoalLearn.
  ///
  /// In en, this message translates to:
  /// **'Learn about\nmy health'**
  String get onbGoalLearn;

  /// No description provided for @onbGoalPregnancy.
  ///
  /// In en, this message translates to:
  /// **'Pregnancy\nplanning'**
  String get onbGoalPregnancy;

  /// No description provided for @onbFeelingTitle.
  ///
  /// In en, this message translates to:
  /// **'How do you feel\nabout trying?'**
  String get onbFeelingTitle;

  /// No description provided for @onbFeelingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Any answer is okay. It helps us\nchoose the right tone.'**
  String get onbFeelingSubtitle;

  /// No description provided for @onbFeelingExcited.
  ///
  /// In en, this message translates to:
  /// **'Excited'**
  String get onbFeelingExcited;

  /// No description provided for @onbFeelingExcitedDetail.
  ///
  /// In en, this message translates to:
  /// **'Lovely. We will show your fertile window estimates and explain each phase as you go.'**
  String get onbFeelingExcitedDetail;

  /// No description provided for @onbFeelingUnsure.
  ///
  /// In en, this message translates to:
  /// **'A little unsure'**
  String get onbFeelingUnsure;

  /// No description provided for @onbFeelingUnsureDetail.
  ///
  /// In en, this message translates to:
  /// **'That is very common. We will keep things simple and explain what each day of your cycle means.'**
  String get onbFeelingUnsureDetail;

  /// No description provided for @onbFeelingWorried.
  ///
  /// In en, this message translates to:
  /// **'Worried or stressed'**
  String get onbFeelingWorried;

  /// No description provided for @onbFeelingWorriedDetail.
  ///
  /// In en, this message translates to:
  /// **'You are not alone. Stress is common when trying. Petaly keeps the focus on calm, clear information.'**
  String get onbFeelingWorriedDetail;

  /// No description provided for @onbFeelingMixed.
  ///
  /// In en, this message translates to:
  /// **'A mix of feelings'**
  String get onbFeelingMixed;

  /// No description provided for @onbFeelingMixedDetail.
  ///
  /// In en, this message translates to:
  /// **'All of it is valid. You can log how you feel each day and see how it changes with your cycle.'**
  String get onbFeelingMixedDetail;

  /// No description provided for @onbTimingTitle.
  ///
  /// In en, this message translates to:
  /// **'When would you\nlike to conceive?'**
  String get onbTimingTitle;

  /// No description provided for @onbTimingAsap.
  ///
  /// In en, this message translates to:
  /// **'As soon as possible'**
  String get onbTimingAsap;

  /// No description provided for @onbTimingNoRush.
  ///
  /// In en, this message translates to:
  /// **'No rush, just learning'**
  String get onbTimingNoRush;

  /// No description provided for @onbDurationTitle.
  ///
  /// In en, this message translates to:
  /// **'How long have\nyou been trying?'**
  String get onbDurationTitle;

  /// No description provided for @onbDurationStarting.
  ///
  /// In en, this message translates to:
  /// **'Just starting'**
  String get onbDurationStarting;

  /// No description provided for @onbDurationUnder3.
  ///
  /// In en, this message translates to:
  /// **'Under 3 months'**
  String get onbDurationUnder3;

  /// No description provided for @onbDuration3to6.
  ///
  /// In en, this message translates to:
  /// **'3 to 6 months'**
  String get onbDuration3to6;

  /// No description provided for @onbDuration6to12.
  ///
  /// In en, this message translates to:
  /// **'6 to 12 months'**
  String get onbDuration6to12;

  /// No description provided for @onbDurationOverYear.
  ///
  /// In en, this message translates to:
  /// **'Over a year'**
  String get onbDurationOverYear;

  /// No description provided for @onbDueTitle.
  ///
  /// In en, this message translates to:
  /// **'When is your\ndue date?'**
  String get onbDueTitle;

  /// No description provided for @onbDueSubtitle.
  ///
  /// In en, this message translates to:
  /// **'The date your doctor or midwife\ngave you.'**
  String get onbDueSubtitle;

  /// No description provided for @onbDuePlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Choose your due date'**
  String get onbDuePlaceholder;

  /// No description provided for @onbDueSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Your due date'**
  String get onbDueSheetTitle;

  /// No description provided for @onbRegularTitle.
  ///
  /// In en, this message translates to:
  /// **'Is your cycle\nregular?'**
  String get onbRegularTitle;

  /// No description provided for @onbRegularSubtitle.
  ///
  /// In en, this message translates to:
  /// **'This changes how much we\ntrust the estimates.'**
  String get onbRegularSubtitle;

  /// No description provided for @onbRegularRegularHint.
  ///
  /// In en, this message translates to:
  /// **'About the same length each time'**
  String get onbRegularRegularHint;

  /// No description provided for @onbRegularRegularDetail.
  ///
  /// In en, this message translates to:
  /// **'Great. We can estimate your next period from your cycle length, and the estimate improves as you log.'**
  String get onbRegularRegularDetail;

  /// No description provided for @onbRegularIrregularHint.
  ///
  /// In en, this message translates to:
  /// **'The length changes by more than a few days'**
  String get onbRegularIrregularHint;

  /// No description provided for @onbRegularIrregularDetail.
  ///
  /// In en, this message translates to:
  /// **'We will hold back on predictions at first and learn your rhythm from the periods you log.'**
  String get onbRegularIrregularDetail;

  /// No description provided for @onbRegularNoneHint.
  ///
  /// In en, this message translates to:
  /// **'For example after giving birth, or on some medicines'**
  String get onbRegularNoneHint;

  /// No description provided for @onbRegularNoneDetail.
  ///
  /// In en, this message translates to:
  /// **'No problem. You can still log how you feel, and add a period whenever one comes.'**
  String get onbRegularNoneDetail;

  /// No description provided for @onbLastTitle.
  ///
  /// In en, this message translates to:
  /// **'When did your\nlast period start?'**
  String get onbLastTitle;

  /// No description provided for @onbLastSubtitle.
  ///
  /// In en, this message translates to:
  /// **'This helps us predict your next\nperiod accurately.'**
  String get onbLastSubtitle;

  /// No description provided for @onbLastPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Choose a date'**
  String get onbLastPlaceholder;

  /// No description provided for @onbLastSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'First day of your last period'**
  String get onbLastSheetTitle;

  /// No description provided for @onbPeriodLengthTitle.
  ///
  /// In en, this message translates to:
  /// **'How long does\nyour period last?'**
  String get onbPeriodLengthTitle;

  /// No description provided for @onbPeriodLengthSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Count the days with any bleeding.'**
  String get onbPeriodLengthSubtitle;

  /// No description provided for @onbCycleLengthTitle.
  ///
  /// In en, this message translates to:
  /// **'How long is\nyour cycle?'**
  String get onbCycleLengthTitle;

  /// No description provided for @onbCycleLengthSubtitle.
  ///
  /// In en, this message translates to:
  /// **'On average, a cycle lasts\nbetween 21 and 35 days.'**
  String get onbCycleLengthSubtitle;

  /// No description provided for @onbFeelTitle.
  ///
  /// In en, this message translates to:
  /// **'How do you\nfeel today?'**
  String get onbFeelTitle;

  /// No description provided for @onbFeelTitleNamed.
  ///
  /// In en, this message translates to:
  /// **'{name}, how do\nyou feel today?'**
  String onbFeelTitleNamed(String name);

  /// No description provided for @onbFeelSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Pick any. This becomes your first log.'**
  String get onbFeelSubtitle;

  /// No description provided for @onbRemindersTitle.
  ///
  /// In en, this message translates to:
  /// **'Would you like\ngentle reminders?'**
  String get onbRemindersTitle;

  /// No description provided for @onbRemindersSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Stay informed about your cycle\nand daily wellness.'**
  String get onbRemindersSubtitle;

  /// No description provided for @onbRemindersToggle.
  ///
  /// In en, this message translates to:
  /// **'Enable Notifications'**
  String get onbRemindersToggle;

  /// No description provided for @onbRemindersFooter.
  ///
  /// In en, this message translates to:
  /// **'You can change this anytime\nin settings.'**
  String get onbRemindersFooter;

  /// No description provided for @onbAssistantTitle.
  ///
  /// In en, this message translates to:
  /// **'Your health questions,\nanswered with care.'**
  String get onbAssistantTitle;

  /// No description provided for @onbAssistantSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Get personalized insights\nand trusted information.'**
  String get onbAssistantSubtitle;

  /// No description provided for @onbAskTry.
  ///
  /// In en, this message translates to:
  /// **'Try asking:'**
  String get onbAskTry;

  /// No description provided for @onbAskTired.
  ///
  /// In en, this message translates to:
  /// **'“Why am I feeling tired?”'**
  String get onbAskTired;

  /// No description provided for @onbAskNormal.
  ///
  /// In en, this message translates to:
  /// **'“What’s normal during my cycle?”'**
  String get onbAskNormal;

  /// No description provided for @onbAllSetTitle.
  ///
  /// In en, this message translates to:
  /// **'You’re all set!'**
  String get onbAllSetTitle;

  /// No description provided for @onbAllSetBody.
  ///
  /// In en, this message translates to:
  /// **'Welcome to Petaly.\nLet’s take care of your health\ntogether.'**
  String get onbAllSetBody;

  /// No description provided for @onbStepOf.
  ///
  /// In en, this message translates to:
  /// **'Step {step} of {total}'**
  String onbStepOf(int step, int total);

  /// No description provided for @onbFewerDays.
  ///
  /// In en, this message translates to:
  /// **'Fewer days'**
  String get onbFewerDays;

  /// No description provided for @onbMoreDays.
  ///
  /// In en, this message translates to:
  /// **'More days'**
  String get onbMoreDays;

  /// No description provided for @onbDaysUnit.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{day} other{days}}'**
  String onbDaysUnit(int count);

  /// No description provided for @onbDaysCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day} other{{count} days}}'**
  String onbDaysCount(int count);

  /// No description provided for @onbSplashOpening.
  ///
  /// In en, this message translates to:
  /// **'Petaly is opening'**
  String get onbSplashOpening;

  /// No description provided for @onbSplashTagline.
  ///
  /// In en, this message translates to:
  /// **'Your cycle, explained.'**
  String get onbSplashTagline;

  /// No description provided for @onbSplashErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open Petaly'**
  String get onbSplashErrorTitle;

  /// No description provided for @onbSplashErrorBody.
  ///
  /// In en, this message translates to:
  /// **'Your entries are still saved on this phone. Try again, and if it keeps happening, restart your phone.'**
  String get onbSplashErrorBody;

  /// No description provided for @onbSplashTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get onbSplashTryAgain;

  /// No description provided for @pwHeadlineTrial.
  ///
  /// In en, this message translates to:
  /// **'Try Petaly Premium free for {days, plural, =1{1 day} other{{days} days}}'**
  String pwHeadlineTrial(int days);

  /// No description provided for @pwNoPaymentToday.
  ///
  /// In en, this message translates to:
  /// **'No payment due today'**
  String get pwNoPaymentToday;

  /// No description provided for @pwTodayTitle.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get pwTodayTitle;

  /// No description provided for @pwTodayBody.
  ///
  /// In en, this message translates to:
  /// **'Full access to Premium starts, free.'**
  String get pwTodayBody;

  /// No description provided for @pwAnytimeTitle.
  ///
  /// In en, this message translates to:
  /// **'Any time'**
  String get pwAnytimeTitle;

  /// No description provided for @pwAnytimeBody.
  ///
  /// In en, this message translates to:
  /// **'Cancel in your App Store settings. Nothing is charged before the trial ends.'**
  String get pwAnytimeBody;

  /// No description provided for @pwChargeTitle.
  ///
  /// In en, this message translates to:
  /// **'Day {day}'**
  String pwChargeTitle(int day);

  /// No description provided for @pwChargeBody.
  ///
  /// In en, this message translates to:
  /// **'Your subscription starts at {rate} and renews automatically, unless you cancel at least 24 hours before the trial ends.'**
  String pwChargeBody(String rate);

  /// No description provided for @pwIncluded.
  ///
  /// In en, this message translates to:
  /// **'What’s included'**
  String get pwIncluded;

  /// No description provided for @pwBestValue.
  ///
  /// In en, this message translates to:
  /// **'Best value'**
  String get pwBestValue;

  /// No description provided for @pwPatternsLocked.
  ///
  /// In en, this message translates to:
  /// **'Premium shows when your symptoms tend to come back in your cycle.'**
  String get pwPatternsLocked;

  /// No description provided for @pwPatternsUnlock.
  ///
  /// In en, this message translates to:
  /// **'See my patterns'**
  String get pwPatternsUnlock;

  /// No description provided for @pgTri1.
  ///
  /// In en, this message translates to:
  /// **'First trimester'**
  String get pgTri1;

  /// No description provided for @pgTri2.
  ///
  /// In en, this message translates to:
  /// **'Second trimester'**
  String get pgTri2;

  /// No description provided for @pgTri3.
  ///
  /// In en, this message translates to:
  /// **'Third trimester'**
  String get pgTri3;

  /// No description provided for @pgThisWeek.
  ///
  /// In en, this message translates to:
  /// **'This week'**
  String get pgThisWeek;

  /// No description provided for @pgYourBaby.
  ///
  /// In en, this message translates to:
  /// **'Your baby'**
  String get pgYourBaby;

  /// No description provided for @pgYourBody.
  ///
  /// In en, this message translates to:
  /// **'Your body'**
  String get pgYourBody;

  /// No description provided for @pgTip.
  ///
  /// In en, this message translates to:
  /// **'Tip for this week'**
  String get pgTip;

  /// No description provided for @pgWarnTitle.
  ///
  /// In en, this message translates to:
  /// **'When to call for help'**
  String get pgWarnTitle;

  /// No description provided for @pgWarn.
  ///
  /// In en, this message translates to:
  /// **'Call your doctor or maternity unit right away for bleeding, severe belly pain, fluid leaking, a strong headache or blurred vision, fever, or if your baby moves less than usual.'**
  String get pgWarn;

  /// No description provided for @pgPickWeek.
  ///
  /// In en, this message translates to:
  /// **'Select your pregnancy week'**
  String get pgPickWeek;

  /// No description provided for @pgPickWeekHint.
  ///
  /// In en, this message translates to:
  /// **'We’ll work out your due date. You can change it anytime.'**
  String get pgPickWeekHint;

  /// No description provided for @pgUseDueDate.
  ///
  /// In en, this message translates to:
  /// **'I know my due date'**
  String get pgUseDueDate;

  /// No description provided for @pgSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get pgSave;

  /// No description provided for @pgEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Follow your pregnancy week by week'**
  String get pgEmptyTitle;

  /// No description provided for @pgEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Add your current week or your due date to see how your baby grows.'**
  String get pgEmptyBody;

  /// No description provided for @pgAdd.
  ///
  /// In en, this message translates to:
  /// **'Add week or due date'**
  String get pgAdd;

  /// No description provided for @pgChange.
  ///
  /// In en, this message translates to:
  /// **'Change week or due date'**
  String get pgChange;

  /// No description provided for @pgDetails.
  ///
  /// In en, this message translates to:
  /// **'See this week'**
  String get pgDetails;

  /// No description provided for @pgPast.
  ///
  /// In en, this message translates to:
  /// **'Your due date has passed. If your baby is here, congratulations! You can change your goal in Settings.'**
  String get pgPast;

  /// No description provided for @pgUnitCm.
  ///
  /// In en, this message translates to:
  /// **'cm'**
  String get pgUnitCm;

  /// No description provided for @pgUnitG.
  ///
  /// In en, this message translates to:
  /// **'g'**
  String get pgUnitG;

  /// No description provided for @pgUnitKg.
  ///
  /// In en, this message translates to:
  /// **'kg'**
  String get pgUnitKg;

  /// No description provided for @pgAbout.
  ///
  /// In en, this message translates to:
  /// **'about'**
  String get pgAbout;

  /// No description provided for @pgFruitPoppySeed.
  ///
  /// In en, this message translates to:
  /// **'a poppy seed'**
  String get pgFruitPoppySeed;

  /// No description provided for @pgFruitSesameSeed.
  ///
  /// In en, this message translates to:
  /// **'a sesame seed'**
  String get pgFruitSesameSeed;

  /// No description provided for @pgFruitLentil.
  ///
  /// In en, this message translates to:
  /// **'a lentil'**
  String get pgFruitLentil;

  /// No description provided for @pgFruitBlueberry.
  ///
  /// In en, this message translates to:
  /// **'a blueberry'**
  String get pgFruitBlueberry;

  /// No description provided for @pgFruitOlive.
  ///
  /// In en, this message translates to:
  /// **'an olive'**
  String get pgFruitOlive;

  /// No description provided for @pgFruitCherry.
  ///
  /// In en, this message translates to:
  /// **'a cherry'**
  String get pgFruitCherry;

  /// No description provided for @pgFruitStrawberry.
  ///
  /// In en, this message translates to:
  /// **'a strawberry'**
  String get pgFruitStrawberry;

  /// No description provided for @pgFruitChestnut.
  ///
  /// In en, this message translates to:
  /// **'a chestnut'**
  String get pgFruitChestnut;

  /// No description provided for @pgFruitKiwi.
  ///
  /// In en, this message translates to:
  /// **'a kiwi'**
  String get pgFruitKiwi;

  /// No description provided for @pgFruitLemon.
  ///
  /// In en, this message translates to:
  /// **'a lemon'**
  String get pgFruitLemon;

  /// No description provided for @pgFruitPeach.
  ///
  /// In en, this message translates to:
  /// **'a peach'**
  String get pgFruitPeach;

  /// No description provided for @pgFruitApple.
  ///
  /// In en, this message translates to:
  /// **'an apple'**
  String get pgFruitApple;

  /// No description provided for @pgFruitAvocado.
  ///
  /// In en, this message translates to:
  /// **'an avocado'**
  String get pgFruitAvocado;

  /// No description provided for @pgFruitPear.
  ///
  /// In en, this message translates to:
  /// **'a pear'**
  String get pgFruitPear;

  /// No description provided for @pgFruitBellPepper.
  ///
  /// In en, this message translates to:
  /// **'a bell pepper'**
  String get pgFruitBellPepper;

  /// No description provided for @pgFruitMango.
  ///
  /// In en, this message translates to:
  /// **'a mango'**
  String get pgFruitMango;

  /// No description provided for @pgFruitBanana.
  ///
  /// In en, this message translates to:
  /// **'a banana'**
  String get pgFruitBanana;

  /// No description provided for @pgFruitCarrot.
  ///
  /// In en, this message translates to:
  /// **'a carrot'**
  String get pgFruitCarrot;

  /// No description provided for @pgFruitSweetPotato.
  ///
  /// In en, this message translates to:
  /// **'a sweet potato'**
  String get pgFruitSweetPotato;

  /// No description provided for @pgFruitGrapefruit.
  ///
  /// In en, this message translates to:
  /// **'a grapefruit'**
  String get pgFruitGrapefruit;

  /// No description provided for @pgFruitCorn.
  ///
  /// In en, this message translates to:
  /// **'an ear of corn'**
  String get pgFruitCorn;

  /// No description provided for @pgFruitBroccoli.
  ///
  /// In en, this message translates to:
  /// **'a head of broccoli'**
  String get pgFruitBroccoli;

  /// No description provided for @pgFruitLettuce.
  ///
  /// In en, this message translates to:
  /// **'a lettuce'**
  String get pgFruitLettuce;

  /// No description provided for @pgFruitCucumber.
  ///
  /// In en, this message translates to:
  /// **'a cucumber'**
  String get pgFruitCucumber;

  /// No description provided for @pgFruitEggplant.
  ///
  /// In en, this message translates to:
  /// **'an eggplant'**
  String get pgFruitEggplant;

  /// No description provided for @pgFruitSquash.
  ///
  /// In en, this message translates to:
  /// **'a butternut squash'**
  String get pgFruitSquash;

  /// No description provided for @pgFruitCoconut.
  ///
  /// In en, this message translates to:
  /// **'a coconut'**
  String get pgFruitCoconut;

  /// No description provided for @pgFruitPineapple.
  ///
  /// In en, this message translates to:
  /// **'a pineapple'**
  String get pgFruitPineapple;

  /// No description provided for @pgFruitCantaloupe.
  ///
  /// In en, this message translates to:
  /// **'a cantaloupe melon'**
  String get pgFruitCantaloupe;

  /// No description provided for @pgFruitCabbage.
  ///
  /// In en, this message translates to:
  /// **'a cabbage'**
  String get pgFruitCabbage;

  /// No description provided for @pgFruitPumpkin.
  ///
  /// In en, this message translates to:
  /// **'a small pumpkin'**
  String get pgFruitPumpkin;

  /// No description provided for @pgFruitHoneydew.
  ///
  /// In en, this message translates to:
  /// **'a honeydew melon'**
  String get pgFruitHoneydew;

  /// No description provided for @pgFruitRomaine.
  ///
  /// In en, this message translates to:
  /// **'a head of romaine lettuce'**
  String get pgFruitRomaine;

  /// No description provided for @pgFruitWatermelon.
  ///
  /// In en, this message translates to:
  /// **'a small watermelon'**
  String get pgFruitWatermelon;

  /// No description provided for @pgS0Baby.
  ///
  /// In en, this message translates to:
  /// **'The tiny embryo settles into the lining of the uterus. The neural tube, which becomes the brain and spinal cord, starts to form.'**
  String get pgS0Baby;

  /// No description provided for @pgS0Body.
  ///
  /// In en, this message translates to:
  /// **'You may notice a missed period, tender breasts, tiredness or mild cramps. A home pregnancy test can usually detect the pregnancy hormone by now.'**
  String get pgS0Body;

  /// No description provided for @pgS0Tip.
  ///
  /// In en, this message translates to:
  /// **'If you haven’t yet, start a daily folic acid supplement and book a first appointment with a doctor or midwife.'**
  String get pgS0Tip;

  /// No description provided for @pgS1Baby.
  ///
  /// In en, this message translates to:
  /// **'The heart begins to beat, and tiny buds that become arms and legs appear. The face starts to take shape.'**
  String get pgS1Baby;

  /// No description provided for @pgS1Body.
  ///
  /// In en, this message translates to:
  /// **'Nausea, often called morning sickness, can come at any time of day. Tiredness and needing to pee more are common too.'**
  String get pgS1Body;

  /// No description provided for @pgS1Tip.
  ///
  /// In en, this message translates to:
  /// **'Small, frequent meals and dry snacks can ease nausea. Get medical help if you can’t keep fluids down.'**
  String get pgS1Tip;

  /// No description provided for @pgS2Baby.
  ///
  /// In en, this message translates to:
  /// **'All the major organs are forming. Fingers and toes separate, and the baby makes small movements you can’t feel yet.'**
  String get pgS2Baby;

  /// No description provided for @pgS2Body.
  ///
  /// In en, this message translates to:
  /// **'Your waist may start to thicken. Nausea often eases toward the end of the first trimester.'**
  String get pgS2Body;

  /// No description provided for @pgS2Tip.
  ///
  /// In en, this message translates to:
  /// **'Ask about first-trimester screening and the dating scan.'**
  String get pgS2Tip;

  /// No description provided for @pgS3Baby.
  ///
  /// In en, this message translates to:
  /// **'The bones are hardening, and the baby can make facial expressions.'**
  String get pgS3Baby;

  /// No description provided for @pgS3Body.
  ///
  /// In en, this message translates to:
  /// **'Many people feel more energetic in the second trimester, and the bump may start to show.'**
  String get pgS3Body;

  /// No description provided for @pgS3Tip.
  ///
  /// In en, this message translates to:
  /// **'Gentle regular exercise, like walking or swimming, is usually good for you and your baby.'**
  String get pgS3Tip;

  /// No description provided for @pgS4Baby.
  ///
  /// In en, this message translates to:
  /// **'The baby can now hear sounds. Fine hair and a protective coating cover the skin.'**
  String get pgS4Baby;

  /// No description provided for @pgS4Body.
  ///
  /// In en, this message translates to:
  /// **'You may feel the first flutters of movement, often between weeks 16 and 22.'**
  String get pgS4Body;

  /// No description provided for @pgS4Tip.
  ///
  /// In en, this message translates to:
  /// **'The mid-pregnancy anatomy scan usually happens around weeks 18 to 22.'**
  String get pgS4Tip;

  /// No description provided for @pgS5Baby.
  ///
  /// In en, this message translates to:
  /// **'The baby is gaining weight, sleeps and wakes in cycles, and the movements get stronger.'**
  String get pgS5Baby;

  /// No description provided for @pgS5Body.
  ///
  /// In en, this message translates to:
  /// **'Backache, leg cramps and heartburn can appear as your bump grows.'**
  String get pgS5Body;

  /// No description provided for @pgS5Tip.
  ///
  /// In en, this message translates to:
  /// **'Sleeping on your side, with a pillow between your knees, can be more comfortable.'**
  String get pgS5Tip;

  /// No description provided for @pgS6Baby.
  ///
  /// In en, this message translates to:
  /// **'The lungs keep developing, and the eyes can open and close. The baby reacts to light and sound.'**
  String get pgS6Baby;

  /// No description provided for @pgS6Body.
  ///
  /// In en, this message translates to:
  /// **'You may feel short of breath or notice swollen feet. A glucose test is often offered around now.'**
  String get pgS6Body;

  /// No description provided for @pgS6Tip.
  ///
  /// In en, this message translates to:
  /// **'From week 28, get to know your baby’s usual pattern of movements.'**
  String get pgS6Tip;

  /// No description provided for @pgS7Baby.
  ///
  /// In en, this message translates to:
  /// **'The baby is putting on fat, which will help control body temperature after birth.'**
  String get pgS7Baby;

  /// No description provided for @pgS7Body.
  ///
  /// In en, this message translates to:
  /// **'Practice contractions can tighten your belly now and then, and sleep may get harder.'**
  String get pgS7Body;

  /// No description provided for @pgS7Tip.
  ///
  /// In en, this message translates to:
  /// **'Start thinking about your birth preferences and who will support you.'**
  String get pgS7Tip;

  /// No description provided for @pgS8Baby.
  ///
  /// In en, this message translates to:
  /// **'Most organs are mature; the lungs are among the last to finish. Many babies turn head down.'**
  String get pgS8Baby;

  /// No description provided for @pgS8Body.
  ///
  /// In en, this message translates to:
  /// **'Pressure low in your belly and needing to pee often are common as the baby moves lower.'**
  String get pgS8Body;

  /// No description provided for @pgS8Tip.
  ///
  /// In en, this message translates to:
  /// **'Pack a hospital bag and keep important phone numbers close at hand.'**
  String get pgS8Tip;

  /// No description provided for @pgS9Baby.
  ///
  /// In en, this message translates to:
  /// **'From week 37 the baby is considered full term and ready for life outside the womb.'**
  String get pgS9Baby;

  /// No description provided for @pgS9Body.
  ///
  /// In en, this message translates to:
  /// **'Watch for signs of labour: regular contractions that get stronger, or your waters breaking.'**
  String get pgS9Body;

  /// No description provided for @pgS9Tip.
  ///
  /// In en, this message translates to:
  /// **'Rest when you can, and call your maternity unit if you think labour has started.'**
  String get pgS9Tip;

  /// No description provided for @pgS10Baby.
  ///
  /// In en, this message translates to:
  /// **'Going past the due date is common. The baby keeps growing and is checked more closely.'**
  String get pgS10Baby;

  /// No description provided for @pgS10Body.
  ///
  /// In en, this message translates to:
  /// **'Your care team may talk with you about extra checks and when to consider starting labour.'**
  String get pgS10Body;

  /// No description provided for @pgS10Tip.
  ///
  /// In en, this message translates to:
  /// **'Keep paying attention to movements, and call your maternity unit right away if they slow down.'**
  String get pgS10Tip;

  /// No description provided for @pgWeek.
  ///
  /// In en, this message translates to:
  /// **'Week {week}'**
  String pgWeek(int week);

  /// No description provided for @pgWeekDay.
  ///
  /// In en, this message translates to:
  /// **'{day, plural, =0{Week {week}} other{Week {week}, day {day}}}'**
  String pgWeekDay(int week, int day);

  /// No description provided for @pgSizeOf.
  ///
  /// In en, this message translates to:
  /// **'About the size of {fruit}'**
  String pgSizeOf(String fruit);

  /// No description provided for @pgDaysToGo.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =0{Due today} =1{1 day to go} other{{days} days to go}}'**
  String pgDaysToGo(int days);

  /// No description provided for @pgDue.
  ///
  /// In en, this message translates to:
  /// **'Due {date}'**
  String pgDue(String date);

  /// No description provided for @pgProgress.
  ///
  /// In en, this message translates to:
  /// **'{week} of 40 weeks'**
  String pgProgress(int week);

  /// No description provided for @pgAskQ.
  ///
  /// In en, this message translates to:
  /// **'I’m in week {week} of my pregnancy. What’s normal to feel this week, and what can help?'**
  String pgAskQ(int week);

  /// No description provided for @progSection.
  ///
  /// In en, this message translates to:
  /// **'7-day programs'**
  String get progSection;

  /// No description provided for @progStart.
  ///
  /// In en, this message translates to:
  /// **'Start the program'**
  String get progStart;

  /// No description provided for @progDoneButton.
  ///
  /// In en, this message translates to:
  /// **'Mark today as done'**
  String get progDoneButton;

  /// No description provided for @progDoneToday.
  ///
  /// In en, this message translates to:
  /// **'Done for today. See you tomorrow!'**
  String get progDoneToday;

  /// No description provided for @progComplete.
  ///
  /// In en, this message translates to:
  /// **'Program complete! 🎉'**
  String get progComplete;

  /// No description provided for @progCompleteBody.
  ///
  /// In en, this message translates to:
  /// **'You kept going for 7 days. Keep what helped you most.'**
  String get progCompleteBody;

  /// No description provided for @progStop.
  ///
  /// In en, this message translates to:
  /// **'Stop the program'**
  String get progStop;

  /// No description provided for @progAgain.
  ///
  /// In en, this message translates to:
  /// **'Start again'**
  String get progAgain;

  /// No description provided for @progSleepName.
  ///
  /// In en, this message translates to:
  /// **'Sleep better before your period'**
  String get progSleepName;

  /// No description provided for @progSleepDesc.
  ///
  /// In en, this message translates to:
  /// **'7 small steps for calmer evenings and deeper sleep.'**
  String get progSleepDesc;

  /// No description provided for @progSleepD1T.
  ///
  /// In en, this message translates to:
  /// **'Set a wind-down time'**
  String get progSleepD1T;

  /// No description provided for @progSleepD1B.
  ///
  /// In en, this message translates to:
  /// **'Pick a time 30 minutes before bed to dim the lights and put screens away.'**
  String get progSleepD1B;

  /// No description provided for @progSleepD2T.
  ///
  /// In en, this message translates to:
  /// **'Cool, dark, quiet'**
  String get progSleepD2T;

  /// No description provided for @progSleepD2B.
  ///
  /// In en, this message translates to:
  /// **'Make your room a little cooler and darker tonight. Body temperature often rises before your period.'**
  String get progSleepD2B;

  /// No description provided for @progSleepD3T.
  ///
  /// In en, this message translates to:
  /// **'Caffeine curfew'**
  String get progSleepD3T;

  /// No description provided for @progSleepD3B.
  ///
  /// In en, this message translates to:
  /// **'No caffeine after 2 pm today, and notice how you fall asleep.'**
  String get progSleepD3B;

  /// No description provided for @progSleepD4T.
  ///
  /// In en, this message translates to:
  /// **'A short evening walk'**
  String get progSleepD4T;

  /// No description provided for @progSleepD4B.
  ///
  /// In en, this message translates to:
  /// **'Ten minutes of gentle walking in the early evening can help you sleep more deeply.'**
  String get progSleepD4B;

  /// No description provided for @progSleepD5T.
  ///
  /// In en, this message translates to:
  /// **'A magnesium-rich dinner'**
  String get progSleepD5T;

  /// No description provided for @progSleepD5B.
  ///
  /// In en, this message translates to:
  /// **'Add leafy greens, nuts or legumes to dinner. Many people find it calming.'**
  String get progSleepD5B;

  /// No description provided for @progSleepD6T.
  ///
  /// In en, this message translates to:
  /// **'Write it down'**
  String get progSleepD6T;

  /// No description provided for @progSleepD6B.
  ///
  /// In en, this message translates to:
  /// **'Spend five minutes writing tomorrow’s to-dos so your mind can rest.'**
  String get progSleepD6B;

  /// No description provided for @progSleepD7T.
  ///
  /// In en, this message translates to:
  /// **'Keep the rhythm'**
  String get progSleepD7T;

  /// No description provided for @progSleepD7B.
  ///
  /// In en, this message translates to:
  /// **'Go to bed and wake up at the same time, even at the weekend. You’ve built a routine!'**
  String get progSleepD7B;

  /// No description provided for @progPmsName.
  ///
  /// In en, this message translates to:
  /// **'Ease PMS naturally'**
  String get progPmsName;

  /// No description provided for @progPmsDesc.
  ///
  /// In en, this message translates to:
  /// **'7 days of small habits for the week before your period.'**
  String get progPmsDesc;

  /// No description provided for @progPmsD1T.
  ///
  /// In en, this message translates to:
  /// **'Notice your signs'**
  String get progPmsD1T;

  /// No description provided for @progPmsD1B.
  ///
  /// In en, this message translates to:
  /// **'Log how you feel today. Knowing your own signs is the first step.'**
  String get progPmsD1B;

  /// No description provided for @progPmsD2T.
  ///
  /// In en, this message translates to:
  /// **'Less salt, more water'**
  String get progPmsD2T;

  /// No description provided for @progPmsD2B.
  ///
  /// In en, this message translates to:
  /// **'Choose fresh foods over salty snacks and drink water through the day to ease bloating.'**
  String get progPmsD2B;

  /// No description provided for @progPmsD3T.
  ///
  /// In en, this message translates to:
  /// **'Move gently'**
  String get progPmsD3T;

  /// No description provided for @progPmsD3B.
  ///
  /// In en, this message translates to:
  /// **'Twenty minutes of walking, yoga or dancing can lift your mood and ease cramps.'**
  String get progPmsD3B;

  /// No description provided for @progPmsD4T.
  ///
  /// In en, this message translates to:
  /// **'Steady meals'**
  String get progPmsD4T;

  /// No description provided for @progPmsD4B.
  ///
  /// In en, this message translates to:
  /// **'Eat regular meals with protein and fibre to keep energy and cravings steadier.'**
  String get progPmsD4B;

  /// No description provided for @progPmsD5T.
  ///
  /// In en, this message translates to:
  /// **'Breathe out stress'**
  String get progPmsD5T;

  /// No description provided for @progPmsD5B.
  ///
  /// In en, this message translates to:
  /// **'Try 4-7-8 breathing for two minutes: in for 4, hold for 7, out for 8.'**
  String get progPmsD5B;

  /// No description provided for @progPmsD6T.
  ///
  /// In en, this message translates to:
  /// **'Warmth and rest'**
  String get progPmsD6T;

  /// No description provided for @progPmsD6B.
  ///
  /// In en, this message translates to:
  /// **'Plan a cosy evening: a warm drink, a heat pad and an early night.'**
  String get progPmsD6B;

  /// No description provided for @progPmsD7T.
  ///
  /// In en, this message translates to:
  /// **'Plan ahead'**
  String get progPmsD7T;

  /// No description provided for @progPmsD7B.
  ///
  /// In en, this message translates to:
  /// **'Note what helped most this week and plan it for the days before your next period.'**
  String get progPmsD7B;

  /// No description provided for @progDayOf.
  ///
  /// In en, this message translates to:
  /// **'Day {day} of 7'**
  String progDayOf(int day);

  /// No description provided for @rcCard.
  ///
  /// In en, this message translates to:
  /// **'Your last cycle in review'**
  String get rcCard;

  /// No description provided for @rcInRange.
  ///
  /// In en, this message translates to:
  /// **'That’s within the usual range of 21 to 35 days.'**
  String get rcInRange;

  /// No description provided for @rcOutRange.
  ///
  /// In en, this message translates to:
  /// **'That’s outside the usual 21 to 35 days. One cycle like this can happen; if it repeats, talk to a doctor.'**
  String get rcOutRange;

  /// No description provided for @rcPeriodBody.
  ///
  /// In en, this message translates to:
  /// **'A usual period lasts 2 to 7 days.'**
  String get rcPeriodBody;

  /// No description provided for @rcLoggedBody.
  ///
  /// In en, this message translates to:
  /// **'Every day you log makes your estimates and patterns more accurate.'**
  String get rcLoggedBody;

  /// No description provided for @rcMoodBody.
  ///
  /// In en, this message translates to:
  /// **'Moods often follow your hormones across the cycle.'**
  String get rcMoodBody;

  /// No description provided for @rcEndT.
  ///
  /// In en, this message translates to:
  /// **'Ready for a new cycle'**
  String get rcEndT;

  /// No description provided for @rcEndB.
  ///
  /// In en, this message translates to:
  /// **'Your estimates are updated. See you at your next review.'**
  String get rcEndB;

  /// No description provided for @rcLengthT.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{Your cycle lasted 1 day} other{Your cycle lasted {days} days}}'**
  String rcLengthT(int days);

  /// No description provided for @rcPeriodT.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{Your period lasted 1 day} other{Your period lasted {days} days}}'**
  String rcPeriodT(int days);

  /// No description provided for @rcLoggedT.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =0{No days logged this time} =1{You logged 1 day} other{You logged {days} days}}'**
  String rcLoggedT(int days);

  /// No description provided for @rcSymptomT.
  ///
  /// In en, this message translates to:
  /// **'Most logged: {symptom}'**
  String rcSymptomT(String symptom);

  /// No description provided for @rcSymptomB.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Logged once. Ask Petaly what may help next time.} other{Logged {count} times. Ask Petaly what may help next time.}}'**
  String rcSymptomB(int count);

  /// No description provided for @rcMoodT.
  ///
  /// In en, this message translates to:
  /// **'Your most common mood: {mood}'**
  String rcMoodT(String mood);

  /// No description provided for @setTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get setTitle;

  /// No description provided for @setPremiumActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get setPremiumActive;

  /// No description provided for @setPremiumSoon.
  ///
  /// In en, this message translates to:
  /// **'Coming soon · Tracking stays free'**
  String get setPremiumSoon;

  /// No description provided for @setManageSubscription.
  ///
  /// In en, this message translates to:
  /// **'Manage subscription'**
  String get setManageSubscription;

  /// No description provided for @setPrivacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy policy'**
  String get setPrivacyPolicy;

  /// No description provided for @setTerms.
  ///
  /// In en, this message translates to:
  /// **'Terms of use'**
  String get setTerms;

  /// No description provided for @setDefaultCycle.
  ///
  /// In en, this message translates to:
  /// **'Default cycle length'**
  String get setDefaultCycle;

  /// No description provided for @setPeriodLength.
  ///
  /// In en, this message translates to:
  /// **'Period length'**
  String get setPeriodLength;

  /// No description provided for @setLengthsHint.
  ///
  /// In en, this message translates to:
  /// **'Used until you have logged 2 or more cycles. Then your real average is used.'**
  String get setLengthsHint;

  /// No description provided for @setDailyPlan.
  ///
  /// In en, this message translates to:
  /// **'Daily plan'**
  String get setDailyPlan;

  /// No description provided for @setTrackingGoal.
  ///
  /// In en, this message translates to:
  /// **'Tracking goal'**
  String get setTrackingGoal;

  /// No description provided for @setGoalRoutine.
  ///
  /// In en, this message translates to:
  /// **'Build a daily routine'**
  String get setGoalRoutine;

  /// No description provided for @setTimeToMove.
  ///
  /// In en, this message translates to:
  /// **'Time to move'**
  String get setTimeToMove;

  /// No description provided for @setMinutes.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min'**
  String setMinutes(int minutes);

  /// No description provided for @setFoodPreference.
  ///
  /// In en, this message translates to:
  /// **'Food preference'**
  String get setFoodPreference;

  /// No description provided for @setFoodEverything.
  ///
  /// In en, this message translates to:
  /// **'Everything'**
  String get setFoodEverything;

  /// No description provided for @setFoodVegetarian.
  ///
  /// In en, this message translates to:
  /// **'Vegetarian'**
  String get setFoodVegetarian;

  /// No description provided for @setFoodVegan.
  ///
  /// In en, this message translates to:
  /// **'Vegan'**
  String get setFoodVegan;

  /// No description provided for @setEnergyMode.
  ///
  /// In en, this message translates to:
  /// **'Energy mode'**
  String get setEnergyMode;

  /// No description provided for @setEnergyModeHint.
  ///
  /// In en, this message translates to:
  /// **'Plan around your daily check-in and pause cycle estimates.'**
  String get setEnergyModeHint;

  /// No description provided for @setRemindersAllOff.
  ///
  /// In en, this message translates to:
  /// **'All off'**
  String get setRemindersAllOff;

  /// No description provided for @setRemindersOn.
  ///
  /// In en, this message translates to:
  /// **'{count} on'**
  String setRemindersOn(int count);

  /// No description provided for @setUnits.
  ///
  /// In en, this message translates to:
  /// **'Units'**
  String get setUnits;

  /// No description provided for @setUnitsImperial.
  ///
  /// In en, this message translates to:
  /// **'lb and °F'**
  String get setUnitsImperial;

  /// No description provided for @setUnitsMetric.
  ///
  /// In en, this message translates to:
  /// **'kg and °C'**
  String get setUnitsMetric;

  /// No description provided for @setDataLocal.
  ///
  /// In en, this message translates to:
  /// **'Your data stays on this phone'**
  String get setDataLocal;

  /// No description provided for @setDataLocalHint.
  ///
  /// In en, this message translates to:
  /// **'Nothing is uploaded or shared.'**
  String get setDataLocalHint;

  /// No description provided for @setExport.
  ///
  /// In en, this message translates to:
  /// **'Export my data'**
  String get setExport;

  /// No description provided for @setExportHint.
  ///
  /// In en, this message translates to:
  /// **'A spreadsheet (CSV) and a full copy (JSON).'**
  String get setExportHint;

  /// No description provided for @setExportEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing to export yet. Log a day first.'**
  String get setExportEmpty;

  /// No description provided for @setExportSubject.
  ///
  /// In en, this message translates to:
  /// **'My Petaly data'**
  String get setExportSubject;

  /// No description provided for @setExportFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open sharing. Try again.'**
  String get setExportFailed;

  /// No description provided for @setDeleteAll.
  ///
  /// In en, this message translates to:
  /// **'Delete all my data'**
  String get setDeleteAll;

  /// No description provided for @setDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete everything?'**
  String get setDeleteTitle;

  /// No description provided for @setDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'This removes all periods, logs and settings from this phone. It can\'t be undone.'**
  String get setDeleteBody;

  /// No description provided for @setDeleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete everything'**
  String get setDeleteConfirm;

  /// No description provided for @setFooter.
  ///
  /// In en, this message translates to:
  /// **'Petaly {version} · Your entries are stored on this device.'**
  String setFooter(String version);

  /// No description provided for @remTitle.
  ///
  /// In en, this message translates to:
  /// **'Reminders'**
  String get remTitle;

  /// No description provided for @remIntro.
  ///
  /// In en, this message translates to:
  /// **'Only the ones you turn on. No ads, no marketing, ever.'**
  String get remIntro;

  /// No description provided for @remBlocked.
  ///
  /// In en, this message translates to:
  /// **'Notifications are off for Petaly. Turn them on in your phone’s Settings → Petaly → Notifications, then try again.'**
  String get remBlocked;

  /// No description provided for @remSectionCycle.
  ///
  /// In en, this message translates to:
  /// **'Your cycle'**
  String get remSectionCycle;

  /// No description provided for @remPregnancyPaused.
  ///
  /// In en, this message translates to:
  /// **'Cycle reminders are paused while you follow your pregnancy.'**
  String get remPregnancyPaused;

  /// No description provided for @remPeriodSoon.
  ///
  /// In en, this message translates to:
  /// **'Period coming soon'**
  String get remPeriodSoon;

  /// No description provided for @remPeriodSoonHint.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{1 day before it may start} other{{days} days before it may start}}'**
  String remPeriodSoonHint(int days);

  /// No description provided for @remPeriodStart.
  ///
  /// In en, this message translates to:
  /// **'Did your period start?'**
  String get remPeriodStart;

  /// No description provided for @remPeriodStartHint.
  ///
  /// In en, this message translates to:
  /// **'On the most likely day'**
  String get remPeriodStartHint;

  /// No description provided for @remFertile.
  ///
  /// In en, this message translates to:
  /// **'Fertile window'**
  String get remFertile;

  /// No description provided for @remFertileOff.
  ///
  /// In en, this message translates to:
  /// **'Needs estimates (energy mode is on)'**
  String get remFertileOff;

  /// No description provided for @remFertileHint.
  ///
  /// In en, this message translates to:
  /// **'When it may start (estimate)'**
  String get remFertileHint;

  /// No description provided for @remCycleAt.
  ///
  /// In en, this message translates to:
  /// **'Cycle reminders at'**
  String get remCycleAt;

  /// No description provided for @remSectionDaily.
  ///
  /// In en, this message translates to:
  /// **'Every day'**
  String get remSectionDaily;

  /// No description provided for @remDaily.
  ///
  /// In en, this message translates to:
  /// **'Daily check-in'**
  String get remDaily;

  /// No description provided for @remAt.
  ///
  /// In en, this message translates to:
  /// **'At {time}'**
  String remAt(String time);

  /// No description provided for @remTime.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get remTime;

  /// No description provided for @remPill.
  ///
  /// In en, this message translates to:
  /// **'Pill reminder'**
  String get remPill;

  /// No description provided for @remSectionPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get remSectionPrivacy;

  /// No description provided for @remDiscreet.
  ///
  /// In en, this message translates to:
  /// **'Discreet text'**
  String get remDiscreet;

  /// No description provided for @remDiscreetHint.
  ///
  /// In en, this message translates to:
  /// **'The lock screen never says “period”.'**
  String get remDiscreetHint;

  /// No description provided for @remFooter.
  ///
  /// In en, this message translates to:
  /// **'Reminders are scheduled on this phone. Nothing is sent to a server.'**
  String get remFooter;

  /// No description provided for @remPickTitle.
  ///
  /// In en, this message translates to:
  /// **'Remind me at'**
  String get remPickTitle;

  /// No description provided for @remChangeTime.
  ///
  /// In en, this message translates to:
  /// **'{label} {time}. Change'**
  String remChangeTime(String label, String time);

  /// No description provided for @remDaysBefore.
  ///
  /// In en, this message translates to:
  /// **'Days before'**
  String get remDaysBefore;

  /// No description provided for @remOneLess.
  ///
  /// In en, this message translates to:
  /// **'One day less'**
  String get remOneLess;

  /// No description provided for @remOneMore.
  ///
  /// In en, this message translates to:
  /// **'One day more'**
  String get remOneMore;

  /// No description provided for @remPreviewLabel.
  ///
  /// In en, this message translates to:
  /// **'Lock screen preview: {title}. {body}'**
  String remPreviewLabel(String title, String body);

  /// No description provided for @remNow.
  ///
  /// In en, this message translates to:
  /// **'now'**
  String get remNow;

  /// No description provided for @notifDailyTitle.
  ///
  /// In en, this message translates to:
  /// **'How do you feel today?'**
  String get notifDailyTitle;

  /// No description provided for @notifDailyBody.
  ///
  /// In en, this message translates to:
  /// **'A 10-second check-in helps Petaly learn your patterns.'**
  String get notifDailyBody;

  /// No description provided for @notifDailyQuiet.
  ///
  /// In en, this message translates to:
  /// **'Time for your check-in.'**
  String get notifDailyQuiet;

  /// No description provided for @notifPillTitle.
  ///
  /// In en, this message translates to:
  /// **'Pill reminder'**
  String get notifPillTitle;

  /// No description provided for @notifPillBody.
  ///
  /// In en, this message translates to:
  /// **'Time to take your pill.'**
  String get notifPillBody;

  /// No description provided for @notifPillQuiet.
  ///
  /// In en, this message translates to:
  /// **'Your daily reminder.'**
  String get notifPillQuiet;

  /// No description provided for @notifPeriodSoonTitle.
  ///
  /// In en, this message translates to:
  /// **'Your period may start soon'**
  String get notifPeriodSoonTitle;

  /// No description provided for @notifPeriodSoonBody.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{It may start in about 1 day. An estimate based on your cycles.} other{It may start in about {days} days. An estimate based on your cycles.}}'**
  String notifPeriodSoonBody(int days);

  /// No description provided for @notifGentle.
  ///
  /// In en, this message translates to:
  /// **'A gentle reminder from Petaly.'**
  String get notifGentle;

  /// No description provided for @notifPeriodStartTitle.
  ///
  /// In en, this message translates to:
  /// **'Has your period started?'**
  String get notifPeriodStartTitle;

  /// No description provided for @notifPeriodStartBody.
  ///
  /// In en, this message translates to:
  /// **'Log it in Petaly and your estimates update right away.'**
  String get notifPeriodStartBody;

  /// No description provided for @notifQuickCheckIn.
  ///
  /// In en, this message translates to:
  /// **'Time for a quick check-in.'**
  String get notifQuickCheckIn;

  /// No description provided for @notifFertileTitle.
  ///
  /// In en, this message translates to:
  /// **'Your fertile window may start today'**
  String get notifFertileTitle;

  /// No description provided for @notifFertileBody.
  ///
  /// In en, this message translates to:
  /// **'An estimate, not a method of contraception.'**
  String get notifFertileBody;

  /// No description provided for @notifTrialTitle.
  ///
  /// In en, this message translates to:
  /// **'Your free trial ends in 2 days'**
  String get notifTrialTitle;

  /// No description provided for @notifTrialBody.
  ///
  /// In en, this message translates to:
  /// **'Your free trial ends in 2 days. You won\'t be charged if you cancel before.'**
  String get notifTrialBody;

  /// No description provided for @notifTrialQuiet.
  ///
  /// In en, this message translates to:
  /// **'A reminder about your account. Open Petaly for details.'**
  String get notifTrialQuiet;

  /// No description provided for @premTitle.
  ///
  /// In en, this message translates to:
  /// **'Petaly Premium'**
  String get premTitle;

  /// No description provided for @premClose.
  ///
  /// In en, this message translates to:
  /// **'Close Premium'**
  String get premClose;

  /// No description provided for @premHeadlineActive.
  ///
  /// In en, this message translates to:
  /// **'Your space for more insight'**
  String get premHeadlineActive;

  /// No description provided for @premHeadline.
  ///
  /// In en, this message translates to:
  /// **'A little more insight,\nwith Petaly Premium'**
  String get premHeadline;

  /// No description provided for @premFree.
  ///
  /// In en, this message translates to:
  /// **'Your cycle tracking stays free. Always.'**
  String get premFree;

  /// No description provided for @premBenefitAi.
  ///
  /// In en, this message translates to:
  /// **'More room for your questions'**
  String get premBenefitAi;

  /// No description provided for @premBenefitAiDetail.
  ///
  /// In en, this message translates to:
  /// **'Many more questions, every day'**
  String get premBenefitAiDetail;

  /// No description provided for @premBenefitInsights.
  ///
  /// In en, this message translates to:
  /// **'A closer look at your patterns'**
  String get premBenefitInsights;

  /// No description provided for @premBenefitInsightsDetail.
  ///
  /// In en, this message translates to:
  /// **'Your full cycle history and symptom patterns'**
  String get premBenefitInsightsDetail;

  /// No description provided for @premBenefitReport.
  ///
  /// In en, this message translates to:
  /// **'Time to reflect on your week'**
  String get premBenefitReport;

  /// No description provided for @premBenefitReportDetail.
  ///
  /// In en, this message translates to:
  /// **'A weekly AI summary and a PDF for your doctor'**
  String get premBenefitReportDetail;

  /// No description provided for @premPlannedUsd.
  ///
  /// In en, this message translates to:
  /// **'Planned plans · USD'**
  String get premPlannedUsd;

  /// No description provided for @premPlannedTag.
  ///
  /// In en, this message translates to:
  /// **'Planned · USD'**
  String get premPlannedTag;

  /// No description provided for @premYearly.
  ///
  /// In en, this message translates to:
  /// **'Yearly'**
  String get premYearly;

  /// No description provided for @premMonthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get premMonthly;

  /// No description provided for @premPerYear.
  ///
  /// In en, this message translates to:
  /// **'{price}/year'**
  String premPerYear(String price);

  /// No description provided for @premPerMonth.
  ///
  /// In en, this message translates to:
  /// **'{price}/month'**
  String premPerMonth(String price);

  /// No description provided for @premAboutMonthly.
  ///
  /// In en, this message translates to:
  /// **'about {price}/month'**
  String premAboutMonthly(String price);

  /// No description provided for @premTrialYear.
  ///
  /// In en, this message translates to:
  /// **'{days}-day free trial, then {price}/year. Cancel anytime in Settings. Renews automatically unless you cancel at least 24 hours before the trial ends.'**
  String premTrialYear(int days, String price);

  /// No description provided for @premRenewYear.
  ///
  /// In en, this message translates to:
  /// **'{price}/year. Renews automatically. Cancel anytime in Settings.'**
  String premRenewYear(String price);

  /// No description provided for @premTrialMonth.
  ///
  /// In en, this message translates to:
  /// **'{days}-day free trial, then {price}/month. Cancel anytime in Settings. Renews automatically unless you cancel at least 24 hours before the trial ends.'**
  String premTrialMonth(int days, String price);

  /// No description provided for @premRenewMonth.
  ///
  /// In en, this message translates to:
  /// **'{price}/month. Renews automatically. Cancel anytime in Settings.'**
  String premRenewMonth(String price);

  /// No description provided for @premPlannedOffer.
  ///
  /// In en, this message translates to:
  /// **'Planned annual offer: 7-day free trial, then {price}/year. Cancel anytime in Settings. Eligibility is confirmed by the store.'**
  String premPlannedOffer(String price);

  /// No description provided for @premSoon.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t load the plans. Check your connection and try again.'**
  String get premSoon;

  /// No description provided for @premActiveNote.
  ///
  /// In en, this message translates to:
  /// **'Premium is active on your account.'**
  String get premActiveNote;

  /// No description provided for @premActiveButton.
  ///
  /// In en, this message translates to:
  /// **'Premium active'**
  String get premActiveButton;

  /// No description provided for @premStartTrial.
  ///
  /// In en, this message translates to:
  /// **'Start free trial'**
  String get premStartTrial;

  /// No description provided for @premContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue with Premium'**
  String get premContinue;

  /// No description provided for @premRestore.
  ///
  /// In en, this message translates to:
  /// **'Restore purchases'**
  String get premRestore;

  /// No description provided for @premRestored.
  ///
  /// In en, this message translates to:
  /// **'Purchases restored.'**
  String get premRestored;

  /// No description provided for @premNoSubscription.
  ///
  /// In en, this message translates to:
  /// **'No active subscription found.'**
  String get premNoSubscription;

  /// No description provided for @premTerms.
  ///
  /// In en, this message translates to:
  /// **'Terms'**
  String get premTerms;

  /// No description provided for @premPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get premPrivacy;

  /// No description provided for @premLinkUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This page is not available yet. Please try again later.'**
  String get premLinkUnavailable;

  /// No description provided for @premErrProcessing.
  ///
  /// In en, this message translates to:
  /// **'Your purchase is still processing. Try restoring purchases shortly.'**
  String get premErrProcessing;

  /// No description provided for @premErrNotFound.
  ///
  /// In en, this message translates to:
  /// **'No active Premium subscription was found for this store account.'**
  String get premErrNotFound;

  /// No description provided for @premErrUnreachable.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t reach the store. Check your connection and try again.'**
  String get premErrUnreachable;

  /// No description provided for @premErrPurchaseFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t complete the purchase. Try again.'**
  String get premErrPurchaseFailed;

  /// No description provided for @premErrRestoreFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t restore purchases. Check your connection and try again.'**
  String get premErrRestoreFailed;

  /// No description provided for @premErrUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Purchases are not available on this device yet. Try again later.'**
  String get premErrUnavailable;

  /// No description provided for @coreEstimate.
  ///
  /// In en, this message translates to:
  /// **'Estimate'**
  String get coreEstimate;

  /// No description provided for @corePhasePeriod.
  ///
  /// In en, this message translates to:
  /// **'Period'**
  String get corePhasePeriod;

  /// No description provided for @corePhaseFollicular.
  ///
  /// In en, this message translates to:
  /// **'Follicular phase'**
  String get corePhaseFollicular;

  /// No description provided for @corePhaseFertile.
  ///
  /// In en, this message translates to:
  /// **'Fertile window (estimate)'**
  String get corePhaseFertile;

  /// No description provided for @corePhaseOvulation.
  ///
  /// In en, this message translates to:
  /// **'Ovulation (estimate)'**
  String get corePhaseOvulation;

  /// No description provided for @corePhaseLuteal.
  ///
  /// In en, this message translates to:
  /// **'Luteal phase'**
  String get corePhaseLuteal;

  /// No description provided for @corePeriodStartQuestion.
  ///
  /// In en, this message translates to:
  /// **'When did your period start?'**
  String get corePeriodStartQuestion;

  /// No description provided for @coreSavedToday.
  ///
  /// In en, this message translates to:
  /// **'Period start saved for today.'**
  String get coreSavedToday;

  /// No description provided for @coreSavedOn.
  ///
  /// In en, this message translates to:
  /// **'Period start saved for {date}.'**
  String coreSavedOn(String date);

  /// No description provided for @coreSavedOnTime.
  ///
  /// In en, this message translates to:
  /// **'Saved. Right on the estimated day. Predictions updated.'**
  String get coreSavedOnTime;

  /// No description provided for @coreSavedEarlier.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{Saved. It came 1 day earlier than estimated. Predictions updated.} other{Saved. It came {days} days earlier than estimated. Predictions updated.}}'**
  String coreSavedEarlier(int days);

  /// No description provided for @coreSavedLater.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{Saved. It came 1 day later than estimated. Predictions updated.} other{Saved. It came {days} days later than estimated. Predictions updated.}}'**
  String coreSavedLater(int days);

  /// No description provided for @coreSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save. Try again.'**
  String get coreSaveFailed;

  /// No description provided for @coreChooseDate.
  ///
  /// In en, this message translates to:
  /// **'Choose a date'**
  String get coreChooseDate;

  /// No description provided for @coreDateChange.
  ///
  /// In en, this message translates to:
  /// **'Date, {date}. Change'**
  String coreDateChange(String date);

  /// No description provided for @corePrevMonth.
  ///
  /// In en, this message translates to:
  /// **'Previous month'**
  String get corePrevMonth;

  /// No description provided for @coreNextMonth.
  ///
  /// In en, this message translates to:
  /// **'Next month'**
  String get coreNextMonth;

  /// No description provided for @coreProgress.
  ///
  /// In en, this message translates to:
  /// **'Progress'**
  String get coreProgress;

  /// No description provided for @coreStep.
  ///
  /// In en, this message translates to:
  /// **'Step {current} of {total}'**
  String coreStep(int current, int total);

  /// No description provided for @corePart.
  ///
  /// In en, this message translates to:
  /// **'Part {current} of {total}'**
  String corePart(int current, int total);

  /// No description provided for @coreDaysUnit.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{day} other{days}}'**
  String coreDaysUnit(int count);

  /// No description provided for @coreDaysCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day} other{{count} days}}'**
  String coreDaysCount(int count);

  /// No description provided for @svViewProfile.
  ///
  /// In en, this message translates to:
  /// **'View profile'**
  String get svViewProfile;

  /// No description provided for @svAddName.
  ///
  /// In en, this message translates to:
  /// **'Add your name'**
  String get svAddName;

  /// No description provided for @svExperienceTitle.
  ///
  /// In en, this message translates to:
  /// **'Your Petaly experience'**
  String get svExperienceTitle;

  /// No description provided for @svModeChanged.
  ///
  /// In en, this message translates to:
  /// **'Now: {mode}'**
  String svModeChanged(String mode);

  /// No description provided for @svPremiumBody.
  ///
  /// In en, this message translates to:
  /// **'Deeper insights and more answers. Tracking stays free.'**
  String get svPremiumBody;

  /// No description provided for @svPremiumCta.
  ///
  /// In en, this message translates to:
  /// **'See Premium'**
  String get svPremiumCta;

  /// No description provided for @svSecCycle.
  ///
  /// In en, this message translates to:
  /// **'Your cycle'**
  String get svSecCycle;

  /// No description provided for @svSecApp.
  ///
  /// In en, this message translates to:
  /// **'App'**
  String get svSecApp;

  /// No description provided for @svSecPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy & data'**
  String get svSecPrivacy;

  /// No description provided for @svSecSubscription.
  ///
  /// In en, this message translates to:
  /// **'Subscription'**
  String get svSecSubscription;

  /// No description provided for @svSecAbout.
  ///
  /// In en, this message translates to:
  /// **'Help & about'**
  String get svSecAbout;

  /// No description provided for @svCycleOvulation.
  ///
  /// In en, this message translates to:
  /// **'Cycle and ovulation'**
  String get svCycleOvulation;

  /// No description provided for @svCycleSummary.
  ///
  /// In en, this message translates to:
  /// **'Cycle {cycle} days · period {period} days'**
  String svCycleSummary(int cycle, int period);

  /// No description provided for @svPrivacyHint.
  ///
  /// In en, this message translates to:
  /// **'Saved on this phone · export · delete'**
  String get svPrivacyHint;

  /// No description provided for @svAbout.
  ///
  /// In en, this message translates to:
  /// **'About Petaly'**
  String get svAbout;

  /// No description provided for @svAboutHint.
  ///
  /// In en, this message translates to:
  /// **'Version {version}'**
  String svAboutHint(String version);

  /// No description provided for @svProtectedTitle.
  ///
  /// In en, this message translates to:
  /// **'Your data is protected'**
  String get svProtectedTitle;

  /// No description provided for @svProtectedBody.
  ///
  /// In en, this message translates to:
  /// **'Your entries stay on this phone. No ads, no data selling, and you can delete everything anytime.'**
  String get svProtectedBody;

  /// No description provided for @svLearnMore.
  ///
  /// In en, this message translates to:
  /// **'Learn more'**
  String get svLearnMore;

  /// No description provided for @svProfileTitle.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get svProfileTitle;

  /// No description provided for @svChooseAvatar.
  ///
  /// In en, this message translates to:
  /// **'Choose a picture'**
  String get svChooseAvatar;

  /// No description provided for @svAvatarInitial.
  ///
  /// In en, this message translates to:
  /// **'Initial'**
  String get svAvatarInitial;

  /// No description provided for @svNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Your name'**
  String get svNameLabel;

  /// No description provided for @svNameHint.
  ///
  /// In en, this message translates to:
  /// **'First name or nickname'**
  String get svNameHint;

  /// No description provided for @svNameSaved.
  ///
  /// In en, this message translates to:
  /// **'Name saved.'**
  String get svNameSaved;

  /// No description provided for @svLifestyle.
  ///
  /// In en, this message translates to:
  /// **'Lifestyle'**
  String get svLifestyle;

  /// No description provided for @svLifestyleHint.
  ///
  /// In en, this message translates to:
  /// **'Used for the ideas in your daily plan.'**
  String get svLifestyleHint;

  /// No description provided for @svPrivacyTitle.
  ///
  /// In en, this message translates to:
  /// **'Privacy & data'**
  String get svPrivacyTitle;

  /// No description provided for @svFactPhone.
  ///
  /// In en, this message translates to:
  /// **'Your entries are saved on this phone.'**
  String get svFactPhone;

  /// No description provided for @svFactNoAds.
  ///
  /// In en, this message translates to:
  /// **'No ads and no tracking for advertising.'**
  String get svFactNoAds;

  /// No description provided for @svFactConsent.
  ///
  /// In en, this message translates to:
  /// **'Nothing leaves your phone without asking you first.'**
  String get svFactConsent;

  /// No description provided for @svFactDelete.
  ///
  /// In en, this message translates to:
  /// **'You can delete everything anytime.'**
  String get svFactDelete;

  /// No description provided for @svLegal.
  ///
  /// In en, this message translates to:
  /// **'Legal'**
  String get svLegal;

  /// No description provided for @svAboutBody.
  ///
  /// In en, this message translates to:
  /// **'Petaly helps you understand your cycle. It gives estimates and education, not medical advice or a diagnosis, and it is not a method of contraception. If something worries you, talk to a doctor or nurse.'**
  String get svAboutBody;

  /// No description provided for @svLicenses.
  ///
  /// In en, this message translates to:
  /// **'Open-source licenses'**
  String get svLicenses;

  /// No description provided for @svCredits.
  ///
  /// In en, this message translates to:
  /// **'Illustrations and some icons: original Petaly artwork. Icons: Iconsax (MIT).'**
  String get svCredits;

  /// No description provided for @svPregnancyDueTitle.
  ///
  /// In en, this message translates to:
  /// **'When is your due date?'**
  String get svPregnancyDueTitle;

  /// No description provided for @svAvatarPortrait.
  ///
  /// In en, this message translates to:
  /// **'Portrait {n}'**
  String svAvatarPortrait(int n);

  /// No description provided for @svAiConsent.
  ///
  /// In en, this message translates to:
  /// **'AI assistant'**
  String get svAiConsent;

  /// No description provided for @svAiConsentOn.
  ///
  /// In en, this message translates to:
  /// **'On: your question and a summary of your logs go to Google when you ask'**
  String get svAiConsentOn;

  /// No description provided for @svAiConsentOff.
  ///
  /// In en, this message translates to:
  /// **'Off: nothing is sent. Petaly asks again before your next question'**
  String get svAiConsentOff;

  /// No description provided for @shellToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get shellToday;

  /// No description provided for @shellCalendar.
  ///
  /// In en, this message translates to:
  /// **'Calendar'**
  String get shellCalendar;

  /// No description provided for @shellInsights.
  ///
  /// In en, this message translates to:
  /// **'Insights'**
  String get shellInsights;

  /// No description provided for @shellAdvice.
  ///
  /// In en, this message translates to:
  /// **'Advice'**
  String get shellAdvice;

  /// No description provided for @shellMessages.
  ///
  /// In en, this message translates to:
  /// **'Messages'**
  String get shellMessages;

  /// No description provided for @phasePeriod.
  ///
  /// In en, this message translates to:
  /// **'Period'**
  String get phasePeriod;

  /// No description provided for @phaseFollicular.
  ///
  /// In en, this message translates to:
  /// **'Follicular phase'**
  String get phaseFollicular;

  /// No description provided for @phaseFertile.
  ///
  /// In en, this message translates to:
  /// **'Fertile window (estimate)'**
  String get phaseFertile;

  /// No description provided for @phaseOvulation.
  ///
  /// In en, this message translates to:
  /// **'Ovulation (estimate)'**
  String get phaseOvulation;

  /// No description provided for @phaseLuteal.
  ///
  /// In en, this message translates to:
  /// **'Luteal phase'**
  String get phaseLuteal;

  /// No description provided for @phaseShortFertile.
  ///
  /// In en, this message translates to:
  /// **'Fertile window'**
  String get phaseShortFertile;

  /// No description provided for @phaseShortOvulation.
  ///
  /// In en, this message translates to:
  /// **'Ovulation'**
  String get phaseShortOvulation;

  /// No description provided for @phaseHintMenstruation.
  ///
  /// In en, this message translates to:
  /// **'Energy is often lower during a period. Rest and warmth can ease cramps.'**
  String get phaseHintMenstruation;

  /// No description provided for @phaseHintFollicular.
  ///
  /// In en, this message translates to:
  /// **'Many people feel more energy now as estrogen rises.'**
  String get phaseHintFollicular;

  /// No description provided for @phaseHintFertile.
  ///
  /// In en, this message translates to:
  /// **'This is your estimated fertile window. Not a method of contraception.'**
  String get phaseHintFertile;

  /// No description provided for @phaseHintOvulation.
  ///
  /// In en, this message translates to:
  /// **'Ovulation may happen around today. This is an estimate, not a method of contraception.'**
  String get phaseHintOvulation;

  /// No description provided for @phaseHintLuteal.
  ///
  /// In en, this message translates to:
  /// **'Energy often dips in the days before a period. Earlier nights can help.'**
  String get phaseHintLuteal;

  /// No description provided for @todayStatusEnergy.
  ///
  /// In en, this message translates to:
  /// **'Plan around your energy'**
  String get todayStatusEnergy;

  /// No description provided for @todayStatusNoData.
  ///
  /// In en, this message translates to:
  /// **'Add your last period to see your cycle'**
  String get todayStatusNoData;

  /// No description provided for @todayStatusPeriodDay.
  ///
  /// In en, this message translates to:
  /// **'Period day {day}'**
  String todayStatusPeriodDay(int day);

  /// No description provided for @todayStatusRange.
  ///
  /// In en, this message translates to:
  /// **'{to, plural, =1{Period may start in {from}–{to} day} other{Period may start in {from}–{to} days}}'**
  String todayStatusRange(int from, int to);

  /// No description provided for @todayStatusInDays.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{Period may start in 1 day} other{Period may start in {days} days}}'**
  String todayStatusInDays(int days);

  /// No description provided for @todaySubEstimatedFor.
  ///
  /// In en, this message translates to:
  /// **'Estimated for {date}'**
  String todaySubEstimatedFor(String date);

  /// No description provided for @todaySubVaries.
  ///
  /// In en, this message translates to:
  /// **'Your cycles vary, so this is a window, not a date.'**
  String get todaySubVaries;

  /// No description provided for @todayStatusTomorrow.
  ///
  /// In en, this message translates to:
  /// **'Period may start tomorrow'**
  String get todayStatusTomorrow;

  /// No description provided for @todayStatusToday.
  ///
  /// In en, this message translates to:
  /// **'Period expected today'**
  String get todayStatusToday;

  /// No description provided for @todaySubExpectedToday.
  ///
  /// In en, this message translates to:
  /// **'This is an estimate. Log it when it starts.'**
  String get todaySubExpectedToday;

  /// No description provided for @todayStatusAnyDay.
  ///
  /// In en, this message translates to:
  /// **'Period may start any day now'**
  String get todayStatusAnyDay;

  /// No description provided for @todaySubPastEstimate.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{1 day past the estimate, still within your usual window.} other{{days} days past the estimate, still within your usual window.}}'**
  String todaySubPastEstimate(int days);

  /// No description provided for @todayStatusLate.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{Period is 1 day later than estimated} other{Period is {days} days later than estimated}}'**
  String todayStatusLate(int days);

  /// No description provided for @todaySubLate.
  ///
  /// In en, this message translates to:
  /// **'Stress, travel or illness can delay a period. If you could be pregnant, a test can tell you.'**
  String get todaySubLate;

  /// No description provided for @todayEditPeriod.
  ///
  /// In en, this message translates to:
  /// **'Edit period'**
  String get todayEditPeriod;

  /// No description provided for @todayLogPeriodStart.
  ///
  /// In en, this message translates to:
  /// **'Log period start'**
  String get todayLogPeriodStart;

  /// No description provided for @todayLogFeels.
  ///
  /// In en, this message translates to:
  /// **'Log how today feels'**
  String get todayLogFeels;

  /// No description provided for @todaySymptoms.
  ///
  /// In en, this message translates to:
  /// **'Symptoms'**
  String get todaySymptoms;

  /// No description provided for @todayLogTest.
  ///
  /// In en, this message translates to:
  /// **'Log test'**
  String get todayLogTest;

  /// No description provided for @todayDailyInsights.
  ///
  /// In en, this message translates to:
  /// **'My daily insights'**
  String get todayDailyInsights;

  /// No description provided for @todayDailyGuides.
  ///
  /// In en, this message translates to:
  /// **'Daily guides'**
  String get todayDailyGuides;

  /// No description provided for @todayJournal.
  ///
  /// In en, this message translates to:
  /// **'My journal'**
  String get todayJournal;

  /// No description provided for @todayPatterns.
  ///
  /// In en, this message translates to:
  /// **'My patterns'**
  String get todayPatterns;

  /// No description provided for @todayCycleHistory.
  ///
  /// In en, this message translates to:
  /// **'Cycle history'**
  String get todayCycleHistory;

  /// No description provided for @todayRingDay.
  ///
  /// In en, this message translates to:
  /// **'Day'**
  String get todayRingDay;

  /// No description provided for @todaySettingsTooltip.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get todaySettingsTooltip;

  /// No description provided for @todayOpenCalendar.
  ///
  /// In en, this message translates to:
  /// **'Open calendar'**
  String get todayOpenCalendar;

  /// No description provided for @todayEnergyToday.
  ///
  /// In en, this message translates to:
  /// **'Energy today'**
  String get todayEnergyToday;

  /// No description provided for @todayFutureSnack.
  ///
  /// In en, this message translates to:
  /// **'You can log today or earlier days.'**
  String get todayFutureSnack;

  /// No description provided for @todayFertileEst.
  ///
  /// In en, this message translates to:
  /// **'Fertile window (est.)'**
  String get todayFertileEst;

  /// No description provided for @todayOvulationEst.
  ///
  /// In en, this message translates to:
  /// **'Ovulation (est.)'**
  String get todayOvulationEst;

  /// No description provided for @todayEstimatesOnly.
  ///
  /// In en, this message translates to:
  /// **'Estimates only. Not a method of contraception.'**
  String get todayEstimatesOnly;

  /// No description provided for @todayDayCount.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{1 day} other{{days} days}}'**
  String todayDayCount(int days);

  /// No description provided for @todayConfLearning.
  ///
  /// In en, this message translates to:
  /// **'Learning'**
  String get todayConfLearning;

  /// No description provided for @todayConfLow.
  ///
  /// In en, this message translates to:
  /// **'Low confidence'**
  String get todayConfLow;

  /// No description provided for @todayConfGood.
  ///
  /// In en, this message translates to:
  /// **'Good confidence'**
  String get todayConfGood;

  /// No description provided for @todayConfHigh.
  ///
  /// In en, this message translates to:
  /// **'High confidence'**
  String get todayConfHigh;

  /// No description provided for @todayNextPeriod.
  ///
  /// In en, this message translates to:
  /// **'Next period'**
  String get todayNextPeriod;

  /// No description provided for @todayMostLikely.
  ///
  /// In en, this message translates to:
  /// **'Most likely {date}'**
  String todayMostLikely(String date);

  /// No description provided for @todayNextSem.
  ///
  /// In en, this message translates to:
  /// **'Next period likely between {from} and {to}, most likely {likely}. {confidence}.'**
  String todayNextSem(String from, String to, String likely, String confidence);

  /// No description provided for @todayEnergyModeNote.
  ///
  /// In en, this message translates to:
  /// **'Energy mode is on, so Today shows no single date.'**
  String get todayEnergyModeNote;

  /// No description provided for @todayHowEstimate.
  ///
  /// In en, this message translates to:
  /// **'How we estimate'**
  String get todayHowEstimate;

  /// No description provided for @todayHowLumaEstimates.
  ///
  /// In en, this message translates to:
  /// **'How Petaly estimates'**
  String get todayHowLumaEstimates;

  /// No description provided for @todayWhyLearning.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{Based on your cycle length setting (1 day). Log your next period and Petaly starts learning your rhythm.} other{Based on your cycle length setting ({days} days). Log your next period and Petaly starts learning your rhythm.}}'**
  String todayWhyLearning(int days);

  /// No description provided for @todaySpanRange.
  ///
  /// In en, this message translates to:
  /// **'{to, plural, =1{{from}–{to} day} other{{from}–{to} days}}'**
  String todaySpanRange(int from, int to);

  /// No description provided for @todayWhyVaries.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{Your last cycle was {span}, so the window is wider. That is common, and it gets sharper as you log.} other{Your last {n} cycles were {span}, so the window is wider. That is common, and it gets sharper as you log.}}'**
  String todayWhyVaries(int n, String span);

  /// No description provided for @todayWhyFewBased.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{Based on 1 logged cycle ({span}).} other{Based on {n} logged cycles ({span}).}}'**
  String todayWhyFewBased(int n, String span);

  /// No description provided for @todayWhyFewMore.
  ///
  /// In en, this message translates to:
  /// **'{more, plural, =1{Log 1 more to sharpen it.} other{Log {more} more to sharpen it.}}'**
  String todayWhyFewMore(int more);

  /// No description provided for @todayWhySteady.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{Based on your last cycle ({span}).} other{Based on your last {n} cycles ({span}).}}'**
  String todayWhySteady(int n, String span);

  /// No description provided for @todayExpOwnTitle.
  ///
  /// In en, this message translates to:
  /// **'From your own periods'**
  String get todayExpOwnTitle;

  /// No description provided for @todayExpOwnBody.
  ///
  /// In en, this message translates to:
  /// **'We average your last 6 cycles. Before that, we use the cycle length you chose.'**
  String get todayExpOwnBody;

  /// No description provided for @todayExpWindowTitle.
  ///
  /// In en, this message translates to:
  /// **'A window, not one day'**
  String get todayExpWindowTitle;

  /// No description provided for @todayExpWindowBody.
  ///
  /// In en, this message translates to:
  /// **'Cycles move by a few days, so we show the days your period is likely to start. The more your cycles vary, the wider it is.'**
  String get todayExpWindowBody;

  /// No description provided for @todayExpSureTitle.
  ///
  /// In en, this message translates to:
  /// **'How sure we are'**
  String get todayExpSureTitle;

  /// No description provided for @todayExpSureBody.
  ///
  /// In en, this message translates to:
  /// **'Learning: no full cycle yet. Low: 1–2 cycles or cycles that vary a lot. Good and High: 3 or more steady cycles.'**
  String get todayExpSureBody;

  /// No description provided for @todayExpLearnTitle.
  ///
  /// In en, this message translates to:
  /// **'It learns as you log'**
  String get todayExpLearnTitle;

  /// No description provided for @todayExpLearnBody.
  ///
  /// In en, this message translates to:
  /// **'Each period you log updates the window right away.'**
  String get todayExpLearnBody;

  /// No description provided for @todayExpDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Estimates only, not medical advice or a method of contraception.'**
  String get todayExpDisclaimer;

  /// No description provided for @todayPlanTitle.
  ///
  /// In en, this message translates to:
  /// **'Your daily plan'**
  String get todayPlanTitle;

  /// No description provided for @todayPlanEnergyQ.
  ///
  /// In en, this message translates to:
  /// **'How is your energy?'**
  String get todayPlanEnergyQ;

  /// No description provided for @todayPlanLow.
  ///
  /// In en, this message translates to:
  /// **'Low'**
  String get todayPlanLow;

  /// No description provided for @todayPlanSteady.
  ///
  /// In en, this message translates to:
  /// **'Steady'**
  String get todayPlanSteady;

  /// No description provided for @todayPlanHigh.
  ///
  /// In en, this message translates to:
  /// **'High'**
  String get todayPlanHigh;

  /// No description provided for @todayPlanMove.
  ///
  /// In en, this message translates to:
  /// **'Move · {minutes} min'**
  String todayPlanMove(int minutes);

  /// No description provided for @todayPlanMeal.
  ///
  /// In en, this message translates to:
  /// **'Meal idea'**
  String get todayPlanMeal;

  /// No description provided for @todayPlanCare.
  ///
  /// In en, this message translates to:
  /// **'Self-care'**
  String get todayPlanCare;

  /// No description provided for @todayPlanSwap.
  ///
  /// In en, this message translates to:
  /// **'Swap {title}'**
  String todayPlanSwap(String title);

  /// No description provided for @todayPlanStop.
  ///
  /// In en, this message translates to:
  /// **'Stop if anything hurts.'**
  String get todayPlanStop;

  /// No description provided for @todayPlanUndone.
  ///
  /// In en, this message translates to:
  /// **'Mark as unfinished'**
  String get todayPlanUndone;

  /// No description provided for @todayPlanDone.
  ///
  /// In en, this message translates to:
  /// **'Mark done'**
  String get todayPlanDone;

  /// No description provided for @todayIdeaMoveStrollTitle.
  ///
  /// In en, this message translates to:
  /// **'An easy outdoor stroll'**
  String get todayIdeaMoveStrollTitle;

  /// No description provided for @todayIdeaMoveStrollSteps.
  ///
  /// In en, this message translates to:
  /// **'Choose a flat route. Walk at a relaxed pace, then ease back for the last few minutes.'**
  String get todayIdeaMoveStrollSteps;

  /// No description provided for @todayIdeaMoveChairTitle.
  ///
  /// In en, this message translates to:
  /// **'Gentle chair mobility'**
  String get todayIdeaMoveChairTitle;

  /// No description provided for @todayIdeaMoveChairSteps.
  ///
  /// In en, this message translates to:
  /// **'Sit comfortably, roll your shoulders and circle your ankles. Alternate slow seated marches with breaks.'**
  String get todayIdeaMoveChairSteps;

  /// No description provided for @todayIdeaMoveLoopTitle.
  ///
  /// In en, this message translates to:
  /// **'Your neighborhood loop'**
  String get todayIdeaMoveLoopTitle;

  /// No description provided for @todayIdeaMoveLoopSteps.
  ///
  /// In en, this message translates to:
  /// **'Start with an easy walk. Pick up the pace until it feels comfortable, then finish slowly.'**
  String get todayIdeaMoveLoopSteps;

  /// No description provided for @todayIdeaMoveStretchTitle.
  ///
  /// In en, this message translates to:
  /// **'A standing stretch break'**
  String get todayIdeaMoveStretchTitle;

  /// No description provided for @todayIdeaMoveStretchSteps.
  ///
  /// In en, this message translates to:
  /// **'March gently in place. Alternate side reaches and gentle calf stretches, pausing between movements.'**
  String get todayIdeaMoveStretchSteps;

  /// No description provided for @todayIdeaMoveBriskTitle.
  ///
  /// In en, this message translates to:
  /// **'Brisk walking intervals'**
  String get todayIdeaMoveBriskTitle;

  /// No description provided for @todayIdeaMoveBriskSteps.
  ///
  /// In en, this message translates to:
  /// **'Walk easily to warm up. Alternate a minute of brisk walking with a minute at an easy pace. Cool down slowly.'**
  String get todayIdeaMoveBriskSteps;

  /// No description provided for @todayIdeaMoveCircuitTitle.
  ///
  /// In en, this message translates to:
  /// **'A living-room circuit'**
  String get todayIdeaMoveCircuitTitle;

  /// No description provided for @todayIdeaMoveCircuitSteps.
  ///
  /// In en, this message translates to:
  /// **'Warm up with easy marching. Alternate chair sit-to-stands, wall push-ups and side steps, resting between rounds.'**
  String get todayIdeaMoveCircuitSteps;

  /// No description provided for @todayIdeaMealChickpeaTitle.
  ///
  /// In en, this message translates to:
  /// **'Lemon chickpea bowl'**
  String get todayIdeaMealChickpeaTitle;

  /// No description provided for @todayIdeaMealChickpeaSteps.
  ///
  /// In en, this message translates to:
  /// **'Rinse chickpeas and slice cucumber. Toss with cooked rice, lemon juice and olive oil.'**
  String get todayIdeaMealChickpeaSteps;

  /// No description provided for @todayIdeaMealOatsTitle.
  ///
  /// In en, this message translates to:
  /// **'Peanut butter oats'**
  String get todayIdeaMealOatsTitle;

  /// No description provided for @todayIdeaMealOatsSteps.
  ///
  /// In en, this message translates to:
  /// **'Simmer rolled oats in water until soft. Stir in peanut butter and top with sliced banana.'**
  String get todayIdeaMealOatsSteps;

  /// No description provided for @todayIdeaMealLentilTitle.
  ///
  /// In en, this message translates to:
  /// **'Tomato lentil toast'**
  String get todayIdeaMealLentilTitle;

  /// No description provided for @todayIdeaMealLentilSteps.
  ///
  /// In en, this message translates to:
  /// **'Warm cooked lentils with chopped tomatoes. Spoon over toasted bread and add fresh herbs.'**
  String get todayIdeaMealLentilSteps;

  /// No description provided for @todayIdeaMealAvocadoTitle.
  ///
  /// In en, this message translates to:
  /// **'Avocado lime toast'**
  String get todayIdeaMealAvocadoTitle;

  /// No description provided for @todayIdeaMealAvocadoSteps.
  ///
  /// In en, this message translates to:
  /// **'Mash avocado with lime juice. Spread onto toast and top with sliced tomatoes.'**
  String get todayIdeaMealAvocadoSteps;

  /// No description provided for @todayIdeaMealYogurtTitle.
  ///
  /// In en, this message translates to:
  /// **'Yogurt and berry bowl'**
  String get todayIdeaMealYogurtTitle;

  /// No description provided for @todayIdeaMealYogurtSteps.
  ///
  /// In en, this message translates to:
  /// **'Spoon plain yogurt into a bowl. Add berries, oats and a sprinkle of cinnamon.'**
  String get todayIdeaMealYogurtSteps;

  /// No description provided for @todayIdeaMealTunaTitle.
  ///
  /// In en, this message translates to:
  /// **'Tuna and cucumber wrap'**
  String get todayIdeaMealTunaTitle;

  /// No description provided for @todayIdeaMealTunaSteps.
  ///
  /// In en, this message translates to:
  /// **'Mix canned tuna with lemon juice and olive oil. Add sliced cucumber and roll in a tortilla.'**
  String get todayIdeaMealTunaSteps;

  /// No description provided for @todayIdeaCareOutsideTitle.
  ///
  /// In en, this message translates to:
  /// **'A quiet minute outside'**
  String get todayIdeaCareOutsideTitle;

  /// No description provided for @todayIdeaCareOutsideSteps.
  ///
  /// In en, this message translates to:
  /// **'Step outside or sit by a window. Notice three sounds around you and let your shoulders relax.'**
  String get todayIdeaCareOutsideSteps;

  /// No description provided for @todayIdeaCareEveningTitle.
  ///
  /// In en, this message translates to:
  /// **'Set up a restful evening'**
  String get todayIdeaCareEveningTitle;

  /// No description provided for @todayIdeaCareEveningSteps.
  ///
  /// In en, this message translates to:
  /// **'Choose a wind-down time. Set aside something comforting to read and dim a nearby light.'**
  String get todayIdeaCareEveningSteps;

  /// No description provided for @todayIdeaCarePauseTitle.
  ///
  /// In en, this message translates to:
  /// **'Pause between tasks'**
  String get todayIdeaCarePauseTitle;

  /// No description provided for @todayIdeaCarePauseSteps.
  ///
  /// In en, this message translates to:
  /// **'Put your phone aside, take a comfortable seat and give yourself a minute before starting your next task.'**
  String get todayIdeaCarePauseSteps;

  /// No description provided for @todayPregJournal.
  ///
  /// In en, this message translates to:
  /// **'Your pregnancy journal'**
  String get todayPregJournal;

  /// No description provided for @todayPregDueToday.
  ///
  /// In en, this message translates to:
  /// **'Your due date is today'**
  String get todayPregDueToday;

  /// No description provided for @todayPregTimeline.
  ///
  /// In en, this message translates to:
  /// **'Your pregnancy timeline'**
  String get todayPregTimeline;

  /// No description provided for @todayPregDaysLeft.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{1 day until your due date} other{{days} days until your due date}}'**
  String todayPregDaysLeft(int days);

  /// No description provided for @todayPregDueDate.
  ///
  /// In en, this message translates to:
  /// **'Estimated due date · {date}'**
  String todayPregDueDate(String date);

  /// No description provided for @todayPregDueHelp.
  ///
  /// In en, this message translates to:
  /// **'Estimated due date'**
  String get todayPregDueHelp;

  /// No description provided for @todayPregAddDue.
  ///
  /// In en, this message translates to:
  /// **'Add estimated due date'**
  String get todayPregAddDue;

  /// No description provided for @todayPregEditDue.
  ///
  /// In en, this message translates to:
  /// **'Edit due date'**
  String get todayPregEditDue;

  /// No description provided for @todayPregClear.
  ///
  /// In en, this message translates to:
  /// **'Clear date'**
  String get todayPregClear;

  /// No description provided for @calGoToday.
  ///
  /// In en, this message translates to:
  /// **'Go to today'**
  String get calGoToday;

  /// No description provided for @calMonth.
  ///
  /// In en, this message translates to:
  /// **'Month'**
  String get calMonth;

  /// No description provided for @calYear.
  ///
  /// In en, this message translates to:
  /// **'Year'**
  String get calYear;

  /// No description provided for @calPrevMonth.
  ///
  /// In en, this message translates to:
  /// **'Previous month'**
  String get calPrevMonth;

  /// No description provided for @calNextMonth.
  ///
  /// In en, this message translates to:
  /// **'Next month'**
  String get calNextMonth;

  /// No description provided for @calPrevYear.
  ///
  /// In en, this message translates to:
  /// **'Previous year'**
  String get calPrevYear;

  /// No description provided for @calNextYear.
  ///
  /// In en, this message translates to:
  /// **'Next year'**
  String get calNextYear;

  /// No description provided for @calPredictionsUpdated.
  ///
  /// In en, this message translates to:
  /// **'Predictions updated'**
  String get calPredictionsUpdated;

  /// No description provided for @calSaveError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save your period days. Try again.'**
  String get calSaveError;

  /// No description provided for @calLegendPredicted.
  ///
  /// In en, this message translates to:
  /// **'Predicted period'**
  String get calLegendPredicted;

  /// No description provided for @calLegendPossible.
  ///
  /// In en, this message translates to:
  /// **'May start (wide window)'**
  String get calLegendPossible;

  /// No description provided for @calPredictedEst.
  ///
  /// In en, this message translates to:
  /// **'Predicted period (estimate)'**
  String get calPredictedEst;

  /// No description provided for @calCycleDay.
  ///
  /// In en, this message translates to:
  /// **'Cycle day {day}'**
  String calCycleDay(int day);

  /// No description provided for @calPeriodStarted.
  ///
  /// In en, this message translates to:
  /// **'Period started'**
  String get calPeriodStarted;

  /// No description provided for @calFlow.
  ///
  /// In en, this message translates to:
  /// **'Flow: {flow}'**
  String calFlow(String flow);

  /// No description provided for @calOvulationTest.
  ///
  /// In en, this message translates to:
  /// **'Ovulation test: {result}'**
  String calOvulationTest(String result);

  /// No description provided for @calPregnancyTest.
  ///
  /// In en, this message translates to:
  /// **'Pregnancy test: {result}'**
  String calPregnancyTest(String result);

  /// No description provided for @calWater.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 glass of water} other{{count} glasses of water}}'**
  String calWater(int count);

  /// No description provided for @calFutureEmpty.
  ///
  /// In en, this message translates to:
  /// **'You can log this day when it comes.'**
  String get calFutureEmpty;

  /// No description provided for @calNothingLogged.
  ///
  /// In en, this message translates to:
  /// **'No symptoms or activities logged.'**
  String get calNothingLogged;

  /// No description provided for @calLogDay.
  ///
  /// In en, this message translates to:
  /// **'Log this day'**
  String get calLogDay;

  /// No description provided for @calEditDay.
  ///
  /// In en, this message translates to:
  /// **'Edit this day'**
  String get calEditDay;

  /// No description provided for @calStatPeriodDays.
  ///
  /// In en, this message translates to:
  /// **'Period days logged'**
  String get calStatPeriodDays;

  /// No description provided for @calStatCycles.
  ///
  /// In en, this message translates to:
  /// **'Cycles tracked'**
  String get calStatCycles;

  /// No description provided for @calNoDataBanner.
  ///
  /// In en, this message translates to:
  /// **'Log your last period to see predictions.'**
  String get calNoDataBanner;

  /// No description provided for @calTapDays.
  ///
  /// In en, this message translates to:
  /// **'Tap the days you had your period.'**
  String get calTapDays;

  /// No description provided for @calDaysSelected.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day selected} other{{count} days selected}}'**
  String calDaysSelected(int count);

  /// No description provided for @calSaving.
  ///
  /// In en, this message translates to:
  /// **'Saving…'**
  String get calSaving;

  /// No description provided for @calFooterHint.
  ///
  /// In en, this message translates to:
  /// **'Tap a day to edit it. Future days can\'t be logged yet.'**
  String get calFooterHint;

  /// No description provided for @calSemSeparator.
  ///
  /// In en, this message translates to:
  /// **', '**
  String get calSemSeparator;

  /// No description provided for @calSemLogged.
  ///
  /// In en, this message translates to:
  /// **'logged period'**
  String get calSemLogged;

  /// No description provided for @calSemPredicted.
  ///
  /// In en, this message translates to:
  /// **'predicted period'**
  String get calSemPredicted;

  /// No description provided for @calSemPossible.
  ///
  /// In en, this message translates to:
  /// **'period may start'**
  String get calSemPossible;

  /// No description provided for @calSemFertile.
  ///
  /// In en, this message translates to:
  /// **'estimated fertile window'**
  String get calSemFertile;

  /// No description provided for @calSemOvulation.
  ///
  /// In en, this message translates to:
  /// **'estimated ovulation'**
  String get calSemOvulation;

  /// No description provided for @calSemToday.
  ///
  /// In en, this message translates to:
  /// **'today'**
  String get calSemToday;

  /// No description provided for @calSemHasLog.
  ///
  /// In en, this message translates to:
  /// **'has a log'**
  String get calSemHasLog;

  /// No description provided for @calSemUnavailable.
  ///
  /// In en, this message translates to:
  /// **'unavailable'**
  String get calSemUnavailable;

  /// No description provided for @insNeeds3.
  ///
  /// In en, this message translates to:
  /// **'Needs 3 cycles'**
  String get insNeeds3;

  /// No description provided for @insVeryRegular.
  ///
  /// In en, this message translates to:
  /// **'Very regular'**
  String get insVeryRegular;

  /// No description provided for @insFairlyRegular.
  ///
  /// In en, this message translates to:
  /// **'Fairly regular'**
  String get insFairlyRegular;

  /// No description provided for @insIrregular.
  ///
  /// In en, this message translates to:
  /// **'Irregular'**
  String get insIrregular;

  /// No description provided for @insAvgCycle.
  ///
  /// In en, this message translates to:
  /// **'Average cycle'**
  String get insAvgCycle;

  /// No description provided for @insPeriodSetting.
  ///
  /// In en, this message translates to:
  /// **'Period length (setting)'**
  String get insPeriodSetting;

  /// No description provided for @insAvgPeriod.
  ///
  /// In en, this message translates to:
  /// **'Average period'**
  String get insAvgPeriod;

  /// No description provided for @insCyclesLogged.
  ///
  /// In en, this message translates to:
  /// **'Cycles logged'**
  String get insCyclesLogged;

  /// No description provided for @insRegularity.
  ///
  /// In en, this message translates to:
  /// **'Regularity'**
  String get insRegularity;

  /// No description provided for @insUnitDays.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{day} other{days}}'**
  String insUnitDays(int count);

  /// No description provided for @insLog2.
  ///
  /// In en, this message translates to:
  /// **'Log 2 periods to see your cycle length.'**
  String get insLog2;

  /// No description provided for @insUntilThen.
  ///
  /// In en, this message translates to:
  /// **'Until then, the numbers above come from your settings.'**
  String get insUntilThen;

  /// No description provided for @insTopSymptoms.
  ///
  /// In en, this message translates to:
  /// **'Most logged symptoms'**
  String get insTopSymptoms;

  /// No description provided for @insSymptomsEmpty.
  ///
  /// In en, this message translates to:
  /// **'Log your symptoms for a few days to see patterns.'**
  String get insSymptomsEmpty;

  /// No description provided for @insTopMoods.
  ///
  /// In en, this message translates to:
  /// **'Most logged moods'**
  String get insTopMoods;

  /// No description provided for @insMoodsEmpty.
  ///
  /// In en, this message translates to:
  /// **'Log your mood for a few days to see patterns.'**
  String get insMoodsEmpty;

  /// No description provided for @insDaySoFar.
  ///
  /// In en, this message translates to:
  /// **'Day {day} so far'**
  String insDaySoFar(int day);

  /// No description provided for @insYourCycles.
  ///
  /// In en, this message translates to:
  /// **'Your cycles'**
  String get insYourCycles;

  /// No description provided for @insShowFewer.
  ///
  /// In en, this message translates to:
  /// **'Show fewer'**
  String get insShowFewer;

  /// No description provided for @insSeeAll.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get insSeeAll;

  /// No description provided for @insDashHint.
  ///
  /// In en, this message translates to:
  /// **'Each dash is one day. Dark pink dashes are period days.'**
  String get insDashHint;

  /// No description provided for @insSemPeriodDays.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 period day} other{{count} period days}}'**
  String insSemPeriodDays(int count);

  /// No description provided for @insPeriodLength.
  ///
  /// In en, this message translates to:
  /// **'Period length'**
  String get insPeriodLength;

  /// No description provided for @insPeriodsLast.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{Your periods last 1 day on average} other{Your periods last {days} days on average}}'**
  String insPeriodsLast(int days);

  /// No description provided for @msgReview.
  ///
  /// In en, this message translates to:
  /// **'Review your entry'**
  String get msgReview;

  /// No description provided for @msgReviewSub.
  ///
  /// In en, this message translates to:
  /// **'Open the mood and symptoms you recorded today.'**
  String get msgReviewSub;

  /// No description provided for @msgCheckin.
  ///
  /// In en, this message translates to:
  /// **'Your daily check-in'**
  String get msgCheckin;

  /// No description provided for @msgCheckinSub.
  ///
  /// In en, this message translates to:
  /// **'Record how you feel today.'**
  String get msgCheckinSub;

  /// No description provided for @msgCalendar.
  ///
  /// In en, this message translates to:
  /// **'Your cycle calendar'**
  String get msgCalendar;

  /// No description provided for @msgCalendarSub.
  ///
  /// In en, this message translates to:
  /// **'Browse previous days and edit an entry.'**
  String get msgCalendarSub;

  /// No description provided for @msgGuides.
  ///
  /// In en, this message translates to:
  /// **'Guides for your day'**
  String get msgGuides;

  /// No description provided for @msgGuidesSub.
  ///
  /// In en, this message translates to:
  /// **'Read about your calendar, movement and meals.'**
  String get msgGuidesSub;

  /// No description provided for @tdAskDefault.
  ///
  /// In en, this message translates to:
  /// **'Why do you feel like this today? Ask Petaly'**
  String get tdAskDefault;

  /// No description provided for @tdAskPeriodQ.
  ///
  /// In en, this message translates to:
  /// **'What can help me feel better during my period?'**
  String get tdAskPeriodQ;

  /// No description provided for @tdLogSymptoms.
  ///
  /// In en, this message translates to:
  /// **'Log your symptoms'**
  String get tdLogSymptoms;

  /// No description provided for @tdLoggedToday.
  ///
  /// In en, this message translates to:
  /// **'Logged today'**
  String get tdLoggedToday;

  /// No description provided for @tdSymptomsToExpect.
  ///
  /// In en, this message translates to:
  /// **'Symptoms to expect'**
  String get tdSymptomsToExpect;

  /// No description provided for @tdChanceTitle.
  ///
  /// In en, this message translates to:
  /// **'Chance of pregnancy today'**
  String get tdChanceTitle;

  /// No description provided for @tdChanceLow.
  ///
  /// In en, this message translates to:
  /// **'Low'**
  String get tdChanceLow;

  /// No description provided for @tdChanceMedium.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get tdChanceMedium;

  /// No description provided for @tdChanceHigh.
  ///
  /// In en, this message translates to:
  /// **'High'**
  String get tdChanceHigh;

  /// No description provided for @tdChanceLowBody.
  ///
  /// In en, this message translates to:
  /// **'You are outside your estimated fertile window. The chance is lower, but never zero.'**
  String get tdChanceLowBody;

  /// No description provided for @tdChanceHighBody.
  ///
  /// In en, this message translates to:
  /// **'You are in your estimated fertile window. Sperm can live up to 5 days, and the egg about 1 day after ovulation.'**
  String get tdChanceHighBody;

  /// No description provided for @tdStEstimateT.
  ///
  /// In en, this message translates to:
  /// **'Only an estimate'**
  String get tdStEstimateT;

  /// No description provided for @tdStEstimateB.
  ///
  /// In en, this message translates to:
  /// **'These days are estimated from your own logs and can be wrong. Petaly is not a form of contraception.'**
  String get tdStEstimateB;

  /// No description provided for @tdStMen1T.
  ///
  /// In en, this message translates to:
  /// **'During your period'**
  String get tdStMen1T;

  /// No description provided for @tdStMen1B.
  ///
  /// In en, this message translates to:
  /// **'Cramps, low energy and lower back pain are common in the first days, as the uterus sheds its lining.'**
  String get tdStMen1B;

  /// No description provided for @tdStMen2T.
  ///
  /// In en, this message translates to:
  /// **'What can help'**
  String get tdStMen2T;

  /// No description provided for @tdStMen2B.
  ///
  /// In en, this message translates to:
  /// **'Warmth on your belly, gentle movement, enough water and iron-rich food like lentils or spinach.'**
  String get tdStMen2B;

  /// No description provided for @tdStMen3T.
  ///
  /// In en, this message translates to:
  /// **'When to see a doctor'**
  String get tdStMen3T;

  /// No description provided for @tdStMen3B.
  ///
  /// In en, this message translates to:
  /// **'If you soak a pad or tampon every hour for several hours, have severe pain, or feel faint, talk to a doctor.'**
  String get tdStMen3B;

  /// No description provided for @tdStFol1T.
  ///
  /// In en, this message translates to:
  /// **'Energy coming back'**
  String get tdStFol1T;

  /// No description provided for @tdStFol1B.
  ///
  /// In en, this message translates to:
  /// **'Estrogen rises after your period. Many people feel lighter, more focused and more social.'**
  String get tdStFol1B;

  /// No description provided for @tdStFol2T.
  ///
  /// In en, this message translates to:
  /// **'Skin and mood'**
  String get tdStFol2T;

  /// No description provided for @tdStFol2B.
  ///
  /// In en, this message translates to:
  /// **'Skin often looks clearer and mood feels steadier in this phase.'**
  String get tdStFol2B;

  /// No description provided for @tdStFol3T.
  ///
  /// In en, this message translates to:
  /// **'Make the most of it'**
  String get tdStFol3T;

  /// No description provided for @tdStFol3B.
  ///
  /// In en, this message translates to:
  /// **'A good time to start a new habit or a harder workout, if you feel like it.'**
  String get tdStFol3B;

  /// No description provided for @tdStFer1T.
  ///
  /// In en, this message translates to:
  /// **'Your fertile days'**
  String get tdStFer1T;

  /// No description provided for @tdStFer1B.
  ///
  /// In en, this message translates to:
  /// **'Discharge may become clearer and more slippery, and desire may rise.'**
  String get tdStFer1B;

  /// No description provided for @tdStFer2T.
  ///
  /// In en, this message translates to:
  /// **'Small signs'**
  String get tdStFer2T;

  /// No description provided for @tdStFer2B.
  ///
  /// In en, this message translates to:
  /// **'Some feel mild bloating, breast tenderness or a short twinge on one side of the lower belly.'**
  String get tdStFer2B;

  /// No description provided for @tdStOvu1T.
  ///
  /// In en, this message translates to:
  /// **'Around ovulation'**
  String get tdStOvu1T;

  /// No description provided for @tdStOvu1B.
  ///
  /// In en, this message translates to:
  /// **'An egg is released. Some feel a short twinge on one side of the lower belly.'**
  String get tdStOvu1B;

  /// No description provided for @tdStOvu2T.
  ///
  /// In en, this message translates to:
  /// **'Body signs'**
  String get tdStOvu2T;

  /// No description provided for @tdStOvu2B.
  ///
  /// In en, this message translates to:
  /// **'Clear, stretchy discharge is common, and body temperature rises slightly afterwards.'**
  String get tdStOvu2B;

  /// No description provided for @tdStLut1T.
  ///
  /// In en, this message translates to:
  /// **'Before your period'**
  String get tdStLut1T;

  /// No description provided for @tdStLut1B.
  ///
  /// In en, this message translates to:
  /// **'Progesterone rises, then both hormones drop. Bloating, cravings, tender breasts and mood changes are common.'**
  String get tdStLut1B;

  /// No description provided for @tdStLut2T.
  ///
  /// In en, this message translates to:
  /// **'What can help'**
  String get tdStLut2T;

  /// No description provided for @tdStLut2B.
  ///
  /// In en, this message translates to:
  /// **'Regular meals, less salt and caffeine, good sleep and gentle movement can ease PMS.'**
  String get tdStLut2B;

  /// No description provided for @tdStLut3T.
  ///
  /// In en, this message translates to:
  /// **'When to see a doctor'**
  String get tdStLut3T;

  /// No description provided for @tdStLut3B.
  ///
  /// In en, this message translates to:
  /// **'If mood changes are very strong or get in the way of daily life, talk to a doctor. Help exists.'**
  String get tdStLut3B;

  /// No description provided for @tdStoryClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get tdStoryClose;

  /// No description provided for @tdStoryNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get tdStoryNext;

  /// No description provided for @tdStoryPrev.
  ///
  /// In en, this message translates to:
  /// **'Previous'**
  String get tdStoryPrev;

  /// No description provided for @tdStoryAsk.
  ///
  /// In en, this message translates to:
  /// **'Ask Petaly about it'**
  String get tdStoryAsk;

  /// No description provided for @tdMyCycles.
  ///
  /// In en, this message translates to:
  /// **'My cycles'**
  String get tdMyCycles;

  /// No description provided for @tdPrevCycle.
  ///
  /// In en, this message translates to:
  /// **'Previous cycle length'**
  String get tdPrevCycle;

  /// No description provided for @tdPrevPeriod.
  ///
  /// In en, this message translates to:
  /// **'Previous period length'**
  String get tdPrevPeriod;

  /// No description provided for @tdNormal.
  ///
  /// In en, this message translates to:
  /// **'Normal'**
  String get tdNormal;

  /// No description provided for @tdOutside.
  ///
  /// In en, this message translates to:
  /// **'Outside the usual range'**
  String get tdOutside;

  /// No description provided for @tdRangesNote.
  ///
  /// In en, this message translates to:
  /// **'Usual ranges: cycle 21–35 days, period 2–7 days. Education only, not a diagnosis.'**
  String get tdRangesNote;

  /// No description provided for @tdCyclesEmpty.
  ///
  /// In en, this message translates to:
  /// **'Log two periods to see your cycle length here.'**
  String get tdCyclesEmpty;

  /// No description provided for @tdLogPast.
  ///
  /// In en, this message translates to:
  /// **'Log past periods'**
  String get tdLogPast;

  /// No description provided for @tdAskSymptom.
  ///
  /// In en, this message translates to:
  /// **'{symptom} today? Ask Petaly why'**
  String tdAskSymptom(String symptom);

  /// No description provided for @tdAskSymptomQ.
  ///
  /// In en, this message translates to:
  /// **'I logged {symptom} today. Why might that be, and what can help?'**
  String tdAskSymptomQ(String symptom);

  /// No description provided for @tdAskPeriod.
  ///
  /// In en, this message translates to:
  /// **'Day {day} of your period? Ask Petaly what helps'**
  String tdAskPeriod(int day);

  /// No description provided for @tdStoryOf.
  ///
  /// In en, this message translates to:
  /// **'Story {index} of {total}'**
  String tdStoryOf(int index, int total);

  /// No description provided for @tdGreetMorning.
  ///
  /// In en, this message translates to:
  /// **'Good morning'**
  String get tdGreetMorning;

  /// No description provided for @tdGreetAfternoon.
  ///
  /// In en, this message translates to:
  /// **'Good afternoon'**
  String get tdGreetAfternoon;

  /// No description provided for @tdGreetEvening.
  ///
  /// In en, this message translates to:
  /// **'Good evening'**
  String get tdGreetEvening;

  /// No description provided for @tdGreetName.
  ///
  /// In en, this message translates to:
  /// **'{greeting}, {name}'**
  String tdGreetName(String greeting, String name);

  /// No description provided for @tdNoteTitle.
  ///
  /// In en, this message translates to:
  /// **'Petaly’s note'**
  String get tdNoteTitle;

  /// No description provided for @tdFeelTitle.
  ///
  /// In en, this message translates to:
  /// **'How do you feel today?'**
  String get tdFeelTitle;

  /// No description provided for @tdFeelSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved for today'**
  String get tdFeelSaved;

  /// No description provided for @tdAskWhy.
  ///
  /// In en, this message translates to:
  /// **'Ask Petaly why'**
  String get tdAskWhy;

  /// No description provided for @tdAskPill.
  ///
  /// In en, this message translates to:
  /// **'Ask Petaly anything'**
  String get tdAskPill;

  /// No description provided for @tdCycleDay.
  ///
  /// In en, this message translates to:
  /// **'Cycle day {day}'**
  String tdCycleDay(int day);

  /// No description provided for @tdPhaseTrack.
  ///
  /// In en, this message translates to:
  /// **'Your cycle phases'**
  String get tdPhaseTrack;

  /// No description provided for @tdPhPeriod.
  ///
  /// In en, this message translates to:
  /// **'Period'**
  String get tdPhPeriod;

  /// No description provided for @tdPhFollicular.
  ///
  /// In en, this message translates to:
  /// **'Follicular'**
  String get tdPhFollicular;

  /// No description provided for @tdPhOvulation.
  ///
  /// In en, this message translates to:
  /// **'Ovulation'**
  String get tdPhOvulation;

  /// No description provided for @tdPhLuteal.
  ///
  /// In en, this message translates to:
  /// **'Luteal'**
  String get tdPhLuteal;

  /// No description provided for @ttcFertileTitle.
  ///
  /// In en, this message translates to:
  /// **'Your fertile window is open'**
  String get ttcFertileTitle;

  /// No description provided for @ttcFertileBody.
  ///
  /// In en, this message translates to:
  /// **'These are your best days to try. Ovulation tests can show the hormone surge 24 to 36 hours before ovulation.'**
  String get ttcFertileBody;

  /// No description provided for @ttcSoonBody.
  ///
  /// In en, this message translates to:
  /// **'Start ovulation tests a few days before, at the same time each day.'**
  String get ttcSoonBody;

  /// No description provided for @ttcTestInBody.
  ///
  /// In en, this message translates to:
  /// **'Tests are most reliable from the day your period is due, unless your period starts first.'**
  String get ttcTestInBody;

  /// No description provided for @ttcTestNow.
  ///
  /// In en, this message translates to:
  /// **'You can take a pregnancy test now'**
  String get ttcTestNow;

  /// No description provided for @ttcTestNowBody.
  ///
  /// In en, this message translates to:
  /// **'Your period is due. Most tests are reliable from today, and morning urine gives the clearest result.'**
  String get ttcTestNowBody;

  /// No description provided for @ttcPositiveTitle.
  ///
  /// In en, this message translates to:
  /// **'A positive pregnancy test?'**
  String get ttcPositiveTitle;

  /// No description provided for @ttcPositiveBody.
  ///
  /// In en, this message translates to:
  /// **'Congratulations! Even a faint line usually means pregnant. Book an appointment to confirm, and let Petaly follow your pregnancy.'**
  String get ttcPositiveBody;

  /// No description provided for @ttcSwitch.
  ///
  /// In en, this message translates to:
  /// **'Switch to pregnancy mode'**
  String get ttcSwitch;

  /// No description provided for @ttcLogOvu.
  ///
  /// In en, this message translates to:
  /// **'Log ovulation test'**
  String get ttcLogOvu;

  /// No description provided for @ttcLogPreg.
  ///
  /// In en, this message translates to:
  /// **'Log pregnancy test'**
  String get ttcLogPreg;

  /// No description provided for @ttcStripTitle.
  ///
  /// In en, this message translates to:
  /// **'Read your ovulation test'**
  String get ttcStripTitle;

  /// No description provided for @ttcStripHint.
  ///
  /// In en, this message translates to:
  /// **'Slide until the test line looks like the one on your strip.'**
  String get ttcStripHint;

  /// No description provided for @ttcControl.
  ///
  /// In en, this message translates to:
  /// **'Control line'**
  String get ttcControl;

  /// No description provided for @ttcTestLine.
  ///
  /// In en, this message translates to:
  /// **'Test line'**
  String get ttcTestLine;

  /// No description provided for @ttcStripNeg.
  ///
  /// In en, this message translates to:
  /// **'Lighter than the control line: negative.'**
  String get ttcStripNeg;

  /// No description provided for @ttcStripClose.
  ///
  /// In en, this message translates to:
  /// **'Almost as dark: your surge may be starting. Test again later today.'**
  String get ttcStripClose;

  /// No description provided for @ttcStripPos.
  ///
  /// In en, this message translates to:
  /// **'As dark or darker: positive. Ovulation is likely in the next 24 to 36 hours.'**
  String get ttcStripPos;

  /// No description provided for @ttcStripDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get ttcStripDone;

  /// No description provided for @ttcReadStrip.
  ///
  /// In en, this message translates to:
  /// **'Read my strip'**
  String get ttcReadStrip;

  /// No description provided for @ttcSoonTitle.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{Fertile window tomorrow} other{Fertile window in {days} days}}'**
  String ttcSoonTitle(int days);

  /// No description provided for @ttcTestIn.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{Time for a pregnancy test tomorrow} other{Time for a pregnancy test in {days} days}}'**
  String ttcTestIn(int days);

  /// No description provided for @ttcTests.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No ovulation test this cycle yet} =1{1 ovulation test this cycle} other{{count} ovulation tests this cycle}}'**
  String ttcTests(int count);

  /// No description provided for @ttcLhPositive.
  ///
  /// In en, this message translates to:
  /// **'Positive on {date}. Ovulation usually follows within 1 to 2 days (estimate).'**
  String ttcLhPositive(String date);

  /// No description provided for @wrTitle.
  ///
  /// In en, this message translates to:
  /// **'Your weekly report'**
  String get wrTitle;

  /// No description provided for @wrLockedBody.
  ///
  /// In en, this message translates to:
  /// **'Every week, Petaly reads your logs and writes a short, personal summary: what changed, what stood out, and one tip for the week ahead.'**
  String get wrLockedBody;

  /// No description provided for @wrCreate.
  ///
  /// In en, this message translates to:
  /// **'Write my report'**
  String get wrCreate;

  /// No description provided for @wrWriting.
  ///
  /// In en, this message translates to:
  /// **'Petaly is writing your report…'**
  String get wrWriting;

  /// No description provided for @wrNotEnough.
  ///
  /// In en, this message translates to:
  /// **'Log at least 2 days this week to get your report.'**
  String get wrNotEnough;

  /// No description provided for @wrUpdate.
  ///
  /// In en, this message translates to:
  /// **'Update the report'**
  String get wrUpdate;

  /// No description provided for @wrNote.
  ///
  /// In en, this message translates to:
  /// **'Written by AI from your logs. Education only, not medical advice.'**
  String get wrNote;

  /// No description provided for @wrWeekOf.
  ///
  /// In en, this message translates to:
  /// **'Week of {date}'**
  String wrWeekOf(String date);

  /// No description provided for @wgEmpty.
  ///
  /// In en, this message translates to:
  /// **'Open Petaly to log your period'**
  String get wgEmpty;

  /// No description provided for @wgUpdate.
  ///
  /// In en, this message translates to:
  /// **'Open Petaly to update'**
  String get wgUpdate;

  /// No description provided for @wgPeriodToday.
  ///
  /// In en, this message translates to:
  /// **'Period may start today'**
  String get wgPeriodToday;

  /// No description provided for @wgDiscreetToday.
  ///
  /// In en, this message translates to:
  /// **'Next: today'**
  String get wgDiscreetToday;

  /// No description provided for @wgEnergy.
  ///
  /// In en, this message translates to:
  /// **'Plan your day with your energy'**
  String get wgEnergy;

  /// No description provided for @wgName.
  ///
  /// In en, this message translates to:
  /// **'Your cycle today'**
  String get wgName;

  /// No description provided for @wgDescription.
  ///
  /// In en, this message translates to:
  /// **'Cycle day, phase and next period at a glance.'**
  String get wgDescription;

  /// No description provided for @wgDay.
  ///
  /// In en, this message translates to:
  /// **'Day {day}'**
  String wgDay(int day);

  /// No description provided for @wgPeriodIn.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{Period in 1 day} other{Period in {days} days}}'**
  String wgPeriodIn(int days);

  /// No description provided for @wgDiscreetIn.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{Next in 1 day} other{Next in {days} days}}'**
  String wgDiscreetIn(int days);

  /// No description provided for @wgPeriodDay.
  ///
  /// In en, this message translates to:
  /// **'Period · day {day}'**
  String wgPeriodDay(int day);

  /// No description provided for @wgLate.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{Period 1 day late} other{Period {days} days late}}'**
  String wgLate(int days);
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
    'de',
    'en',
    'es',
    'fr',
    'it',
    'nb',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'it':
      return AppLocalizationsIt();
    case 'nb':
      return AppLocalizationsNb();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
