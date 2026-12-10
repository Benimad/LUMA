// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get accTitle => 'Account & backup';

  @override
  String get accRowSignedOut => 'Back up your data';

  @override
  String get accHeroTitle => 'Keep your data safe';

  @override
  String get accHeroBody =>
      'Petaly works without an account, and your data stays on this phone. Sign in to keep a private backup and get everything back on a new phone.';

  @override
  String get accPrivacy =>
      'Only your account can read your backup, and you can delete it anytime.';

  @override
  String get accApple => 'Continue with Apple';

  @override
  String get accGoogle => 'Continue with Google';

  @override
  String get accOr => 'or';

  @override
  String get accEmailHint => 'Your email';

  @override
  String get accSendLink => 'Email me a sign-in link';

  @override
  String get accEmailInvalid => 'Enter a valid email address.';

  @override
  String get accSentTitle => 'Check your email';

  @override
  String get accResend => 'Send again';

  @override
  String get accUseOther => 'Use another email';

  @override
  String get accBackupTitle => 'Backup';

  @override
  String get accNever => 'Not backed up yet';

  @override
  String get accSaving => 'Backing up…';

  @override
  String get accFailed => 'Backup failed. Check your connection and try again.';

  @override
  String get accAuto => 'Automatic backup';

  @override
  String get accAutoHint => 'A few seconds after each change.';

  @override
  String get accBackUpNow => 'Back up now';

  @override
  String get accRestore => 'Restore from backup';

  @override
  String get accRestoreTitle => 'Restore your backup?';

  @override
  String get accRestoreBody =>
      'The data on this phone will be replaced by your account’s backup.';

  @override
  String get accRestoreConfirm => 'Restore';

  @override
  String get accSignOut => 'Sign out';

  @override
  String get accSignOutHint => 'Your data stays on this phone.';

  @override
  String get accDelete => 'Delete account';

  @override
  String get accDeleteTitle => 'Delete your account?';

  @override
  String get accDeleteBody =>
      'This deletes your account and its backup for good. The data on this phone stays.';

  @override
  String get accDeleted => 'Your account was deleted.';

  @override
  String get accSignedOutToast =>
      'Signed out. Your data is still on this phone.';

  @override
  String get accRestored => 'Your backup is restored.';

  @override
  String get accBackedUp => 'Backed up.';

  @override
  String get accChoiceTitle => 'A backup was found';

  @override
  String get accUseBackup => 'Use the backup';

  @override
  String get accKeepPhone => 'Keep this phone’s data';

  @override
  String get accKeepPhoneHint =>
      'The backup will be replaced by this phone’s data.';

  @override
  String get accErrUnavailable => 'Accounts aren’t available in this version.';

  @override
  String get accErrOffline =>
      'Can’t connect. Check your internet and try again.';

  @override
  String get accErrFailed => 'Something went wrong. Please try again.';

  @override
  String get accCancel => 'Cancel';

  @override
  String accSentBody(String email) {
    return 'We sent a sign-in link to $email. Open it on this phone to sign in. It may take a minute.';
  }

  @override
  String accSignedInAs(String name) {
    return 'Signed in as $name';
  }

  @override
  String accLast(String time) {
    return 'Last backup: $time';
  }

  @override
  String accChoiceBody(String date) {
    return 'Your account has a backup from $date, and this phone has data too. Which one do you want to keep?';
  }

  @override
  String get advTitle => 'Daily advice';

  @override
  String get advSubtitle =>
      'Short, plain reads about your cycle and your body.';

  @override
  String get advSearchHint => 'Search articles';

  @override
  String get advClearSearch => 'Clear search';

  @override
  String get advAll => 'All';

  @override
  String get advSaved => 'Saved';

  @override
  String get advGettingStarted => 'Getting started';

  @override
  String get advSeeAll => 'See all';

  @override
  String advSeeAllIn(String section) {
    return 'See all in $section';
  }

  @override
  String advFeatured(String category) {
    return 'Featured · $category';
  }

  @override
  String advFeaturedLabel(String title) {
    return 'Featured: $title';
  }

  @override
  String get advRead => 'Read';

  @override
  String advReadingTime(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes min read',
    );
    return '$_temp0';
  }

  @override
  String advReadingTimeLong(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minute read',
      one: '1 minute read',
    );
    return '$_temp0';
  }

  @override
  String advArticleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count articles',
      one: '1 article',
    );
    return '$_temp0';
  }

  @override
  String advNoMatchTitle(String query) {
    return 'No articles match \"$query\".';
  }

  @override
  String get advNoMatchHint =>
      'Try another word, like cramps, sleep or ovulation.';

  @override
  String get advSavedEmptyTitle => 'Nothing saved yet.';

  @override
  String get advSavedEmptyHint =>
      'Tap the bookmark at the top of any article to keep it here for later.';

  @override
  String get advSaveArticle => 'Save article';

  @override
  String get advRemoveSaved => 'Remove from saved';

  @override
  String get advDoctorTitle => 'When to see a doctor';

  @override
  String get advSources => 'Sources';

  @override
  String get advEducationNote =>
      'Education only, not medical advice. If something worries you, talk to a doctor or nurse.';

  @override
  String get advKeepReading => 'Keep reading';

  @override
  String get advCatCycle => 'Your cycle';

  @override
  String get advCatPeriods => 'Periods';

  @override
  String get advCatSymptoms => 'Symptoms & body';

  @override
  String get advCatFertility => 'Fertility & trying';

  @override
  String get advCatPregnancy => 'Pregnancy basics';

  @override
  String get advCatMind => 'Mind & mood';

  @override
  String get advCatNutrition => 'Nutrition & movement';

  @override
  String get advCatApp => 'Using Petaly';

  @override
  String get askTitle => 'Ask Petaly';

  @override
  String get askIntro =>
      'Why do you feel like this today? Answers based on your own logs.';

  @override
  String get askEducation => 'Education only, not medical advice.';

  @override
  String get askSuggestToday => 'Why do I feel like this today?';

  @override
  String get askSuggestTired => 'Why am I so tired?';

  @override
  String get askSuggestNormal => 'What’s normal during my cycle?';

  @override
  String get askSuggestCravings => 'Why do I get cravings before my period?';

  @override
  String get askHint => 'Ask about your body or your cycle…';

  @override
  String get askSend => 'Send';

  @override
  String get askThinking => 'Petaly is thinking… this can take up to a minute.';

  @override
  String get askConsentTitle => 'Before your first question';

  @override
  String get askConsentBody =>
      'To answer, Petaly sends your question and a summary of your logs (cycle day and phase, cycle lengths, and what you logged in the last 7 days, such as flow, symptoms, moods and habits) to an AI service run by Google. Never your name, notes, sex or weight. Petaly stores nothing. Answers are education only, not medical advice.';

  @override
  String get askConsentAgree => 'I agree';

  @override
  String get askConsentNotNow => 'Not now';

  @override
  String get askLimit =>
      'You’ve used today’s free questions. Come back tomorrow.';

  @override
  String get askErrNotConfigured =>
      'The assistant isn’t ready yet. Please try again later.';

  @override
  String get askErrBusy =>
      'Lots of questions right now. Try again in a minute.';

  @override
  String get askErrOffline =>
      'Can’t reach the assistant. Check your connection.';

  @override
  String get askErrFailed => 'Something went wrong. Please try again.';

  @override
  String get askNewChat => 'New conversation';

  @override
  String get askNotSaved => 'This conversation is not saved.';

  @override
  String askLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count free questions left today',
      one: '1 free question left today',
    );
    return '$_temp0';
  }

  @override
  String get bdEnergy => 'Energy';

  @override
  String get bdSleep => 'Sleep';

  @override
  String get bdMood => 'Mood';

  @override
  String get bdFromLog => 'From your log';

  @override
  String get bdEnergyV0 => 'Lower';

  @override
  String get bdEnergyV1 => 'Rising';

  @override
  String get bdEnergyV2 => 'At its peak';

  @override
  String get bdEnergyV3 => 'Winding down';

  @override
  String get bdSleepV0 => 'Needs more rest';

  @override
  String get bdSleepV1 => 'Restful';

  @override
  String get bdSleepV2 => 'Usually steady';

  @override
  String get bdSleepV3 => 'Lighter';

  @override
  String get bdMoodV0 => 'Turned inward';

  @override
  String get bdMoodV1 => 'Brighter';

  @override
  String get bdMoodV2 => 'Outgoing';

  @override
  String get bdMoodV3 => 'More sensitive';

  @override
  String get bdEnergyB0 =>
      'Hormones are at their lowest during your period, so many people feel slower. Gentle movement and iron-rich meals can help.';

  @override
  String get bdEnergyB1 =>
      'Estrogen climbs after your period. Many people feel more energy and focus: a good time to start new things.';

  @override
  String get bdEnergyB2 =>
      'Around ovulation estrogen peaks. Many people feel at their most energetic and social.';

  @override
  String get bdEnergyB3 =>
      'Progesterone rises after ovulation. Energy often softens, especially in the last days before your period.';

  @override
  String get bdSleepB0 =>
      'Cramps and hormone shifts can disturb sleep during your period. An earlier night and some warmth can help.';

  @override
  String get bdSleepB1 =>
      'Many people sleep well in this phase. A steady bedtime helps you bank good rest.';

  @override
  String get bdSleepB2 =>
      'Sleep is often steady around ovulation. Morning light helps keep your rhythm.';

  @override
  String get bdSleepB3 =>
      'Progesterone warms your body a little, so sleep can feel lighter before your period. A cooler room can help.';

  @override
  String get bdMoodB0 =>
      'Many people want more quiet during their period. It\'s a good time to slow down and check in with yourself.';

  @override
  String get bdMoodB1 =>
      'Rising estrogen often lifts mood and motivation. Notice what feels easy this week.';

  @override
  String get bdMoodB2 =>
      'Many people feel more confident and social around ovulation.';

  @override
  String get bdMoodB3 =>
      'Shifting hormones can make feelings stronger before your period. That\'s common, and it passes.';

  @override
  String get bdAskEnergy => 'Why is my energy like this today?';

  @override
  String get bdAskSleep => 'Why does my sleep change during my cycle?';

  @override
  String get bdAskMood => 'Why does my mood change during my cycle?';

  @override
  String get cvPredicted => 'Predicted';

  @override
  String get cvFertile => 'Fertile';

  @override
  String get cvMayStart => 'May start';

  @override
  String get cvEstimates =>
      'Predicted days, fertile window and ovulation are estimates.';

  @override
  String get appName => 'Petaly';

  @override
  String get commonContinue => 'Continue';

  @override
  String get commonDone => 'Done';

  @override
  String get commonCancel => 'Cancel';

  @override
  String get commonSave => 'Save';

  @override
  String get commonBack => 'Back';

  @override
  String get commonClose => 'Close';

  @override
  String get commonSkipForNow => 'Skip for now';

  @override
  String get commonGotIt => 'Got it';

  @override
  String get commonTryAgain => 'Try again.';

  @override
  String get commonToday => 'Today';

  @override
  String get settingsLanguage => 'Language';

  @override
  String get settingsLanguageSystem => 'Phone language';

  @override
  String get settingsLanguageSheetTitle => 'Choose your language';

  @override
  String settingsLanguageSystemHint(String language) {
    return 'Follows your phone: $language';
  }

  @override
  String get logPrevDay => 'Previous day';

  @override
  String get logNextDay => 'Next day';

  @override
  String logCycleDay(int day) {
    return 'Cycle day $day';
  }

  @override
  String get logSearchHint => 'Search symptoms, mood, tests…';

  @override
  String get logSearchClear => 'Clear search';

  @override
  String logNoMatch(String query) {
    return 'Nothing matches “$query”. Try another word.';
  }

  @override
  String get logCategories => 'Categories';

  @override
  String get logEdit => 'Edit';

  @override
  String get logEditCategories => 'Edit categories';

  @override
  String get logSaveDay => 'Save day';

  @override
  String get logSavedToday => 'Saved for today.';

  @override
  String logSavedOn(String date) {
    return 'Saved for $date.';
  }

  @override
  String get logSaveDayError => 'Couldn\'t save this day. Try again.';

  @override
  String get logSaveStorageError =>
      'Couldn\'t save. Your phone may be out of storage. Free some space and try again.';

  @override
  String get logCatPeriod => 'Period';

  @override
  String get logCatMood => 'Mood';

  @override
  String get logCatSymptoms => 'Symptoms';

  @override
  String get logCatDischarge => 'Vaginal discharge';

  @override
  String get logCatSex => 'Sex and sex drive';

  @override
  String get logCatActivity => 'Physical activity';

  @override
  String get logCatTests => 'Tests';

  @override
  String get logCatPills => 'Pills';

  @override
  String get logCatWater => 'Water';

  @override
  String get logCatWeight => 'Weight';

  @override
  String get logCatTemperature => 'Basal temperature';

  @override
  String get logCatNotes => 'Notes';

  @override
  String get logKwPeriod => 'flow started bleeding';

  @override
  String get logKwWater => 'drink glasses';

  @override
  String get logKwWeight => 'kg lb';

  @override
  String get logKwTemperature => 'body temperature';

  @override
  String get logKwTests => 'ovulation pregnancy test';

  @override
  String get logKwPills => 'add pill birth control';

  @override
  String get logPeriodStarted => 'Period started this day';

  @override
  String get logOvulationTest => 'Ovulation test result';

  @override
  String get logPregnancyTest => 'Pregnancy test result';

  @override
  String get logWaterServing => '1 glass = 250 ml';

  @override
  String get logWaterLess => 'One glass less';

  @override
  String get logWaterMore => 'One glass more';

  @override
  String logWaterGoal(int goal) {
    String _temp0 = intl.Intl.pluralLogic(
      goal,
      locale: localeName,
      other: '/ $goal glasses',
      one: '/ 1 glass',
    );
    return '$_temp0';
  }

  @override
  String logWaterValue(int count, int goal) {
    String _temp0 = intl.Intl.pluralLogic(
      goal,
      locale: localeName,
      other: '$count of $goal glasses',
      one: '$count of 1 glass',
    );
    return '$_temp0';
  }

  @override
  String get logWeightPrompt => 'Log your weight';

  @override
  String get logWeightPicker => 'Your weight';

  @override
  String get logTempPrompt => 'Log your temperature';

  @override
  String get logClearWeight => 'Clear weight';

  @override
  String get logEditWeight => 'Edit weight';

  @override
  String get logClearTemp => 'Clear basal temperature';

  @override
  String get logEditTemp => 'Edit basal temperature';

  @override
  String get logUnitKg => 'kg';

  @override
  String get logUnitLb => 'lb';

  @override
  String get logBirthControl => 'Birth control pill';

  @override
  String get logOtherPills => 'Other pills';

  @override
  String get logAddPill => 'Add pill';

  @override
  String get logEditPills => 'Edit pills';

  @override
  String get logNotesHintToday => 'Anything else about today?';

  @override
  String get logNotesHintDay => 'Anything else about this day?';

  @override
  String get logLayoutHint => 'Drag to reorder. Turn off what you don’t track.';

  @override
  String logReorder(String category) {
    return 'Reorder $category';
  }

  @override
  String get logAlwaysOn => 'Always on';

  @override
  String logShowCategory(String category) {
    return 'Show $category';
  }

  @override
  String get logResetDefault => 'Reset to default';

  @override
  String get logPillsHint =>
      'Vitamins, iron, pain relief… Add the ones you take, then tick them in your log.';

  @override
  String get logPillName => 'Pill name';

  @override
  String get logPillDuplicate => 'This pill is already in your list.';

  @override
  String get logNoPills => 'No pills yet.';

  @override
  String logRemovePill(String pill) {
    return 'Remove $pill';
  }

  @override
  String get remPatterns => 'Symptom heads-up';

  @override
  String get remPatternsHint =>
      'The morning a symptom you often log may come back (from your patterns).';

  @override
  String get notifPatternBody =>
      'You often log it at this point in your cycle. Plan something gentle for yourself today.';

  @override
  String get ciGood => '😊 Good';

  @override
  String get ciOkay => '😐 Okay';

  @override
  String get ciLow => '😔 Low';

  @override
  String notifPatternTitle(String symptom) {
    return '$symptom may come back today';
  }

  @override
  String get hlRowHint => 'Sleep, steps and weight';

  @override
  String get hlIntro =>
      'Connect to see your sleep and steps next to your cycle, and to add your weight to your log automatically. Petaly only reads this data. It stays on your phone, unless you turn on backup in your account.';

  @override
  String get hlConnect => 'Connect';

  @override
  String get hlConnected => 'Connected';

  @override
  String get hlDisconnect => 'Disconnect';

  @override
  String get hlRevokeNote =>
      'To remove access completely, open your phone’s Health settings.';

  @override
  String get hlDenied =>
      'Access was not given. You can allow it in your phone’s Health settings.';

  @override
  String get hlUnavailable =>
      'Health data isn’t available on this phone. On Android, install Health Connect.';

  @override
  String get hlCardTitle => 'From your health data';

  @override
  String get hlNoData => 'No sleep or steps recorded yet today.';

  @override
  String hlSleep(int hours, int minutes) {
    return '$hours h $minutes min sleep';
  }

  @override
  String hlSteps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count steps',
      one: '1 step',
    );
    return '$_temp0';
  }

  @override
  String hlWeightsAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count weights added to your log',
      one: '1 weight added to your log',
    );
    return '$_temp0';
  }

  @override
  String get ins2AvgCycle => 'Average cycle length';

  @override
  String get ins2AvgPeriod => 'Average period length';

  @override
  String get ins2Variation => 'Cycle length variation';

  @override
  String get ins2Regular => 'Regular';

  @override
  String get ins2Irregular => 'Irregular';

  @override
  String get ins2NeedMore => 'Needs 3 cycles';

  @override
  String get ins2InfoCycle =>
      'A cycle runs from the first day of one period to the day before the next. For adults, 21 to 35 days is usual, and it can change a little from month to month.';

  @override
  String get ins2InfoPeriod =>
      'Bleeding usually lasts 2 to 7 days. Periods longer than 7 days, or very heavy ones, are worth mentioning to a doctor.';

  @override
  String get ins2InfoVariation =>
      'The difference between your longest and shortest recent cycles. Up to 7 days is considered regular. Stress, travel, illness or changes in weight can make it vary.';

  @override
  String get ins2GotIt => 'Got it';

  @override
  String get ins2Trends => 'Cycle trends';

  @override
  String get ins2TrendEmpty =>
      'Log 2 periods to see how your cycle length changes.';

  @override
  String get ins2Band => 'Usual range (21–35 days)';

  @override
  String get ins2LegOvulation => 'Ovulation';

  @override
  String get ins2Last3 => 'Last 3';

  @override
  String get ins2All => 'All';

  @override
  String get ins2History => 'Cycle history';

  @override
  String get ins2Report => 'Report for a doctor';

  @override
  String get ins2ReportBody =>
      'A clear summary of your cycles and symptoms to share at your next appointment.';

  @override
  String get ins2ReportCta => 'Create report';

  @override
  String get ins2AskTitle => 'Questions about your cycle?';

  @override
  String get ins2AskBody => 'Petaly explains your own patterns in plain words.';

  @override
  String get repPreview => 'Report preview';

  @override
  String get repShare => 'Share PDF';

  @override
  String get repTitle => 'Cycle report';

  @override
  String get repSummary => 'Summary';

  @override
  String get repCycles => 'Cycles';

  @override
  String get repColStart => 'Start';

  @override
  String get repColCycle => 'Cycle';

  @override
  String get repColPeriod => 'Period';

  @override
  String get repInProgress => 'in progress';

  @override
  String get repSymptoms => 'Most logged symptoms';

  @override
  String get repMoods => 'Most logged moods';

  @override
  String get repNone => 'Nothing logged yet.';

  @override
  String get repDisclaimer =>
      'Made with Petaly from the user’s own logs. Predictions are estimates. This report is not a diagnosis.';

  @override
  String get repNoData => 'Log at least one period to create a report.';

  @override
  String get repError => 'Couldn’t create the report. Please try again.';

  @override
  String ins2Based(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Based on $count cycles you logged',
      one: 'Based on 1 cycle you logged',
      zero: 'Log your periods to see your insights',
    );
    return '$_temp0';
  }

  @override
  String ins2VarDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days',
      one: '1 day',
      zero: 'No variation',
    );
    return '$_temp0';
  }

  @override
  String ins2TrendAllIn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Your last $count complete cycles were within the usual range.',
      one: 'Your last complete cycle was within the usual range.',
    );
    return '$_temp0';
  }

  @override
  String ins2TrendSomeOut(int out, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      out,
      locale: localeName,
      other:
          '$out of your last $total cycles were outside the usual range. If it keeps happening, talk to a doctor.',
      one:
          '1 of your last $total cycles was outside the usual range. This can happen; if it keeps happening, talk to a doctor.',
    );
    return '$_temp0';
  }

  @override
  String repCoverage(String from, String to) {
    return 'Covers $from – $to';
  }

  @override
  String repCreated(String date) {
    return 'Created on $date';
  }

  @override
  String repFor(String name) {
    return 'For $name';
  }

  @override
  String repTimesDays(int count, int from, int to) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count times · cycle days $from–$to',
      one: '1 time · cycle day $from',
    );
    return '$_temp0';
  }

  @override
  String get insCycleSetting => 'Cycle length (setting)';

  @override
  String get iv3Typical => 'Your typical cycle';

  @override
  String get iv3Cycle => 'Cycle';

  @override
  String get iv3Period => 'Period';

  @override
  String get iv3Variation => 'Variation';

  @override
  String get iv3Glance => 'Your cycle at a glance';

  @override
  String get iv3GlanceNote =>
      'From your average cycle. Fertile days and ovulation are estimates.';

  @override
  String get iv3ByPhase => 'How you feel across your cycle';

  @override
  String get iv3ByPhaseSub =>
      'Your most logged mood and symptom in each phase, from your own logs.';

  @override
  String get iv3ByPhaseEmpty =>
      'Log your mood or symptoms on a few days in each phase to see your own pattern here.';

  @override
  String get iv3NothingYet => 'Nothing logged yet';

  @override
  String get iv3AskPattern => 'Ask Petaly about my pattern';

  @override
  String get iv3AskPatternQ =>
      'Why do I feel different in each phase of my cycle?';

  @override
  String get iv3MostLogged => 'Most logged';

  @override
  String get iv3Symptoms => 'Symptoms';

  @override
  String get iv3Moods => 'Moods';

  @override
  String get iv3More => 'Go further';

  @override
  String get iv3TodayPin => 'Today';

  @override
  String iv3DaysUnit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'days',
      one: 'day',
    );
    return '$_temp0';
  }

  @override
  String get iv4Unlock => 'See with Premium';

  @override
  String get iv4MoodTitle => 'Mood over time';

  @override
  String get iv4Last30 => 'Last 30 days';

  @override
  String get iv4MoodEmpty =>
      'Log your mood on a few days to see your curve here.';

  @override
  String get iv4FeelTitle => 'When your feelings show up';

  @override
  String get iv4FeelSub =>
      'How often you logged each one on each day of your cycle.';

  @override
  String get iv4Often => 'Often';

  @override
  String get iv4Rarely => 'Rarely';

  @override
  String get iv4FeelEmpty =>
      'Log moods or symptoms through a cycle to see this chart.';

  @override
  String get iv4TimeTitle => 'Your symptoms, cycle by cycle';

  @override
  String get iv4TimeSub =>
      'Each mark is a day you logged it, over your last cycles.';

  @override
  String get iv4TimeEmpty => 'Log symptoms through a cycle to see this chart.';

  @override
  String get iv4CycleDay => 'Cycle day';

  @override
  String get iv4Now => 'Now';

  @override
  String iv4Logs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count logs',
      one: '1 log',
    );
    return '$_temp0';
  }

  @override
  String get lblMoodCalm => 'Calm';

  @override
  String get lblMoodHappy => 'Happy';

  @override
  String get lblMoodEnergetic => 'Energetic';

  @override
  String get lblMoodLow => 'Low';

  @override
  String get lblMoodIrritable => 'Irritable';

  @override
  String get lblMoodAnxious => 'Anxious';

  @override
  String get lblMoodSensitive => 'Sensitive';

  @override
  String get lblMoodSwings => 'Mood swings';

  @override
  String get lblSymNone => 'Everything is fine';

  @override
  String get lblSymCramps => 'Cramps';

  @override
  String get lblSymHeadache => 'Headache';

  @override
  String get lblSymBloating => 'Bloating';

  @override
  String get lblSymFatigue => 'Fatigue';

  @override
  String get lblSymAcne => 'Acne';

  @override
  String get lblSymBackPain => 'Back pain';

  @override
  String get lblSymNausea => 'Nausea';

  @override
  String get lblSymCravings => 'Cravings';

  @override
  String get lblSymTenderBreasts => 'Tender breasts';

  @override
  String get lblSymAbdominalPain => 'Abdominal pain';

  @override
  String get lblSymInsomnia => 'Insomnia';

  @override
  String get lblSymDizziness => 'Dizziness';

  @override
  String get lblSymDiarrhea => 'Diarrhea';

  @override
  String get lblSymConstipation => 'Constipation';

  @override
  String get lblSymJointPain => 'Joint pain';

  @override
  String get lblFlowNone => 'None';

  @override
  String get lblFlowLight => 'Light';

  @override
  String get lblFlowMedium => 'Medium';

  @override
  String get lblFlowHeavy => 'Heavy';

  @override
  String get lblDisNone => 'No discharge';

  @override
  String get lblDisCreamy => 'Creamy';

  @override
  String get lblDisWatery => 'Watery';

  @override
  String get lblDisSticky => 'Sticky';

  @override
  String get lblDisEggWhite => 'Egg white';

  @override
  String get lblDisSpotting => 'Spotting';

  @override
  String get lblDisUnusual => 'Unusual';

  @override
  String get lblSexNone => 'Didn’t have sex';

  @override
  String get lblSexProtected => 'Protected sex';

  @override
  String get lblSexUnprotected => 'Unprotected sex';

  @override
  String get lblSexMasturbation => 'Masturbation';

  @override
  String get lblSexHighDrive => 'High sex drive';

  @override
  String get lblSexNeutralDrive => 'Neutral sex drive';

  @override
  String get lblSexLowDrive => 'Low sex drive';

  @override
  String get lblActNone => 'Didn’t exercise';

  @override
  String get lblActWalking => 'Walking';

  @override
  String get lblActYoga => 'Yoga';

  @override
  String get lblActGym => 'Gym';

  @override
  String get lblActRunning => 'Running';

  @override
  String get lblActCycling => 'Cycling';

  @override
  String get lblActSwimming => 'Swimming';

  @override
  String get lblActDancing => 'Dancing';

  @override
  String get lblActTeamSports => 'Team sports';

  @override
  String get lblPillOnTime => 'Taken on time';

  @override
  String get lblPillLate => 'Taken late';

  @override
  String get lblPillMissed => 'Missed';

  @override
  String get lblTestPositive => 'Positive';

  @override
  String get lblTestNegative => 'Negative';

  @override
  String get lblTestUnclear => 'Unclear';

  @override
  String get lblTestFaintLine => 'Faint line';

  @override
  String get lblGoalTrack => 'Track my cycle';

  @override
  String get lblGoalBody => 'Understand my energy';

  @override
  String get lblGoalTrying => 'Trying to conceive';

  @override
  String get lblGoalPregnancy => 'Follow my pregnancy';

  @override
  String get lblHealthTrack => 'Track my cycle';

  @override
  String get lblHealthSymptoms => 'Understand my symptoms';

  @override
  String get lblHealthLearn => 'Learn about my health';

  @override
  String get lblHealthPregnancy => 'Pregnancy planning';

  @override
  String get lblFocusCycle => 'Cycle Tracking';

  @override
  String get lblFocusSymptoms => 'Symptom Insights';

  @override
  String get lblFocusPregnancy => 'Pregnancy Journey';

  @override
  String get lblPatternRegular => 'Regular';

  @override
  String get lblPatternIrregular => 'Irregular';

  @override
  String get lblPatternNone => 'No periods right now';

  @override
  String get logCatOther => 'Other';

  @override
  String get lblOthStress => 'Stress';

  @override
  String get lblOthTravel => 'Travel';

  @override
  String get lblOthMeditation => 'Meditation';

  @override
  String get lblOthJournaling => 'Journaling';

  @override
  String get lblOthPelvic => 'Pelvic floor exercises';

  @override
  String get lblOthBreathing => 'Breathing exercises';

  @override
  String get lblOthIllness => 'Illness or injury';

  @override
  String get lblOthAlcohol => 'Alcohol';

  @override
  String get lblOthPoorSleep => 'Poor sleep';

  @override
  String get logKwOther => 'lifestyle habits';

  @override
  String get logViewChart => 'View chart';

  @override
  String get chartLast90 => 'Last 90 days';

  @override
  String get chartEmpty => 'Log at least 2 days to see your chart.';

  @override
  String get chartTempNote =>
      'After ovulation, temperature often rises by about 0.2–0.5 °C and stays up until the next period. Measure at the same time each morning, before getting up. This is not a form of contraception.';

  @override
  String get chartWeightNote =>
      'Weight can go up a little before and during your period, mostly from water. Look at the trend, not one day.';

  @override
  String get chartPeriodBand => 'Period days';

  @override
  String get patTitle => 'My symptom patterns';

  @override
  String get patCurrent => 'Current';

  @override
  String get patLegPeriod => 'Period';

  @override
  String get patLegFertile => 'Fertile days';

  @override
  String get patLegLogged => 'Logged';

  @override
  String get patAsk => 'Ask Petaly about this';

  @override
  String get patEmptyTitle => 'Track your symptoms to:';

  @override
  String get patEmpty1 => 'See them across your cycles';

  @override
  String get patEmpty2 => 'Spot when they come back';

  @override
  String get patEmpty3 => 'Understand them with Petaly';

  @override
  String patPeriod(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other:
          'You logged it during your period in $count of your last $total cycles.',
    );
    return '$_temp0';
  }

  @override
  String patAfter(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other:
          'You logged it in the days after your period in $count of your last $total cycles.',
    );
    return '$_temp0';
  }

  @override
  String patFertile(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other:
          'You logged it around your fertile window in $count of your last $total cycles.',
    );
    return '$_temp0';
  }

  @override
  String patBefore(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other:
          'You logged it between your fertile window and your next period in $count of your last $total cycles.',
    );
    return '$_temp0';
  }

  @override
  String patNotYet(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Logged $count times so far. Log it in 2 cycles to spot a pattern.',
      one: 'Logged once so far. Log it in 2 cycles to spot a pattern.',
    );
    return '$_temp0';
  }

  @override
  String patQuestion(String symptom) {
    return 'I often log $symptom at the same time in my cycle. Why might that be, and what can help?';
  }

  @override
  String patPage(int index, int total) {
    return '$index of $total';
  }

  @override
  String get msgFromLuma => 'From Petaly';

  @override
  String get msgEmpty =>
      'Petaly will write to you here as your cycle moves on and when you log symptoms.';

  @override
  String get msgToday => 'Today';

  @override
  String get msgYesterday => 'Yesterday';

  @override
  String get msgUnread => 'Unread';

  @override
  String get msgThPeriod => 'Your period is here';

  @override
  String get msgThFollicular => 'Energy coming back';

  @override
  String get msgThFertile => 'It’s your fertile window';

  @override
  String get msgThOvulation => 'It’s ovulation time';

  @override
  String get msgThLuteal => 'Your luteal phase';

  @override
  String get msgSymAsk => 'How strong is it today?';

  @override
  String get msgMild => 'Mild';

  @override
  String get msgStrong => 'Strong';

  @override
  String get msgSevere => 'Very strong';

  @override
  String get msgRespMild =>
      'Good to hear it’s mild. Here’s something that often helps:';

  @override
  String get msgRespStrong =>
      'Sorry it’s strong today. Rest if you can. A pharmacist can advise on pain relief that suits you. This often helps too:';

  @override
  String get msgRespSevere =>
      'If it’s very strong, sudden, or not like your usual, please contact a doctor. Get urgent help for severe pain with fever, fainting, or very heavy bleeding.';

  @override
  String get msgSymPreview =>
      'A quick check-in, and a few things that can help.';

  @override
  String get msgAskMore => 'Ask Petaly more';

  @override
  String get msgThanks => 'Thanks';

  @override
  String get msgTyping => 'Petaly is typing…';

  @override
  String get msgTipCramps =>
      'Warmth on your lower belly, gentle stretching or a short walk can ease cramps.';

  @override
  String get msgTipHeadache =>
      'Drink water, rest in a quiet, dim room, and try to keep regular meals and sleep.';

  @override
  String get msgTipBloating =>
      'Less salt, small meals, plenty of water and a gentle walk often help with bloating.';

  @override
  String get msgTipFatigue =>
      'Go to bed a little earlier, eat iron-rich foods like lentils or spinach, and get some daylight.';

  @override
  String get msgTipAcne =>
      'Wash gently twice a day, avoid picking, and choose non-comedogenic products.';

  @override
  String get msgTipBackPain =>
      'Warmth, gentle stretches and changing position often can ease back pain.';

  @override
  String get msgTipNausea =>
      'Small, frequent meals, ginger and fresh air can help. Get medical help if you can’t keep fluids down.';

  @override
  String get msgTipCravings =>
      'Regular meals with protein and fibre keep your energy steadier; a small treat is fine too.';

  @override
  String msgSymTitle(String symptom) {
    return '$symptom: a quick check-in';
  }

  @override
  String msgSymIntro(String symptom) {
    return 'Hi! You logged $symptom. Let’s look at it together.';
  }

  @override
  String get ncTitle => 'Notifications';

  @override
  String get ncNew => 'New';

  @override
  String get ncEarlier => 'Earlier';

  @override
  String get ncUpcoming => 'Coming up';

  @override
  String get ncEmpty => 'You’re all caught up.';

  @override
  String get ncReminderSettings => 'Reminder settings';

  @override
  String get ncNoUpcoming =>
      'Turn on reminders to plan check-ins and cycle alerts.';

  @override
  String ncNextPeriod(String date) {
    return 'Next period (estimate): $date';
  }

  @override
  String ncNextFertile(String date) {
    return 'Fertile window from $date (estimate)';
  }

  @override
  String ncDailyAt(String time) {
    return 'Daily check-in reminder at $time';
  }

  @override
  String ncPillAt(String time) {
    return 'Pill reminder at $time';
  }

  @override
  String ncBellNew(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Notifications, $count new',
      one: 'Notifications, 1 new',
      zero: 'Notifications',
    );
    return '$_temp0';
  }

  @override
  String get onbGetStarted => 'Get Started';

  @override
  String get onbIAgree => 'I agree';

  @override
  String get onbGoToDashboard => 'Go to My Dashboard';

  @override
  String get onbSkipDontRemember => 'I don\'t remember';

  @override
  String get onbSkipNotSure => 'I\'m not sure';

  @override
  String get onbSkipFeelGood => 'I feel good today';

  @override
  String get onbSaveError => 'Couldn\'t save your answers. Try again.';

  @override
  String get onbWelcomeTagline => 'Know your body.\nLove your journey.';

  @override
  String get onbWelcomeSubtitle =>
      'Track your cycle, understand\nyour health, and feel your best.';

  @override
  String get onbPrivacyTitle => 'Your body.\nYour data.';

  @override
  String get onbPrivacySubtitle => 'Petaly is private by design.';

  @override
  String get onbPrivacyFactPhone => 'Your entries are saved on this phone.';

  @override
  String get onbPrivacyFactShare =>
      'Nothing is shared unless you ask the assistant, and we ask you first.';

  @override
  String get onbPrivacyFactDelete => 'Delete everything anytime in Settings.';

  @override
  String get onbPrivacyData =>
      'I agree that Petaly processes my health data (periods, symptoms and notes) to run the app for me.';

  @override
  String get onbPrivacyEstimates =>
      'I understand that predictions are estimates, not medical advice or a method of contraception.';

  @override
  String get onbAcceptAll => 'Accept all';

  @override
  String get onbNameTitle => 'What should we\ncall you?';

  @override
  String get onbNameSubtitle => 'Optional. Your name stays inside the app.';

  @override
  String get onbNameHint => 'First name or nickname';

  @override
  String onbGreet(String name) {
    return 'Nice to meet you,\n$name!';
  }

  @override
  String get onbFocusTitle => 'What would you\nlike to focus on?';

  @override
  String get onbFocusSubtitle => 'You can always change this later.';

  @override
  String get onbFocusCycle => 'Cycle\nTracking';

  @override
  String get onbFocusSymptoms => 'Symptom\nInsights';

  @override
  String get onbFocusPregnancy => 'Pregnancy\nJourney';

  @override
  String get onbGoalsTitle => 'What are your\nhealth goals?';

  @override
  String get onbGoalsSubtitle => 'Choose what matters to you.';

  @override
  String get onbGoalTrack => 'Track my\ncycle';

  @override
  String get onbGoalSymptoms => 'Understand\nmy symptoms';

  @override
  String get onbGoalLearn => 'Learn about\nmy health';

  @override
  String get onbGoalPregnancy => 'Pregnancy\nplanning';

  @override
  String get onbFeelingTitle => 'How do you feel\nabout trying?';

  @override
  String get onbFeelingSubtitle =>
      'Any answer is okay. It helps us\nchoose the right tone.';

  @override
  String get onbFeelingExcited => 'Excited';

  @override
  String get onbFeelingExcitedDetail =>
      'Lovely. We will show your fertile window estimates and explain each phase as you go.';

  @override
  String get onbFeelingUnsure => 'A little unsure';

  @override
  String get onbFeelingUnsureDetail =>
      'That is very common. We will keep things simple and explain what each day of your cycle means.';

  @override
  String get onbFeelingWorried => 'Worried or stressed';

  @override
  String get onbFeelingWorriedDetail =>
      'You are not alone. Stress is common when trying. Petaly keeps the focus on calm, clear information.';

  @override
  String get onbFeelingMixed => 'A mix of feelings';

  @override
  String get onbFeelingMixedDetail =>
      'All of it is valid. You can log how you feel each day and see how it changes with your cycle.';

  @override
  String get onbTimingTitle => 'When would you\nlike to conceive?';

  @override
  String get onbTimingAsap => 'As soon as possible';

  @override
  String get onbTimingNoRush => 'No rush, just learning';

  @override
  String get onbDurationTitle => 'How long have\nyou been trying?';

  @override
  String get onbDurationStarting => 'Just starting';

  @override
  String get onbDurationUnder3 => 'Under 3 months';

  @override
  String get onbDuration3to6 => '3 to 6 months';

  @override
  String get onbDuration6to12 => '6 to 12 months';

  @override
  String get onbDurationOverYear => 'Over a year';

  @override
  String get onbDueTitle => 'When is your\ndue date?';

  @override
  String get onbDueSubtitle => 'The date your doctor or midwife\ngave you.';

  @override
  String get onbDuePlaceholder => 'Choose your due date';

  @override
  String get onbDueSheetTitle => 'Your due date';

  @override
  String get onbRegularTitle => 'Is your cycle\nregular?';

  @override
  String get onbRegularSubtitle =>
      'This changes how much we\ntrust the estimates.';

  @override
  String get onbRegularRegularHint => 'About the same length each time';

  @override
  String get onbRegularRegularDetail =>
      'Great. We can estimate your next period from your cycle length, and the estimate improves as you log.';

  @override
  String get onbRegularIrregularHint =>
      'The length changes by more than a few days';

  @override
  String get onbRegularIrregularDetail =>
      'We will hold back on predictions at first and learn your rhythm from the periods you log.';

  @override
  String get onbRegularNoneHint =>
      'For example after giving birth, or on some medicines';

  @override
  String get onbRegularNoneDetail =>
      'No problem. You can still log how you feel, and add a period whenever one comes.';

  @override
  String get onbLastTitle => 'When did your\nlast period start?';

  @override
  String get onbLastSubtitle =>
      'This helps us predict your next\nperiod accurately.';

  @override
  String get onbLastPlaceholder => 'Choose a date';

  @override
  String get onbLastSheetTitle => 'First day of your last period';

  @override
  String get onbPeriodLengthTitle => 'How long does\nyour period last?';

  @override
  String get onbPeriodLengthSubtitle => 'Count the days with any bleeding.';

  @override
  String get onbCycleLengthTitle => 'How long is\nyour cycle?';

  @override
  String get onbCycleLengthSubtitle =>
      'On average, a cycle lasts\nbetween 21 and 35 days.';

  @override
  String get onbFeelTitle => 'How do you\nfeel today?';

  @override
  String onbFeelTitleNamed(String name) {
    return '$name, how do\nyou feel today?';
  }

  @override
  String get onbFeelSubtitle => 'Pick any. This becomes your first log.';

  @override
  String get onbRemindersTitle => 'Would you like\ngentle reminders?';

  @override
  String get onbRemindersSubtitle =>
      'Stay informed about your cycle\nand daily wellness.';

  @override
  String get onbRemindersToggle => 'Enable Notifications';

  @override
  String get onbRemindersFooter => 'You can change this anytime\nin settings.';

  @override
  String get onbAssistantTitle => 'Your health questions,\nanswered with care.';

  @override
  String get onbAssistantSubtitle =>
      'Get personalized insights\nand trusted information.';

  @override
  String get onbAskTry => 'Try asking:';

  @override
  String get onbAskTired => '“Why am I feeling tired?”';

  @override
  String get onbAskNormal => '“What’s normal during my cycle?”';

  @override
  String get onbAllSetTitle => 'You’re all set!';

  @override
  String get onbAllSetBody =>
      'Welcome to Petaly.\nLet’s take care of your health\ntogether.';

  @override
  String onbStepOf(int step, int total) {
    return 'Step $step of $total';
  }

  @override
  String get onbFewerDays => 'Fewer days';

  @override
  String get onbMoreDays => 'More days';

  @override
  String onbDaysUnit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'days',
      one: 'day',
    );
    return '$_temp0';
  }

  @override
  String onbDaysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days',
      one: '1 day',
    );
    return '$_temp0';
  }

  @override
  String get onbSplashOpening => 'Petaly is opening';

  @override
  String get onbSplashTagline => 'Your cycle, explained.';

  @override
  String get onbSplashErrorTitle => 'Couldn\'t open Petaly';

  @override
  String get onbSplashErrorBody =>
      'Your entries are still saved on this phone. Try again, and if it keeps happening, restart your phone.';

  @override
  String get onbSplashTryAgain => 'Try again';

  @override
  String pwHeadlineTrial(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days',
      one: '1 day',
    );
    return 'Try Petaly Premium free for $_temp0';
  }

  @override
  String get pwNoPaymentToday => 'No payment due today';

  @override
  String get pwTodayTitle => 'Today';

  @override
  String get pwTodayBody => 'Full access to Premium starts, free.';

  @override
  String get pwAnytimeTitle => 'Any time';

  @override
  String get pwAnytimeBody =>
      'Cancel in your App Store settings. Nothing is charged before the trial ends.';

  @override
  String pwChargeTitle(int day) {
    return 'Day $day';
  }

  @override
  String pwChargeBody(String rate) {
    return 'Your subscription starts at $rate and renews automatically, unless you cancel at least 24 hours before the trial ends.';
  }

  @override
  String get pwIncluded => 'What’s included';

  @override
  String get pwBestValue => 'Best value';

  @override
  String get pwPatternsLocked =>
      'Premium shows when your symptoms tend to come back in your cycle.';

  @override
  String get pwPatternsUnlock => 'See my patterns';

  @override
  String get pgTri1 => 'First trimester';

  @override
  String get pgTri2 => 'Second trimester';

  @override
  String get pgTri3 => 'Third trimester';

  @override
  String get pgThisWeek => 'This week';

  @override
  String get pgYourBaby => 'Your baby';

  @override
  String get pgYourBody => 'Your body';

  @override
  String get pgTip => 'Tip for this week';

  @override
  String get pgWarnTitle => 'When to call for help';

  @override
  String get pgWarn =>
      'Call your doctor or maternity unit right away for bleeding, severe belly pain, fluid leaking, a strong headache or blurred vision, fever, or if your baby moves less than usual.';

  @override
  String get pgPickWeek => 'Select your pregnancy week';

  @override
  String get pgPickWeekHint =>
      'We’ll work out your due date. You can change it anytime.';

  @override
  String get pgUseDueDate => 'I know my due date';

  @override
  String get pgSave => 'Save';

  @override
  String get pgEmptyTitle => 'Follow your pregnancy week by week';

  @override
  String get pgEmptyBody =>
      'Add your current week or your due date to see how your baby grows.';

  @override
  String get pgAdd => 'Add week or due date';

  @override
  String get pgChange => 'Change week or due date';

  @override
  String get pgDetails => 'See this week';

  @override
  String get pgPast =>
      'Your due date has passed. If your baby is here, congratulations! You can change your goal in Settings.';

  @override
  String get pgUnitCm => 'cm';

  @override
  String get pgUnitG => 'g';

  @override
  String get pgUnitKg => 'kg';

  @override
  String get pgAbout => 'about';

  @override
  String get pgFruitPoppySeed => 'a poppy seed';

  @override
  String get pgFruitSesameSeed => 'a sesame seed';

  @override
  String get pgFruitLentil => 'a lentil';

  @override
  String get pgFruitBlueberry => 'a blueberry';

  @override
  String get pgFruitOlive => 'an olive';

  @override
  String get pgFruitCherry => 'a cherry';

  @override
  String get pgFruitStrawberry => 'a strawberry';

  @override
  String get pgFruitChestnut => 'a chestnut';

  @override
  String get pgFruitKiwi => 'a kiwi';

  @override
  String get pgFruitLemon => 'a lemon';

  @override
  String get pgFruitPeach => 'a peach';

  @override
  String get pgFruitApple => 'an apple';

  @override
  String get pgFruitAvocado => 'an avocado';

  @override
  String get pgFruitPear => 'a pear';

  @override
  String get pgFruitBellPepper => 'a bell pepper';

  @override
  String get pgFruitMango => 'a mango';

  @override
  String get pgFruitBanana => 'a banana';

  @override
  String get pgFruitCarrot => 'a carrot';

  @override
  String get pgFruitSweetPotato => 'a sweet potato';

  @override
  String get pgFruitGrapefruit => 'a grapefruit';

  @override
  String get pgFruitCorn => 'an ear of corn';

  @override
  String get pgFruitBroccoli => 'a head of broccoli';

  @override
  String get pgFruitLettuce => 'a lettuce';

  @override
  String get pgFruitCucumber => 'a cucumber';

  @override
  String get pgFruitEggplant => 'an eggplant';

  @override
  String get pgFruitSquash => 'a butternut squash';

  @override
  String get pgFruitCoconut => 'a coconut';

  @override
  String get pgFruitPineapple => 'a pineapple';

  @override
  String get pgFruitCantaloupe => 'a cantaloupe melon';

  @override
  String get pgFruitCabbage => 'a cabbage';

  @override
  String get pgFruitPumpkin => 'a small pumpkin';

  @override
  String get pgFruitHoneydew => 'a honeydew melon';

  @override
  String get pgFruitRomaine => 'a head of romaine lettuce';

  @override
  String get pgFruitWatermelon => 'a small watermelon';

  @override
  String get pgS0Baby =>
      'The tiny embryo settles into the lining of the uterus. The neural tube, which becomes the brain and spinal cord, starts to form.';

  @override
  String get pgS0Body =>
      'You may notice a missed period, tender breasts, tiredness or mild cramps. A home pregnancy test can usually detect the pregnancy hormone by now.';

  @override
  String get pgS0Tip =>
      'If you haven’t yet, start a daily folic acid supplement and book a first appointment with a doctor or midwife.';

  @override
  String get pgS1Baby =>
      'The heart begins to beat, and tiny buds that become arms and legs appear. The face starts to take shape.';

  @override
  String get pgS1Body =>
      'Nausea, often called morning sickness, can come at any time of day. Tiredness and needing to pee more are common too.';

  @override
  String get pgS1Tip =>
      'Small, frequent meals and dry snacks can ease nausea. Get medical help if you can’t keep fluids down.';

  @override
  String get pgS2Baby =>
      'All the major organs are forming. Fingers and toes separate, and the baby makes small movements you can’t feel yet.';

  @override
  String get pgS2Body =>
      'Your waist may start to thicken. Nausea often eases toward the end of the first trimester.';

  @override
  String get pgS2Tip =>
      'Ask about first-trimester screening and the dating scan.';

  @override
  String get pgS3Baby =>
      'The bones are hardening, and the baby can make facial expressions.';

  @override
  String get pgS3Body =>
      'Many people feel more energetic in the second trimester, and the bump may start to show.';

  @override
  String get pgS3Tip =>
      'Gentle regular exercise, like walking or swimming, is usually good for you and your baby.';

  @override
  String get pgS4Baby =>
      'The baby can now hear sounds. Fine hair and a protective coating cover the skin.';

  @override
  String get pgS4Body =>
      'You may feel the first flutters of movement, often between weeks 16 and 22.';

  @override
  String get pgS4Tip =>
      'The mid-pregnancy anatomy scan usually happens around weeks 18 to 22.';

  @override
  String get pgS5Baby =>
      'The baby is gaining weight, sleeps and wakes in cycles, and the movements get stronger.';

  @override
  String get pgS5Body =>
      'Backache, leg cramps and heartburn can appear as your bump grows.';

  @override
  String get pgS5Tip =>
      'Sleeping on your side, with a pillow between your knees, can be more comfortable.';

  @override
  String get pgS6Baby =>
      'The lungs keep developing, and the eyes can open and close. The baby reacts to light and sound.';

  @override
  String get pgS6Body =>
      'You may feel short of breath or notice swollen feet. A glucose test is often offered around now.';

  @override
  String get pgS6Tip =>
      'From week 28, get to know your baby’s usual pattern of movements.';

  @override
  String get pgS7Baby =>
      'The baby is putting on fat, which will help control body temperature after birth.';

  @override
  String get pgS7Body =>
      'Practice contractions can tighten your belly now and then, and sleep may get harder.';

  @override
  String get pgS7Tip =>
      'Start thinking about your birth preferences and who will support you.';

  @override
  String get pgS8Baby =>
      'Most organs are mature; the lungs are among the last to finish. Many babies turn head down.';

  @override
  String get pgS8Body =>
      'Pressure low in your belly and needing to pee often are common as the baby moves lower.';

  @override
  String get pgS8Tip =>
      'Pack a hospital bag and keep important phone numbers close at hand.';

  @override
  String get pgS9Baby =>
      'From week 37 the baby is considered full term and ready for life outside the womb.';

  @override
  String get pgS9Body =>
      'Watch for signs of labour: regular contractions that get stronger, or your waters breaking.';

  @override
  String get pgS9Tip =>
      'Rest when you can, and call your maternity unit if you think labour has started.';

  @override
  String get pgS10Baby =>
      'Going past the due date is common. The baby keeps growing and is checked more closely.';

  @override
  String get pgS10Body =>
      'Your care team may talk with you about extra checks and when to consider starting labour.';

  @override
  String get pgS10Tip =>
      'Keep paying attention to movements, and call your maternity unit right away if they slow down.';

  @override
  String pgWeek(int week) {
    return 'Week $week';
  }

  @override
  String pgWeekDay(int week, int day) {
    String _temp0 = intl.Intl.pluralLogic(
      day,
      locale: localeName,
      other: 'Week $week, day $day',
      zero: 'Week $week',
    );
    return '$_temp0';
  }

  @override
  String pgSizeOf(String fruit) {
    return 'About the size of $fruit';
  }

  @override
  String pgDaysToGo(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days to go',
      one: '1 day to go',
      zero: 'Due today',
    );
    return '$_temp0';
  }

  @override
  String pgDue(String date) {
    return 'Due $date';
  }

  @override
  String pgProgress(int week) {
    return '$week of 40 weeks';
  }

  @override
  String pgAskQ(int week) {
    return 'I’m in week $week of my pregnancy. What’s normal to feel this week, and what can help?';
  }

  @override
  String get progSection => '7-day programs';

  @override
  String get progStart => 'Start the program';

  @override
  String get progDoneButton => 'Mark today as done';

  @override
  String get progDoneToday => 'Done for today. See you tomorrow!';

  @override
  String get progComplete => 'Program complete! 🎉';

  @override
  String get progCompleteBody =>
      'You kept going for 7 days. Keep what helped you most.';

  @override
  String get progStop => 'Stop the program';

  @override
  String get progAgain => 'Start again';

  @override
  String get progSleepName => 'Sleep better before your period';

  @override
  String get progSleepDesc =>
      '7 small steps for calmer evenings and deeper sleep.';

  @override
  String get progSleepD1T => 'Set a wind-down time';

  @override
  String get progSleepD1B =>
      'Pick a time 30 minutes before bed to dim the lights and put screens away.';

  @override
  String get progSleepD2T => 'Cool, dark, quiet';

  @override
  String get progSleepD2B =>
      'Make your room a little cooler and darker tonight. Body temperature often rises before your period.';

  @override
  String get progSleepD3T => 'Caffeine curfew';

  @override
  String get progSleepD3B =>
      'No caffeine after 2 pm today, and notice how you fall asleep.';

  @override
  String get progSleepD4T => 'A short evening walk';

  @override
  String get progSleepD4B =>
      'Ten minutes of gentle walking in the early evening can help you sleep more deeply.';

  @override
  String get progSleepD5T => 'A magnesium-rich dinner';

  @override
  String get progSleepD5B =>
      'Add leafy greens, nuts or legumes to dinner. Many people find it calming.';

  @override
  String get progSleepD6T => 'Write it down';

  @override
  String get progSleepD6B =>
      'Spend five minutes writing tomorrow’s to-dos so your mind can rest.';

  @override
  String get progSleepD7T => 'Keep the rhythm';

  @override
  String get progSleepD7B =>
      'Go to bed and wake up at the same time, even at the weekend. You’ve built a routine!';

  @override
  String get progPmsName => 'Ease PMS naturally';

  @override
  String get progPmsDesc =>
      '7 days of small habits for the week before your period.';

  @override
  String get progPmsD1T => 'Notice your signs';

  @override
  String get progPmsD1B =>
      'Log how you feel today. Knowing your own signs is the first step.';

  @override
  String get progPmsD2T => 'Less salt, more water';

  @override
  String get progPmsD2B =>
      'Choose fresh foods over salty snacks and drink water through the day to ease bloating.';

  @override
  String get progPmsD3T => 'Move gently';

  @override
  String get progPmsD3B =>
      'Twenty minutes of walking, yoga or dancing can lift your mood and ease cramps.';

  @override
  String get progPmsD4T => 'Steady meals';

  @override
  String get progPmsD4B =>
      'Eat regular meals with protein and fibre to keep energy and cravings steadier.';

  @override
  String get progPmsD5T => 'Breathe out stress';

  @override
  String get progPmsD5B =>
      'Try 4-7-8 breathing for two minutes: in for 4, hold for 7, out for 8.';

  @override
  String get progPmsD6T => 'Warmth and rest';

  @override
  String get progPmsD6B =>
      'Plan a cosy evening: a warm drink, a heat pad and an early night.';

  @override
  String get progPmsD7T => 'Plan ahead';

  @override
  String get progPmsD7B =>
      'Note what helped most this week and plan it for the days before your next period.';

  @override
  String progDayOf(int day) {
    return 'Day $day of 7';
  }

  @override
  String get rcCard => 'Your last cycle in review';

  @override
  String get rcInRange => 'That’s within the usual range of 21 to 35 days.';

  @override
  String get rcOutRange =>
      'That’s outside the usual 21 to 35 days. One cycle like this can happen; if it repeats, talk to a doctor.';

  @override
  String get rcPeriodBody => 'A usual period lasts 2 to 7 days.';

  @override
  String get rcLoggedBody =>
      'Every day you log makes your estimates and patterns more accurate.';

  @override
  String get rcMoodBody => 'Moods often follow your hormones across the cycle.';

  @override
  String get rcEndT => 'Ready for a new cycle';

  @override
  String get rcEndB =>
      'Your estimates are updated. See you at your next review.';

  @override
  String rcLengthT(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Your cycle lasted $days days',
      one: 'Your cycle lasted 1 day',
    );
    return '$_temp0';
  }

  @override
  String rcPeriodT(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Your period lasted $days days',
      one: 'Your period lasted 1 day',
    );
    return '$_temp0';
  }

  @override
  String rcLoggedT(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'You logged $days days',
      one: 'You logged 1 day',
      zero: 'No days logged this time',
    );
    return '$_temp0';
  }

  @override
  String rcSymptomT(String symptom) {
    return 'Most logged: $symptom';
  }

  @override
  String rcSymptomB(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Logged $count times. Ask Petaly what may help next time.',
      one: 'Logged once. Ask Petaly what may help next time.',
    );
    return '$_temp0';
  }

  @override
  String rcMoodT(String mood) {
    return 'Your most common mood: $mood';
  }

  @override
  String get setTitle => 'Settings';

  @override
  String get setPremiumActive => 'Active';

  @override
  String get setPremiumSoon => 'Coming soon · Tracking stays free';

  @override
  String get setManageSubscription => 'Manage subscription';

  @override
  String get setPrivacyPolicy => 'Privacy policy';

  @override
  String get setTerms => 'Terms of use';

  @override
  String get setDefaultCycle => 'Default cycle length';

  @override
  String get setPeriodLength => 'Period length';

  @override
  String get setLengthsHint =>
      'Used until you have logged 2 or more cycles. Then your real average is used.';

  @override
  String get setDailyPlan => 'Daily plan';

  @override
  String get setTrackingGoal => 'Tracking goal';

  @override
  String get setGoalRoutine => 'Build a daily routine';

  @override
  String get setTimeToMove => 'Time to move';

  @override
  String setMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String get setFoodPreference => 'Food preference';

  @override
  String get setFoodEverything => 'Everything';

  @override
  String get setFoodVegetarian => 'Vegetarian';

  @override
  String get setFoodVegan => 'Vegan';

  @override
  String get setEnergyMode => 'Energy mode';

  @override
  String get setEnergyModeHint =>
      'Plan around your daily check-in and pause cycle estimates.';

  @override
  String get setRemindersAllOff => 'All off';

  @override
  String setRemindersOn(int count) {
    return '$count on';
  }

  @override
  String get setUnits => 'Units';

  @override
  String get setUnitsImperial => 'lb and °F';

  @override
  String get setUnitsMetric => 'kg and °C';

  @override
  String get setDataLocal => 'Your data stays on this phone';

  @override
  String get setDataLocalHint => 'Nothing is uploaded or shared.';

  @override
  String get setExport => 'Export my data';

  @override
  String get setExportHint => 'A spreadsheet (CSV) and a full copy (JSON).';

  @override
  String get setExportEmpty => 'Nothing to export yet. Log a day first.';

  @override
  String get setExportSubject => 'My Petaly data';

  @override
  String get setExportFailed => 'Couldn\'t open sharing. Try again.';

  @override
  String get setDeleteAll => 'Delete all my data';

  @override
  String get setDeleteTitle => 'Delete everything?';

  @override
  String get setDeleteBody =>
      'This removes all periods, logs and settings from this phone. It can\'t be undone.';

  @override
  String get setDeleteConfirm => 'Delete everything';

  @override
  String setFooter(String version) {
    return 'Petaly $version · Your entries are stored on this device.';
  }

  @override
  String get remTitle => 'Reminders';

  @override
  String get remIntro =>
      'Only the ones you turn on. No ads, no marketing, ever.';

  @override
  String get remBlocked =>
      'Notifications are off for Petaly. Turn them on in your phone’s Settings → Petaly → Notifications, then try again.';

  @override
  String get remSectionCycle => 'Your cycle';

  @override
  String get remPregnancyPaused =>
      'Cycle reminders are paused while you follow your pregnancy.';

  @override
  String get remPeriodSoon => 'Period coming soon';

  @override
  String remPeriodSoonHint(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days before it may start',
      one: '1 day before it may start',
    );
    return '$_temp0';
  }

  @override
  String get remPeriodStart => 'Did your period start?';

  @override
  String get remPeriodStartHint => 'On the most likely day';

  @override
  String get remFertile => 'Fertile window';

  @override
  String get remFertileOff => 'Needs estimates (energy mode is on)';

  @override
  String get remFertileHint => 'When it may start (estimate)';

  @override
  String get remCycleAt => 'Cycle reminders at';

  @override
  String get remSectionDaily => 'Every day';

  @override
  String get remDaily => 'Daily check-in';

  @override
  String remAt(String time) {
    return 'At $time';
  }

  @override
  String get remTime => 'Time';

  @override
  String get remPill => 'Pill reminder';

  @override
  String get remSectionPrivacy => 'Privacy';

  @override
  String get remDiscreet => 'Discreet text';

  @override
  String get remDiscreetHint => 'The lock screen never says “period”.';

  @override
  String get remFooter =>
      'Reminders are scheduled on this phone. Nothing is sent to a server.';

  @override
  String get remPickTitle => 'Remind me at';

  @override
  String remChangeTime(String label, String time) {
    return '$label $time. Change';
  }

  @override
  String get remDaysBefore => 'Days before';

  @override
  String get remOneLess => 'One day less';

  @override
  String get remOneMore => 'One day more';

  @override
  String remPreviewLabel(String title, String body) {
    return 'Lock screen preview: $title. $body';
  }

  @override
  String get remNow => 'now';

  @override
  String get notifDailyTitle => 'How do you feel today?';

  @override
  String get notifDailyBody =>
      'A 10-second check-in helps Petaly learn your patterns.';

  @override
  String get notifDailyQuiet => 'Time for your check-in.';

  @override
  String get notifPillTitle => 'Pill reminder';

  @override
  String get notifPillBody => 'Time to take your pill.';

  @override
  String get notifPillQuiet => 'Your daily reminder.';

  @override
  String get notifPeriodSoonTitle => 'Your period may start soon';

  @override
  String notifPeriodSoonBody(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other:
          'It may start in about $days days. An estimate based on your cycles.',
      one: 'It may start in about 1 day. An estimate based on your cycles.',
    );
    return '$_temp0';
  }

  @override
  String get notifGentle => 'A gentle reminder from Petaly.';

  @override
  String get notifPeriodStartTitle => 'Has your period started?';

  @override
  String get notifPeriodStartBody =>
      'Log it in Petaly and your estimates update right away.';

  @override
  String get notifQuickCheckIn => 'Time for a quick check-in.';

  @override
  String get notifFertileTitle => 'Your fertile window may start today';

  @override
  String get notifFertileBody => 'An estimate, not a method of contraception.';

  @override
  String get notifTrialTitle => 'Your free trial ends in 2 days';

  @override
  String get notifTrialBody =>
      'Your free trial ends in 2 days. You won\'t be charged if you cancel before.';

  @override
  String get notifTrialQuiet =>
      'A reminder about your account. Open Petaly for details.';

  @override
  String get premTitle => 'Petaly Premium';

  @override
  String get premClose => 'Close Premium';

  @override
  String get premHeadlineActive => 'Your space for more insight';

  @override
  String get premHeadline => 'A little more insight,\nwith Petaly Premium';

  @override
  String get premFree => 'Your cycle tracking stays free. Always.';

  @override
  String get premBenefitAi => 'More room for your questions';

  @override
  String get premBenefitAiDetail => 'Many more questions, every day';

  @override
  String get premBenefitInsights => 'A closer look at your patterns';

  @override
  String get premBenefitInsightsDetail =>
      'Your full cycle history and symptom patterns';

  @override
  String get premBenefitReport => 'Time to reflect on your week';

  @override
  String get premBenefitReportDetail =>
      'A weekly AI summary and a PDF for your doctor';

  @override
  String get premPlannedUsd => 'Planned plans · USD';

  @override
  String get premPlannedTag => 'Planned · USD';

  @override
  String get premYearly => 'Yearly';

  @override
  String get premMonthly => 'Monthly';

  @override
  String premPerYear(String price) {
    return '$price/year';
  }

  @override
  String premPerMonth(String price) {
    return '$price/month';
  }

  @override
  String premAboutMonthly(String price) {
    return 'about $price/month';
  }

  @override
  String premTrialYear(int days, String price) {
    return '$days-day free trial, then $price/year. Cancel anytime in Settings. Renews automatically unless you cancel at least 24 hours before the trial ends.';
  }

  @override
  String premRenewYear(String price) {
    return '$price/year. Renews automatically. Cancel anytime in Settings.';
  }

  @override
  String premTrialMonth(int days, String price) {
    return '$days-day free trial, then $price/month. Cancel anytime in Settings. Renews automatically unless you cancel at least 24 hours before the trial ends.';
  }

  @override
  String premRenewMonth(String price) {
    return '$price/month. Renews automatically. Cancel anytime in Settings.';
  }

  @override
  String premPlannedOffer(String price) {
    return 'Planned annual offer: 7-day free trial, then $price/year. Cancel anytime in Settings. Eligibility is confirmed by the store.';
  }

  @override
  String get premSoon =>
      'Couldn’t load the plans. Check your connection and try again.';

  @override
  String get premActiveNote => 'Premium is active on your account.';

  @override
  String get premActiveButton => 'Premium active';

  @override
  String get premStartTrial => 'Start free trial';

  @override
  String get premContinue => 'Continue with Premium';

  @override
  String get premRestore => 'Restore purchases';

  @override
  String get premRestored => 'Purchases restored.';

  @override
  String get premNoSubscription => 'No active subscription found.';

  @override
  String get premTerms => 'Terms';

  @override
  String get premPrivacy => 'Privacy';

  @override
  String get premLinkUnavailable =>
      'This page is not available yet. Please try again later.';

  @override
  String get premErrProcessing =>
      'Your purchase is still processing. Try restoring purchases shortly.';

  @override
  String get premErrNotFound =>
      'No active Premium subscription was found for this store account.';

  @override
  String get premErrUnreachable =>
      'Couldn\'t reach the store. Check your connection and try again.';

  @override
  String get premErrPurchaseFailed =>
      'Couldn\'t complete the purchase. Try again.';

  @override
  String get premErrRestoreFailed =>
      'Couldn\'t restore purchases. Check your connection and try again.';

  @override
  String get premErrUnavailable =>
      'Purchases are not available on this device yet. Try again later.';

  @override
  String get coreEstimate => 'Estimate';

  @override
  String get corePhasePeriod => 'Period';

  @override
  String get corePhaseFollicular => 'Follicular phase';

  @override
  String get corePhaseFertile => 'Fertile window (estimate)';

  @override
  String get corePhaseOvulation => 'Ovulation (estimate)';

  @override
  String get corePhaseLuteal => 'Luteal phase';

  @override
  String get corePeriodStartQuestion => 'When did your period start?';

  @override
  String get coreSavedToday => 'Period start saved for today.';

  @override
  String coreSavedOn(String date) {
    return 'Period start saved for $date.';
  }

  @override
  String get coreSavedOnTime =>
      'Saved. Right on the estimated day. Predictions updated.';

  @override
  String coreSavedEarlier(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other:
          'Saved. It came $days days earlier than estimated. Predictions updated.',
      one: 'Saved. It came 1 day earlier than estimated. Predictions updated.',
    );
    return '$_temp0';
  }

  @override
  String coreSavedLater(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other:
          'Saved. It came $days days later than estimated. Predictions updated.',
      one: 'Saved. It came 1 day later than estimated. Predictions updated.',
    );
    return '$_temp0';
  }

  @override
  String get coreSaveFailed => 'Couldn\'t save. Try again.';

  @override
  String get coreChooseDate => 'Choose a date';

  @override
  String coreDateChange(String date) {
    return 'Date, $date. Change';
  }

  @override
  String get corePrevMonth => 'Previous month';

  @override
  String get coreNextMonth => 'Next month';

  @override
  String get coreProgress => 'Progress';

  @override
  String coreStep(int current, int total) {
    return 'Step $current of $total';
  }

  @override
  String corePart(int current, int total) {
    return 'Part $current of $total';
  }

  @override
  String coreDaysUnit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'days',
      one: 'day',
    );
    return '$_temp0';
  }

  @override
  String coreDaysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days',
      one: '1 day',
    );
    return '$_temp0';
  }

  @override
  String get svViewProfile => 'View profile';

  @override
  String get svAddName => 'Add your name';

  @override
  String get svExperienceTitle => 'Your Petaly experience';

  @override
  String svModeChanged(String mode) {
    return 'Now: $mode';
  }

  @override
  String get svPremiumBody =>
      'Deeper insights and more answers. Tracking stays free.';

  @override
  String get svPremiumCta => 'See Premium';

  @override
  String get svSecCycle => 'Your cycle';

  @override
  String get svSecApp => 'App';

  @override
  String get svSecPrivacy => 'Privacy & data';

  @override
  String get svSecSubscription => 'Subscription';

  @override
  String get svSecAbout => 'Help & about';

  @override
  String get svCycleOvulation => 'Cycle and ovulation';

  @override
  String svCycleSummary(int cycle, int period) {
    return 'Cycle $cycle days · period $period days';
  }

  @override
  String get svPrivacyHint => 'Saved on this phone · export · delete';

  @override
  String get svAbout => 'About Petaly';

  @override
  String svAboutHint(String version) {
    return 'Version $version';
  }

  @override
  String get svProtectedTitle => 'Your data is protected';

  @override
  String get svProtectedBody =>
      'Your entries stay on this phone. No ads, no data selling, and you can delete everything anytime.';

  @override
  String get svLearnMore => 'Learn more';

  @override
  String get svProfileTitle => 'Profile';

  @override
  String get svChooseAvatar => 'Choose a picture';

  @override
  String get svAvatarInitial => 'Initial';

  @override
  String get svNameLabel => 'Your name';

  @override
  String get svNameHint => 'First name or nickname';

  @override
  String get svNameSaved => 'Name saved.';

  @override
  String get svLifestyle => 'Lifestyle';

  @override
  String get svLifestyleHint => 'Used for the ideas in your daily plan.';

  @override
  String get svPrivacyTitle => 'Privacy & data';

  @override
  String get svFactPhone => 'Your entries are saved on this phone.';

  @override
  String get svFactNoAds => 'No ads and no tracking for advertising.';

  @override
  String get svFactConsent =>
      'Nothing leaves your phone without asking you first.';

  @override
  String get svFactDelete => 'You can delete everything anytime.';

  @override
  String get svLegal => 'Legal';

  @override
  String get svAboutBody =>
      'Petaly helps you understand your cycle. It gives estimates and education, not medical advice or a diagnosis, and it is not a method of contraception. If something worries you, talk to a doctor or nurse.';

  @override
  String get svLicenses => 'Open-source licenses';

  @override
  String get svCredits =>
      'Illustrations and some icons: original Petaly artwork. Icons: Iconsax (MIT).';

  @override
  String get svPregnancyDueTitle => 'When is your due date?';

  @override
  String svAvatarPortrait(int n) {
    return 'Portrait $n';
  }

  @override
  String get svAiConsent => 'AI assistant';

  @override
  String get svAiConsentOn =>
      'On: your question and a summary of your logs go to Google when you ask';

  @override
  String get svAiConsentOff =>
      'Off: nothing is sent. Petaly asks again before your next question';

  @override
  String get shellToday => 'Today';

  @override
  String get shellCalendar => 'Calendar';

  @override
  String get shellInsights => 'Insights';

  @override
  String get shellAdvice => 'Advice';

  @override
  String get shellMessages => 'Messages';

  @override
  String get phasePeriod => 'Period';

  @override
  String get phaseFollicular => 'Follicular phase';

  @override
  String get phaseFertile => 'Fertile window (estimate)';

  @override
  String get phaseOvulation => 'Ovulation (estimate)';

  @override
  String get phaseLuteal => 'Luteal phase';

  @override
  String get phaseShortFertile => 'Fertile window';

  @override
  String get phaseShortOvulation => 'Ovulation';

  @override
  String get phaseHintMenstruation =>
      'Energy is often lower during a period. Rest and warmth can ease cramps.';

  @override
  String get phaseHintFollicular =>
      'Many people feel more energy now as estrogen rises.';

  @override
  String get phaseHintFertile =>
      'This is your estimated fertile window. Not a method of contraception.';

  @override
  String get phaseHintOvulation =>
      'Ovulation may happen around today. This is an estimate, not a method of contraception.';

  @override
  String get phaseHintLuteal =>
      'Energy often dips in the days before a period. Earlier nights can help.';

  @override
  String get todayStatusEnergy => 'Plan around your energy';

  @override
  String get todayStatusNoData => 'Add your last period to see your cycle';

  @override
  String todayStatusPeriodDay(int day) {
    return 'Period day $day';
  }

  @override
  String todayStatusRange(int from, int to) {
    String _temp0 = intl.Intl.pluralLogic(
      to,
      locale: localeName,
      other: 'Period may start in $from–$to days',
      one: 'Period may start in $from–$to day',
    );
    return '$_temp0';
  }

  @override
  String todayStatusInDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Period may start in $days days',
      one: 'Period may start in 1 day',
    );
    return '$_temp0';
  }

  @override
  String todaySubEstimatedFor(String date) {
    return 'Estimated for $date';
  }

  @override
  String get todaySubVaries =>
      'Your cycles vary, so this is a window, not a date.';

  @override
  String get todayStatusTomorrow => 'Period may start tomorrow';

  @override
  String get todayStatusToday => 'Period expected today';

  @override
  String get todaySubExpectedToday =>
      'This is an estimate. Log it when it starts.';

  @override
  String get todayStatusAnyDay => 'Period may start any day now';

  @override
  String todaySubPastEstimate(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days past the estimate, still within your usual window.',
      one: '1 day past the estimate, still within your usual window.',
    );
    return '$_temp0';
  }

  @override
  String todayStatusLate(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Period is $days days later than estimated',
      one: 'Period is 1 day later than estimated',
    );
    return '$_temp0';
  }

  @override
  String get todaySubLate =>
      'Stress, travel or illness can delay a period. If you could be pregnant, a test can tell you.';

  @override
  String get todayEditPeriod => 'Edit period';

  @override
  String get todayLogPeriodStart => 'Log period start';

  @override
  String get todayLogFeels => 'Log how today feels';

  @override
  String get todaySymptoms => 'Symptoms';

  @override
  String get todayLogTest => 'Log test';

  @override
  String get todayDailyInsights => 'My daily insights';

  @override
  String get todayDailyGuides => 'Daily guides';

  @override
  String get todayJournal => 'My journal';

  @override
  String get todayPatterns => 'My patterns';

  @override
  String get todayCycleHistory => 'Cycle history';

  @override
  String get todayRingDay => 'Day';

  @override
  String get todaySettingsTooltip => 'Settings';

  @override
  String get todayOpenCalendar => 'Open calendar';

  @override
  String get todayEnergyToday => 'Energy today';

  @override
  String get todayFutureSnack => 'You can log today or earlier days.';

  @override
  String get todayFertileEst => 'Fertile window (est.)';

  @override
  String get todayOvulationEst => 'Ovulation (est.)';

  @override
  String get todayEstimatesOnly =>
      'Estimates only. Not a method of contraception.';

  @override
  String todayDayCount(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days',
      one: '1 day',
    );
    return '$_temp0';
  }

  @override
  String get todayConfLearning => 'Learning';

  @override
  String get todayConfLow => 'Low confidence';

  @override
  String get todayConfGood => 'Good confidence';

  @override
  String get todayConfHigh => 'High confidence';

  @override
  String get todayNextPeriod => 'Next period';

  @override
  String todayMostLikely(String date) {
    return 'Most likely $date';
  }

  @override
  String todayNextSem(
    String from,
    String to,
    String likely,
    String confidence,
  ) {
    return 'Next period likely between $from and $to, most likely $likely. $confidence.';
  }

  @override
  String get todayEnergyModeNote =>
      'Energy mode is on, so Today shows no single date.';

  @override
  String get todayHowEstimate => 'How we estimate';

  @override
  String get todayHowLumaEstimates => 'How Petaly estimates';

  @override
  String todayWhyLearning(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other:
          'Based on your cycle length setting ($days days). Log your next period and Petaly starts learning your rhythm.',
      one: 'Based on your cycle length setting (1 day). Log your next period and Petaly starts learning your rhythm.',
    );
    return '$_temp0';
  }

  @override
  String todaySpanRange(int from, int to) {
    String _temp0 = intl.Intl.pluralLogic(
      to,
      locale: localeName,
      other: '$from–$to days',
      one: '$from–$to day',
    );
    return '$_temp0';
  }

  @override
  String todayWhyVaries(int n, String span) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other:
          'Your last $n cycles were $span, so the window is wider. That is common, and it gets sharper as you log.',
      one:
          'Your last cycle was $span, so the window is wider. That is common, and it gets sharper as you log.',
    );
    return '$_temp0';
  }

  @override
  String todayWhyFewBased(int n, String span) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Based on $n logged cycles ($span).',
      one: 'Based on 1 logged cycle ($span).',
    );
    return '$_temp0';
  }

  @override
  String todayWhyFewMore(int more) {
    String _temp0 = intl.Intl.pluralLogic(
      more,
      locale: localeName,
      other: 'Log $more more to sharpen it.',
      one: 'Log 1 more to sharpen it.',
    );
    return '$_temp0';
  }

  @override
  String todayWhySteady(int n, String span) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Based on your last $n cycles ($span).',
      one: 'Based on your last cycle ($span).',
    );
    return '$_temp0';
  }

  @override
  String get todayExpOwnTitle => 'From your own periods';

  @override
  String get todayExpOwnBody =>
      'We average your last 6 cycles. Before that, we use the cycle length you chose.';

  @override
  String get todayExpWindowTitle => 'A window, not one day';

  @override
  String get todayExpWindowBody =>
      'Cycles move by a few days, so we show the days your period is likely to start. The more your cycles vary, the wider it is.';

  @override
  String get todayExpSureTitle => 'How sure we are';

  @override
  String get todayExpSureBody =>
      'Learning: no full cycle yet. Low: 1–2 cycles or cycles that vary a lot. Good and High: 3 or more steady cycles.';

  @override
  String get todayExpLearnTitle => 'It learns as you log';

  @override
  String get todayExpLearnBody =>
      'Each period you log updates the window right away.';

  @override
  String get todayExpDisclaimer =>
      'Estimates only, not medical advice or a method of contraception.';

  @override
  String get todayPlanTitle => 'Your daily plan';

  @override
  String get todayPlanEnergyQ => 'How is your energy?';

  @override
  String get todayPlanLow => 'Low';

  @override
  String get todayPlanSteady => 'Steady';

  @override
  String get todayPlanHigh => 'High';

  @override
  String todayPlanMove(int minutes) {
    return 'Move · $minutes min';
  }

  @override
  String get todayPlanMeal => 'Meal idea';

  @override
  String get todayPlanCare => 'Self-care';

  @override
  String todayPlanSwap(String title) {
    return 'Swap $title';
  }

  @override
  String get todayPlanStop => 'Stop if anything hurts.';

  @override
  String get todayPlanUndone => 'Mark as unfinished';

  @override
  String get todayPlanDone => 'Mark done';

  @override
  String get todayIdeaMoveStrollTitle => 'An easy outdoor stroll';

  @override
  String get todayIdeaMoveStrollSteps =>
      'Choose a flat route. Walk at a relaxed pace, then ease back for the last few minutes.';

  @override
  String get todayIdeaMoveChairTitle => 'Gentle chair mobility';

  @override
  String get todayIdeaMoveChairSteps =>
      'Sit comfortably, roll your shoulders and circle your ankles. Alternate slow seated marches with breaks.';

  @override
  String get todayIdeaMoveLoopTitle => 'Your neighborhood loop';

  @override
  String get todayIdeaMoveLoopSteps =>
      'Start with an easy walk. Pick up the pace until it feels comfortable, then finish slowly.';

  @override
  String get todayIdeaMoveStretchTitle => 'A standing stretch break';

  @override
  String get todayIdeaMoveStretchSteps =>
      'March gently in place. Alternate side reaches and gentle calf stretches, pausing between movements.';

  @override
  String get todayIdeaMoveBriskTitle => 'Brisk walking intervals';

  @override
  String get todayIdeaMoveBriskSteps =>
      'Walk easily to warm up. Alternate a minute of brisk walking with a minute at an easy pace. Cool down slowly.';

  @override
  String get todayIdeaMoveCircuitTitle => 'A living-room circuit';

  @override
  String get todayIdeaMoveCircuitSteps =>
      'Warm up with easy marching. Alternate chair sit-to-stands, wall push-ups and side steps, resting between rounds.';

  @override
  String get todayIdeaMealChickpeaTitle => 'Lemon chickpea bowl';

  @override
  String get todayIdeaMealChickpeaSteps =>
      'Rinse chickpeas and slice cucumber. Toss with cooked rice, lemon juice and olive oil.';

  @override
  String get todayIdeaMealOatsTitle => 'Peanut butter oats';

  @override
  String get todayIdeaMealOatsSteps =>
      'Simmer rolled oats in water until soft. Stir in peanut butter and top with sliced banana.';

  @override
  String get todayIdeaMealLentilTitle => 'Tomato lentil toast';

  @override
  String get todayIdeaMealLentilSteps =>
      'Warm cooked lentils with chopped tomatoes. Spoon over toasted bread and add fresh herbs.';

  @override
  String get todayIdeaMealAvocadoTitle => 'Avocado lime toast';

  @override
  String get todayIdeaMealAvocadoSteps =>
      'Mash avocado with lime juice. Spread onto toast and top with sliced tomatoes.';

  @override
  String get todayIdeaMealYogurtTitle => 'Yogurt and berry bowl';

  @override
  String get todayIdeaMealYogurtSteps =>
      'Spoon plain yogurt into a bowl. Add berries, oats and a sprinkle of cinnamon.';

  @override
  String get todayIdeaMealTunaTitle => 'Tuna and cucumber wrap';

  @override
  String get todayIdeaMealTunaSteps =>
      'Mix canned tuna with lemon juice and olive oil. Add sliced cucumber and roll in a tortilla.';

  @override
  String get todayIdeaCareOutsideTitle => 'A quiet minute outside';

  @override
  String get todayIdeaCareOutsideSteps =>
      'Step outside or sit by a window. Notice three sounds around you and let your shoulders relax.';

  @override
  String get todayIdeaCareEveningTitle => 'Set up a restful evening';

  @override
  String get todayIdeaCareEveningSteps =>
      'Choose a wind-down time. Set aside something comforting to read and dim a nearby light.';

  @override
  String get todayIdeaCarePauseTitle => 'Pause between tasks';

  @override
  String get todayIdeaCarePauseSteps =>
      'Put your phone aside, take a comfortable seat and give yourself a minute before starting your next task.';

  @override
  String get todayPregJournal => 'Your pregnancy journal';

  @override
  String get todayPregDueToday => 'Your due date is today';

  @override
  String get todayPregTimeline => 'Your pregnancy timeline';

  @override
  String todayPregDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days until your due date',
      one: '1 day until your due date',
    );
    return '$_temp0';
  }

  @override
  String todayPregDueDate(String date) {
    return 'Estimated due date · $date';
  }

  @override
  String get todayPregDueHelp => 'Estimated due date';

  @override
  String get todayPregAddDue => 'Add estimated due date';

  @override
  String get todayPregEditDue => 'Edit due date';

  @override
  String get todayPregClear => 'Clear date';

  @override
  String get calGoToday => 'Go to today';

  @override
  String get calMonth => 'Month';

  @override
  String get calYear => 'Year';

  @override
  String get calPrevMonth => 'Previous month';

  @override
  String get calNextMonth => 'Next month';

  @override
  String get calPrevYear => 'Previous year';

  @override
  String get calNextYear => 'Next year';

  @override
  String get calPredictionsUpdated => 'Predictions updated';

  @override
  String get calSaveError => 'Couldn\'t save your period days. Try again.';

  @override
  String get calLegendPredicted => 'Predicted period';

  @override
  String get calLegendPossible => 'May start (wide window)';

  @override
  String get calPredictedEst => 'Predicted period (estimate)';

  @override
  String calCycleDay(int day) {
    return 'Cycle day $day';
  }

  @override
  String get calPeriodStarted => 'Period started';

  @override
  String calFlow(String flow) {
    return 'Flow: $flow';
  }

  @override
  String calOvulationTest(String result) {
    return 'Ovulation test: $result';
  }

  @override
  String calPregnancyTest(String result) {
    return 'Pregnancy test: $result';
  }

  @override
  String calWater(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count glasses of water',
      one: '1 glass of water',
    );
    return '$_temp0';
  }

  @override
  String get calFutureEmpty => 'You can log this day when it comes.';

  @override
  String get calNothingLogged => 'No symptoms or activities logged.';

  @override
  String get calLogDay => 'Log this day';

  @override
  String get calEditDay => 'Edit this day';

  @override
  String get calStatPeriodDays => 'Period days logged';

  @override
  String get calStatCycles => 'Cycles tracked';

  @override
  String get calNoDataBanner => 'Log your last period to see predictions.';

  @override
  String get calTapDays => 'Tap the days you had your period.';

  @override
  String calDaysSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days selected',
      one: '1 day selected',
    );
    return '$_temp0';
  }

  @override
  String get calSaving => 'Saving…';

  @override
  String get calFooterHint =>
      'Tap a day to edit it. Future days can\'t be logged yet.';

  @override
  String get calSemSeparator => ', ';

  @override
  String get calSemLogged => 'logged period';

  @override
  String get calSemPredicted => 'predicted period';

  @override
  String get calSemPossible => 'period may start';

  @override
  String get calSemFertile => 'estimated fertile window';

  @override
  String get calSemOvulation => 'estimated ovulation';

  @override
  String get calSemToday => 'today';

  @override
  String get calSemHasLog => 'has a log';

  @override
  String get calSemUnavailable => 'unavailable';

  @override
  String get insNeeds3 => 'Needs 3 cycles';

  @override
  String get insVeryRegular => 'Very regular';

  @override
  String get insFairlyRegular => 'Fairly regular';

  @override
  String get insIrregular => 'Irregular';

  @override
  String get insAvgCycle => 'Average cycle';

  @override
  String get insPeriodSetting => 'Period length (setting)';

  @override
  String get insAvgPeriod => 'Average period';

  @override
  String get insCyclesLogged => 'Cycles logged';

  @override
  String get insRegularity => 'Regularity';

  @override
  String insUnitDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'days',
      one: 'day',
    );
    return '$_temp0';
  }

  @override
  String get insLog2 => 'Log 2 periods to see your cycle length.';

  @override
  String get insUntilThen =>
      'Until then, the numbers above come from your settings.';

  @override
  String get insTopSymptoms => 'Most logged symptoms';

  @override
  String get insSymptomsEmpty =>
      'Log your symptoms for a few days to see patterns.';

  @override
  String get insTopMoods => 'Most logged moods';

  @override
  String get insMoodsEmpty => 'Log your mood for a few days to see patterns.';

  @override
  String insDaySoFar(int day) {
    return 'Day $day so far';
  }

  @override
  String get insYourCycles => 'Your cycles';

  @override
  String get insShowFewer => 'Show fewer';

  @override
  String get insSeeAll => 'See all';

  @override
  String get insDashHint =>
      'Each dash is one day. Dark pink dashes are period days.';

  @override
  String insSemPeriodDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count period days',
      one: '1 period day',
    );
    return '$_temp0';
  }

  @override
  String get insPeriodLength => 'Period length';

  @override
  String insPeriodsLast(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Your periods last $days days on average',
      one: 'Your periods last 1 day on average',
    );
    return '$_temp0';
  }

  @override
  String get msgReview => 'Review your entry';

  @override
  String get msgReviewSub => 'Open the mood and symptoms you recorded today.';

  @override
  String get msgCheckin => 'Your daily check-in';

  @override
  String get msgCheckinSub => 'Record how you feel today.';

  @override
  String get msgCalendar => 'Your cycle calendar';

  @override
  String get msgCalendarSub => 'Browse previous days and edit an entry.';

  @override
  String get msgGuides => 'Guides for your day';

  @override
  String get msgGuidesSub => 'Read about your calendar, movement and meals.';

  @override
  String get tdAskDefault => 'Why do you feel like this today? Ask Petaly';

  @override
  String get tdAskPeriodQ => 'What can help me feel better during my period?';

  @override
  String get tdLogSymptoms => 'Log your symptoms';

  @override
  String get tdLoggedToday => 'Logged today';

  @override
  String get tdSymptomsToExpect => 'Symptoms to expect';

  @override
  String get tdChanceTitle => 'Chance of pregnancy today';

  @override
  String get tdChanceLow => 'Low';

  @override
  String get tdChanceMedium => 'Medium';

  @override
  String get tdChanceHigh => 'High';

  @override
  String get tdChanceLowBody =>
      'You are outside your estimated fertile window. The chance is lower, but never zero.';

  @override
  String get tdChanceHighBody =>
      'You are in your estimated fertile window. Sperm can live up to 5 days, and the egg about 1 day after ovulation.';

  @override
  String get tdStEstimateT => 'Only an estimate';

  @override
  String get tdStEstimateB =>
      'These days are estimated from your own logs and can be wrong. Petaly is not a form of contraception.';

  @override
  String get tdStMen1T => 'During your period';

  @override
  String get tdStMen1B =>
      'Cramps, low energy and lower back pain are common in the first days, as the uterus sheds its lining.';

  @override
  String get tdStMen2T => 'What can help';

  @override
  String get tdStMen2B =>
      'Warmth on your belly, gentle movement, enough water and iron-rich food like lentils or spinach.';

  @override
  String get tdStMen3T => 'When to see a doctor';

  @override
  String get tdStMen3B =>
      'If you soak a pad or tampon every hour for several hours, have severe pain, or feel faint, talk to a doctor.';

  @override
  String get tdStFol1T => 'Energy coming back';

  @override
  String get tdStFol1B =>
      'Estrogen rises after your period. Many people feel lighter, more focused and more social.';

  @override
  String get tdStFol2T => 'Skin and mood';

  @override
  String get tdStFol2B =>
      'Skin often looks clearer and mood feels steadier in this phase.';

  @override
  String get tdStFol3T => 'Make the most of it';

  @override
  String get tdStFol3B =>
      'A good time to start a new habit or a harder workout, if you feel like it.';

  @override
  String get tdStFer1T => 'Your fertile days';

  @override
  String get tdStFer1B =>
      'Discharge may become clearer and more slippery, and desire may rise.';

  @override
  String get tdStFer2T => 'Small signs';

  @override
  String get tdStFer2B =>
      'Some feel mild bloating, breast tenderness or a short twinge on one side of the lower belly.';

  @override
  String get tdStOvu1T => 'Around ovulation';

  @override
  String get tdStOvu1B =>
      'An egg is released. Some feel a short twinge on one side of the lower belly.';

  @override
  String get tdStOvu2T => 'Body signs';

  @override
  String get tdStOvu2B =>
      'Clear, stretchy discharge is common, and body temperature rises slightly afterwards.';

  @override
  String get tdStLut1T => 'Before your period';

  @override
  String get tdStLut1B =>
      'Progesterone rises, then both hormones drop. Bloating, cravings, tender breasts and mood changes are common.';

  @override
  String get tdStLut2T => 'What can help';

  @override
  String get tdStLut2B =>
      'Regular meals, less salt and caffeine, good sleep and gentle movement can ease PMS.';

  @override
  String get tdStLut3T => 'When to see a doctor';

  @override
  String get tdStLut3B =>
      'If mood changes are very strong or get in the way of daily life, talk to a doctor. Help exists.';

  @override
  String get tdStoryClose => 'Close';

  @override
  String get tdStoryNext => 'Next';

  @override
  String get tdStoryPrev => 'Previous';

  @override
  String get tdStoryAsk => 'Ask Petaly about it';

  @override
  String get tdMyCycles => 'My cycles';

  @override
  String get tdPrevCycle => 'Previous cycle length';

  @override
  String get tdPrevPeriod => 'Previous period length';

  @override
  String get tdNormal => 'Normal';

  @override
  String get tdOutside => 'Outside the usual range';

  @override
  String get tdRangesNote =>
      'Usual ranges: cycle 21–35 days, period 2–7 days. Education only, not a diagnosis.';

  @override
  String get tdCyclesEmpty => 'Log two periods to see your cycle length here.';

  @override
  String get tdLogPast => 'Log past periods';

  @override
  String tdAskSymptom(String symptom) {
    return '$symptom today? Ask Petaly why';
  }

  @override
  String tdAskSymptomQ(String symptom) {
    return 'I logged $symptom today. Why might that be, and what can help?';
  }

  @override
  String tdAskPeriod(int day) {
    return 'Day $day of your period? Ask Petaly what helps';
  }

  @override
  String tdStoryOf(int index, int total) {
    return 'Story $index of $total';
  }

  @override
  String get tdGreetMorning => 'Good morning';

  @override
  String get tdGreetAfternoon => 'Good afternoon';

  @override
  String get tdGreetEvening => 'Good evening';

  @override
  String tdGreetName(String greeting, String name) {
    return '$greeting, $name';
  }

  @override
  String get tdNoteTitle => 'Petaly’s note';

  @override
  String get tdFeelTitle => 'How do you feel today?';

  @override
  String get tdFeelSaved => 'Saved for today';

  @override
  String get tdAskWhy => 'Ask Petaly why';

  @override
  String get tdAskPill => 'Ask Petaly anything';

  @override
  String tdCycleDay(int day) {
    return 'Cycle day $day';
  }

  @override
  String get tdPhaseTrack => 'Your cycle phases';

  @override
  String get tdPhPeriod => 'Period';

  @override
  String get tdPhFollicular => 'Follicular';

  @override
  String get tdPhOvulation => 'Ovulation';

  @override
  String get tdPhLuteal => 'Luteal';

  @override
  String get ttcFertileTitle => 'Your fertile window is open';

  @override
  String get ttcFertileBody =>
      'These are your best days to try. Ovulation tests can show the hormone surge 24 to 36 hours before ovulation.';

  @override
  String get ttcSoonBody =>
      'Start ovulation tests a few days before, at the same time each day.';

  @override
  String get ttcTestInBody =>
      'Tests are most reliable from the day your period is due, unless your period starts first.';

  @override
  String get ttcTestNow => 'You can take a pregnancy test now';

  @override
  String get ttcTestNowBody =>
      'Your period is due. Most tests are reliable from today, and morning urine gives the clearest result.';

  @override
  String get ttcPositiveTitle => 'A positive pregnancy test?';

  @override
  String get ttcPositiveBody =>
      'Congratulations! Even a faint line usually means pregnant. Book an appointment to confirm, and let Petaly follow your pregnancy.';

  @override
  String get ttcSwitch => 'Switch to pregnancy mode';

  @override
  String get ttcLogOvu => 'Log ovulation test';

  @override
  String get ttcLogPreg => 'Log pregnancy test';

  @override
  String get ttcStripTitle => 'Read your ovulation test';

  @override
  String get ttcStripHint =>
      'Slide until the test line looks like the one on your strip.';

  @override
  String get ttcControl => 'Control line';

  @override
  String get ttcTestLine => 'Test line';

  @override
  String get ttcStripNeg => 'Lighter than the control line: negative.';

  @override
  String get ttcStripClose =>
      'Almost as dark: your surge may be starting. Test again later today.';

  @override
  String get ttcStripPos =>
      'As dark or darker: positive. Ovulation is likely in the next 24 to 36 hours.';

  @override
  String get ttcStripDone => 'Done';

  @override
  String get ttcReadStrip => 'Read my strip';

  @override
  String ttcSoonTitle(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Fertile window in $days days',
      one: 'Fertile window tomorrow',
    );
    return '$_temp0';
  }

  @override
  String ttcTestIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Time for a pregnancy test in $days days',
      one: 'Time for a pregnancy test tomorrow',
    );
    return '$_temp0';
  }

  @override
  String ttcTests(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ovulation tests this cycle',
      one: '1 ovulation test this cycle',
      zero: 'No ovulation test this cycle yet',
    );
    return '$_temp0';
  }

  @override
  String ttcLhPositive(String date) {
    return 'Positive on $date. Ovulation usually follows within 1 to 2 days (estimate).';
  }

  @override
  String get wrTitle => 'Your weekly report';

  @override
  String get wrLockedBody =>
      'Every week, Petaly reads your logs and writes a short, personal summary: what changed, what stood out, and one tip for the week ahead.';

  @override
  String get wrCreate => 'Write my report';

  @override
  String get wrWriting => 'Petaly is writing your report…';

  @override
  String get wrNotEnough => 'Log at least 2 days this week to get your report.';

  @override
  String get wrUpdate => 'Update the report';

  @override
  String get wrNote =>
      'Written by AI from your logs. Education only, not medical advice.';

  @override
  String wrWeekOf(String date) {
    return 'Week of $date';
  }

  @override
  String get wgEmpty => 'Open Petaly to log your period';

  @override
  String get wgUpdate => 'Open Petaly to update';

  @override
  String get wgPeriodToday => 'Period may start today';

  @override
  String get wgDiscreetToday => 'Next: today';

  @override
  String get wgEnergy => 'Plan your day with your energy';

  @override
  String get wgName => 'Your cycle today';

  @override
  String get wgDescription => 'Cycle day, phase and next period at a glance.';

  @override
  String wgDay(int day) {
    return 'Day $day';
  }

  @override
  String wgPeriodIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Period in $days days',
      one: 'Period in 1 day',
    );
    return '$_temp0';
  }

  @override
  String wgDiscreetIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Next in $days days',
      one: 'Next in 1 day',
    );
    return '$_temp0';
  }

  @override
  String wgPeriodDay(int day) {
    return 'Period · day $day';
  }

  @override
  String wgLate(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Period $days days late',
      one: 'Period 1 day late',
    );
    return '$_temp0';
  }
}
