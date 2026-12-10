// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get accTitle => 'الحساب والنسخ الاحتياطي';

  @override
  String get accRowSignedOut => 'احفظي نسخة من بياناتك';

  @override
  String get accHeroTitle => 'حافظي على بياناتك';

  @override
  String get accHeroBody =>
      'يعمل Petaly دون حساب، وتبقى بياناتك على هذا الهاتف. سجّلي الدخول للاحتفاظ بنسخة خاصة واستعادة كل شيء على هاتف جديد.';

  @override
  String get accPrivacy =>
      'لا يمكن قراءة نسختك الاحتياطية إلا من حسابك، ويمكنك حذفها في أي وقت.';

  @override
  String get accApple => 'المتابعة باستخدام Apple';

  @override
  String get accGoogle => 'المتابعة باستخدام Google';

  @override
  String get accOr => 'أو';

  @override
  String get accEmailHint => 'بريدك الإلكتروني';

  @override
  String get accSendLink => 'أرسلي لي رابط الدخول';

  @override
  String get accEmailInvalid => 'أدخلي بريداً إلكترونياً صحيحاً.';

  @override
  String get accSentTitle => 'تحقّقي من بريدك';

  @override
  String get accResend => 'إعادة الإرسال';

  @override
  String get accUseOther => 'استخدام بريد آخر';

  @override
  String get accBackupTitle => 'النسخ الاحتياطي';

  @override
  String get accNever => 'لم تُحفظ نسخة بعد';

  @override
  String get accSaving => 'جارٍ الحفظ…';

  @override
  String get accFailed => 'فشل الحفظ. تحقّقي من اتصالك وحاولي مرة أخرى.';

  @override
  String get accAuto => 'نسخ احتياطي تلقائي';

  @override
  String get accAutoHint => 'بعد ثوانٍ من كل تغيير.';

  @override
  String get accBackUpNow => 'احفظي الآن';

  @override
  String get accRestore => 'الاستعادة من النسخة';

  @override
  String get accRestoreTitle => 'استعادة نسختك الاحتياطية؟';

  @override
  String get accRestoreBody =>
      'ستُستبدل بيانات هذا الهاتف بالنسخة الاحتياطية من حسابك.';

  @override
  String get accRestoreConfirm => 'استعادة';

  @override
  String get accSignOut => 'تسجيل الخروج';

  @override
  String get accSignOutHint => 'تبقى بياناتك على هذا الهاتف.';

  @override
  String get accDelete => 'حذف الحساب';

  @override
  String get accDeleteTitle => 'حذف حسابك؟';

  @override
  String get accDeleteBody =>
      'سيؤدي هذا إلى حذف حسابك ونسخته الاحتياطية نهائياً. تبقى بيانات هذا الهاتف.';

  @override
  String get accDeleted => 'تم حذف حسابك.';

  @override
  String get accSignedOutToast =>
      'تم تسجيل الخروج. ما زالت بياناتك على هذا الهاتف.';

  @override
  String get accRestored => 'تمت استعادة نسختك الاحتياطية.';

  @override
  String get accBackedUp => 'تم الحفظ.';

  @override
  String get accChoiceTitle => 'تم العثور على نسخة احتياطية';

  @override
  String get accUseBackup => 'استخدام النسخة الاحتياطية';

  @override
  String get accKeepPhone => 'الاحتفاظ ببيانات هذا الهاتف';

  @override
  String get accKeepPhoneHint =>
      'ستُستبدل النسخة الاحتياطية ببيانات هذا الهاتف.';

  @override
  String get accErrUnavailable => 'الحسابات غير متاحة في هذا الإصدار.';

  @override
  String get accErrOffline =>
      'تعذّر الاتصال. تحقّقي من الإنترنت وحاولي مرة أخرى.';

  @override
  String get accErrFailed => 'حدث خطأ ما. حاولي مرة أخرى.';

  @override
  String get accCancel => 'إلغاء';

  @override
  String accSentBody(String email) {
    return 'أرسلنا رابط الدخول إلى $email. افتحيه على هذا الهاتف لتسجيل الدخول. قد يستغرق ذلك دقيقة.';
  }

  @override
  String accSignedInAs(String name) {
    return 'تم الدخول باسم $name';
  }

  @override
  String accLast(String time) {
    return 'آخر نسخة: $time';
  }

  @override
  String accChoiceBody(String date) {
    return 'في حسابك نسخة احتياطية من $date، وفي هذا الهاتف بيانات أيضاً. أيّها تريدين الاحتفاظ به؟';
  }

  @override
  String get advTitle => 'نصائح يومية';

  @override
  String get advSubtitle => 'قراءات قصيرة وواضحة عن دورتك وجسمك.';

  @override
  String get advSearchHint => 'ابحثي في المقالات';

  @override
  String get advClearSearch => 'مسح البحث';

  @override
  String get advAll => 'الكل';

  @override
  String get advSaved => 'المحفوظة';

  @override
  String get advGettingStarted => 'البداية';

  @override
  String get advSeeAll => 'عرض الكل';

  @override
  String advSeeAllIn(String section) {
    return 'عرض الكل في $section';
  }

  @override
  String advFeatured(String category) {
    return 'مميز · $category';
  }

  @override
  String advFeaturedLabel(String title) {
    return 'مميز: $title';
  }

  @override
  String get advRead => 'اقرئي';

  @override
  String advReadingTime(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'قراءة $minutes دقيقة',
      many: 'قراءة $minutes دقيقة',
      few: 'قراءة $minutes دقائق',
      two: 'قراءة دقيقتين',
      one: 'قراءة دقيقة واحدة',
      zero: 'قراءة أقل من دقيقة',
    );
    return '$_temp0';
  }

  @override
  String advReadingTimeLong(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'قراءة $minutes دقيقة',
      many: 'قراءة $minutes دقيقة',
      few: 'قراءة $minutes دقائق',
      two: 'قراءة دقيقتين',
      one: 'قراءة دقيقة واحدة',
      zero: 'قراءة أقل من دقيقة',
    );
    return '$_temp0';
  }

  @override
  String advArticleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مقال',
      many: '$count مقالًا',
      few: '$count مقالات',
      two: 'مقالان',
      one: 'مقال واحد',
      zero: 'لا توجد مقالات',
    );
    return '$_temp0';
  }

  @override
  String advNoMatchTitle(String query) {
    return 'لا توجد مقالات تطابق «$query».';
  }

  @override
  String get advNoMatchHint =>
      'جرّبي كلمة أخرى، مثل التقلصات أو النوم أو الإباضة.';

  @override
  String get advSavedEmptyTitle => 'لا يوجد شيء محفوظ بعد.';

  @override
  String get advSavedEmptyHint =>
      'اضغطي على علامة الحفظ أعلى أي مقال لتجديه هنا لاحقًا.';

  @override
  String get advSaveArticle => 'حفظ المقال';

  @override
  String get advRemoveSaved => 'إزالة من المحفوظة';

  @override
  String get advDoctorTitle => 'متى تراجعين الطبيب';

  @override
  String get advSources => 'المصادر';

  @override
  String get advEducationNote =>
      'للتثقيف فقط، وليست نصيحة طبية. إذا كان هناك ما يقلقك، تحدثي إلى طبيب أو ممرضة.';

  @override
  String get advKeepReading => 'تابعي القراءة';

  @override
  String get advCatCycle => 'دورتك';

  @override
  String get advCatPeriods => 'الدورة الشهرية';

  @override
  String get advCatSymptoms => 'الأعراض والجسم';

  @override
  String get advCatFertility => 'الخصوبة ومحاولة الحمل';

  @override
  String get advCatPregnancy => 'أساسيات الحمل';

  @override
  String get advCatMind => 'النفس والمزاج';

  @override
  String get advCatNutrition => 'التغذية والحركة';

  @override
  String get advCatApp => 'استخدام Petaly';

  @override
  String get askTitle => 'اسألي Petaly';

  @override
  String get askIntro =>
      'لماذا تشعرين هكذا اليوم؟ إجابات مبنية على تسجيلاتك أنتِ.';

  @override
  String get askEducation => 'للتثقيف فقط، وليست نصيحة طبية.';

  @override
  String get askSuggestToday => 'لماذا أشعر هكذا اليوم؟';

  @override
  String get askSuggestTired => 'لماذا أشعر بكل هذا التعب؟';

  @override
  String get askSuggestNormal => 'ما الطبيعي خلال دورتي؟';

  @override
  String get askSuggestCravings => 'لماذا أشتهي الطعام قبل الدورة؟';

  @override
  String get askHint => 'اسألي عن جسمك أو دورتك…';

  @override
  String get askSend => 'إرسال';

  @override
  String get askThinking => 'Petaly تفكّر… قد يستغرق ذلك دقيقة.';

  @override
  String get askConsentTitle => 'قبل سؤالك الأول';

  @override
  String get askConsentBody =>
      'للإجابة، يرسل Petaly سؤالك وملخصاً لتسجيلاتك (يوم الدورة ومرحلتها، وأطوال دوراتك، وما سجّلتِه في آخر 7 أيام مثل التدفق والأعراض والمزاج والعادات) إلى خدمة ذكاء اصطناعي تديرها Google. لا يُرسَل أبداً اسمك أو ملاحظاتك أو العلاقة الحميمة أو وزنك. لا يحفظ Petaly أي شيء. الإجابات للتثقيف فقط وليست نصيحة طبية.';

  @override
  String get askConsentAgree => 'أوافق';

  @override
  String get askConsentNotNow => 'ليس الآن';

  @override
  String get askLimit => 'استخدمتِ أسئلة اليوم المجانية. عودي غداً.';

  @override
  String get askErrNotConfigured => 'المساعدة ليست جاهزة بعد. حاولي لاحقاً.';

  @override
  String get askErrBusy => 'هناك أسئلة كثيرة الآن. حاولي بعد دقيقة.';

  @override
  String get askErrOffline => 'تعذّر الوصول إلى المساعدة. تحقّقي من اتصالك.';

  @override
  String get askErrFailed => 'حدث خطأ ما. حاولي مرة أخرى.';

  @override
  String get askNewChat => 'محادثة جديدة';

  @override
  String get askNotSaved => 'هذه المحادثة لا تُحفظ.';

  @override
  String askLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'بقي $count سؤال مجاني اليوم',
      many: 'بقي $count سؤالاً مجانياً اليوم',
      few: 'بقيت $count أسئلة مجانية اليوم',
      two: 'بقي سؤالان مجانيان اليوم',
      one: 'بقي سؤال مجاني واحد اليوم',
      zero: 'لم يبقَ سؤال مجاني اليوم',
    );
    return '$_temp0';
  }

  @override
  String get bdEnergy => 'الطاقة';

  @override
  String get bdSleep => 'النوم';

  @override
  String get bdMood => 'المزاج';

  @override
  String get bdFromLog => 'من سجلّك';

  @override
  String get bdEnergyV0 => 'أقل';

  @override
  String get bdEnergyV1 => 'في ارتفاع';

  @override
  String get bdEnergyV2 => 'في ذروتها';

  @override
  String get bdEnergyV3 => 'أهدأ';

  @override
  String get bdSleepV0 => 'تحتاجين راحة';

  @override
  String get bdSleepV1 => 'مريح';

  @override
  String get bdSleepV2 => 'مستقر غالبًا';

  @override
  String get bdSleepV3 => 'أخفّ';

  @override
  String get bdMoodV0 => 'هادئة ومتأمّلة';

  @override
  String get bdMoodV1 => 'أكثر إشراقًا';

  @override
  String get bdMoodV2 => 'اجتماعية';

  @override
  String get bdMoodV3 => 'أكثر حساسية';

  @override
  String get bdEnergyB0 =>
      'تكون الهرمونات في أدنى مستوياتها أثناء الدورة، فتشعر كثيرات بالبطء. الحركة الخفيفة والأطعمة الغنية بالحديد قد تساعد.';

  @override
  String get bdEnergyB1 =>
      'يرتفع الإستروجين بعد الدورة. تشعر كثيرات بطاقة وتركيز أكبر: وقت جيد لبدء أشياء جديدة.';

  @override
  String get bdEnergyB2 =>
      'يبلغ الإستروجين ذروته حول الإباضة. تشعر كثيرات بأعلى طاقة وبرغبة أكبر في التواصل.';

  @override
  String get bdEnergyB3 =>
      'يرتفع البروجسترون بعد الإباضة. غالبًا ما تهدأ الطاقة، خاصة في الأيام الأخيرة قبل الدورة.';

  @override
  String get bdSleepB0 =>
      'قد تؤثر التقلصات وتغيّر الهرمونات على النوم أثناء الدورة. النوم مبكرًا وقليل من الدفء قد يساعدان.';

  @override
  String get bdSleepB1 =>
      'تنام كثيرات جيدًا في هذه المرحلة. موعد نوم ثابت يساعدك على راحة أفضل.';

  @override
  String get bdSleepB2 =>
      'غالبًا ما يكون النوم مستقرًا حول الإباضة. ضوء الصباح يساعدك على الحفاظ على إيقاعك.';

  @override
  String get bdSleepB3 =>
      'يرفع البروجسترون حرارة الجسم قليلًا، لذا قد يصبح النوم أخفّ قبل الدورة. غرفة أبرد قد تساعد.';

  @override
  String get bdMoodB0 =>
      'ترغب كثيرات في الهدوء أثناء الدورة. إنه وقت جيد للتمهّل والاهتمام بنفسك.';

  @override
  String get bdMoodB1 =>
      'غالبًا ما يحسّن ارتفاع الإستروجين المزاج والحماس. لاحظي ما يبدو سهلًا هذا الأسبوع.';

  @override
  String get bdMoodB2 => 'تشعر كثيرات بثقة أكبر وبرغبة في التواصل حول الإباضة.';

  @override
  String get bdMoodB3 =>
      'قد تجعل تقلبات الهرمونات المشاعر أقوى قبل الدورة. هذا شائع ويزول.';

  @override
  String get bdAskEnergy => 'لماذا طاقتي هكذا اليوم؟';

  @override
  String get bdAskSleep => 'لماذا يتغيّر نومي خلال دورتي؟';

  @override
  String get bdAskMood => 'لماذا يتغيّر مزاجي خلال دورتي؟';

  @override
  String get cvPredicted => 'متوقعة';

  @override
  String get cvFertile => 'خصوبة';

  @override
  String get cvMayStart => 'قد تبدأ';

  @override
  String get cvEstimates => 'الأيام المتوقعة وفترة الخصوبة والإباضة تقديرات.';

  @override
  String get appName => 'Petaly';

  @override
  String get commonContinue => 'متابعة';

  @override
  String get commonDone => 'تم';

  @override
  String get commonCancel => 'إلغاء';

  @override
  String get commonSave => 'حفظ';

  @override
  String get commonBack => 'رجوع';

  @override
  String get commonClose => 'إغلاق';

  @override
  String get commonSkipForNow => 'تخطَّ الآن';

  @override
  String get commonGotIt => 'فهمت';

  @override
  String get commonTryAgain => 'حاولي مرة أخرى.';

  @override
  String get commonToday => 'اليوم';

  @override
  String get settingsLanguage => 'اللغة';

  @override
  String get settingsLanguageSystem => 'لغة الهاتف';

  @override
  String get settingsLanguageSheetTitle => 'اختاري لغتك';

  @override
  String settingsLanguageSystemHint(String language) {
    return 'حسب هاتفك: $language';
  }

  @override
  String get logPrevDay => 'اليوم السابق';

  @override
  String get logNextDay => 'اليوم التالي';

  @override
  String logCycleDay(int day) {
    return 'اليوم $day من الدورة';
  }

  @override
  String get logSearchHint => 'ابحثي عن الأعراض، المزاج، الاختبارات…';

  @override
  String get logSearchClear => 'مسح البحث';

  @override
  String logNoMatch(String query) {
    return 'لا نتائج لـ «$query». جرّبي كلمة أخرى.';
  }

  @override
  String get logCategories => 'الفئات';

  @override
  String get logEdit => 'تعديل';

  @override
  String get logEditCategories => 'تعديل الفئات';

  @override
  String get logSaveDay => 'حفظ اليوم';

  @override
  String get logSavedToday => 'تم الحفظ لليوم.';

  @override
  String logSavedOn(String date) {
    return 'تم الحفظ: $date.';
  }

  @override
  String get logSaveDayError => 'تعذّر حفظ هذا اليوم. حاولي مرة أخرى.';

  @override
  String get logSaveStorageError =>
      'تعذّر الحفظ. ربما امتلأت مساحة هاتفك. وفّري بعض المساحة ثم حاولي مرة أخرى.';

  @override
  String get logCatPeriod => 'الدورة الشهرية';

  @override
  String get logCatMood => 'المزاج';

  @override
  String get logCatSymptoms => 'الأعراض';

  @override
  String get logCatDischarge => 'الإفرازات المهبلية';

  @override
  String get logCatSex => 'العلاقة الحميمة والرغبة';

  @override
  String get logCatActivity => 'النشاط البدني';

  @override
  String get logCatTests => 'الاختبارات';

  @override
  String get logCatPills => 'الحبوب';

  @override
  String get logCatWater => 'الماء';

  @override
  String get logCatWeight => 'الوزن';

  @override
  String get logCatTemperature => 'حرارة الجسم القاعدية';

  @override
  String get logCatNotes => 'ملاحظات';

  @override
  String get logKwPeriod => 'النزيف بداية';

  @override
  String get logKwWater => 'شرب أكواب';

  @override
  String get logKwWeight => 'كغ رطل';

  @override
  String get logKwTemperature => 'حرارة الجسم';

  @override
  String get logKwTests => 'الإباضة الحمل اختبار';

  @override
  String get logKwPills => 'إضافة حبة منع الحمل';

  @override
  String get logPeriodStarted => 'بدأت الدورة في هذا اليوم';

  @override
  String get logOvulationTest => 'نتيجة اختبار الإباضة';

  @override
  String get logPregnancyTest => 'نتيجة اختبار الحمل';

  @override
  String get logWaterServing => 'كوب واحد = 250 مل';

  @override
  String get logWaterLess => 'كوب أقل';

  @override
  String get logWaterMore => 'كوب إضافي';

  @override
  String logWaterGoal(int goal) {
    String _temp0 = intl.Intl.pluralLogic(
      goal,
      locale: localeName,
      other: '/ $goal كوب',
      many: '/ $goal كوبًا',
      few: '/ $goal أكواب',
      two: '/ كوبان',
      one: '/ كوب واحد',
      zero: '/ 0 كوب',
    );
    return '$_temp0';
  }

  @override
  String logWaterValue(int count, int goal) {
    String _temp0 = intl.Intl.pluralLogic(
      goal,
      locale: localeName,
      other: '$count من $goal كوب',
      many: '$count من $goal كوبًا',
      few: '$count من $goal أكواب',
      two: '$count من كوبين',
      one: '$count من كوب واحد',
      zero: '$count من 0 كوب',
    );
    return '$_temp0';
  }

  @override
  String get logWeightPrompt => 'سجّلي وزنك';

  @override
  String get logWeightPicker => 'وزنك';

  @override
  String get logTempPrompt => 'سجّلي حرارتك';

  @override
  String get logClearWeight => 'مسح الوزن';

  @override
  String get logEditWeight => 'تعديل الوزن';

  @override
  String get logClearTemp => 'مسح حرارة الجسم القاعدية';

  @override
  String get logEditTemp => 'تعديل حرارة الجسم القاعدية';

  @override
  String get logUnitKg => 'كغ';

  @override
  String get logUnitLb => 'رطل';

  @override
  String get logBirthControl => 'حبوب منع الحمل';

  @override
  String get logOtherPills => 'حبوب أخرى';

  @override
  String get logAddPill => 'إضافة حبة';

  @override
  String get logEditPills => 'تعديل الحبوب';

  @override
  String get logNotesHintToday => 'هل من شيء آخر عن اليوم؟';

  @override
  String get logNotesHintDay => 'هل من شيء آخر عن هذا اليوم؟';

  @override
  String get logLayoutHint => 'اسحبي لإعادة الترتيب. أوقفي ما لا تتابعينه.';

  @override
  String logReorder(String category) {
    return 'نقل $category';
  }

  @override
  String get logAlwaysOn => 'مفعّل دائمًا';

  @override
  String logShowCategory(String category) {
    return 'إظهار $category';
  }

  @override
  String get logResetDefault => 'استعادة الترتيب الافتراضي';

  @override
  String get logPillsHint =>
      'فيتامينات، حديد، مسكّنات… أضيفي ما تتناولينه، ثم حدّديه في سجلك.';

  @override
  String get logPillName => 'اسم الحبة';

  @override
  String get logPillDuplicate => 'هذه الحبة موجودة في قائمتك.';

  @override
  String get logNoPills => 'لا توجد حبوب بعد.';

  @override
  String logRemovePill(String pill) {
    return 'إزالة $pill';
  }

  @override
  String get remPatterns => 'تنبيه الأعراض';

  @override
  String get remPatternsHint =>
      'صباح اليوم الذي قد يعود فيه عرض تسجّلينه كثيراً (حسب أنماطك).';

  @override
  String get notifPatternBody =>
      'كثيراً ما تسجّلينه في هذه المرحلة من دورتك. خطّطي لشيء لطيف لنفسك اليوم.';

  @override
  String get ciGood => '😊 جيدة';

  @override
  String get ciOkay => '😐 عادية';

  @override
  String get ciLow => '😔 منخفضة';

  @override
  String notifPatternTitle(String symptom) {
    return '$symptom: قد يعود اليوم';
  }

  @override
  String get hlRowHint => 'النوم والخطوات والوزن';

  @override
  String get hlIntro =>
      'اربطي حسابك لرؤية نومك وخطواتك بجانب دورتك، وإضافة وزنك إلى تسجيلاتك تلقائياً. يقرأ Petaly هذه البيانات فقط، وتبقى على هاتفك ما لم تفعّلي النسخ الاحتياطي في حسابك.';

  @override
  String get hlConnect => 'ربط';

  @override
  String get hlConnected => 'مرتبط';

  @override
  String get hlDisconnect => 'إلغاء الربط';

  @override
  String get hlRevokeNote =>
      'لإزالة الوصول نهائياً، افتحي إعدادات الصحة في هاتفك.';

  @override
  String get hlDenied =>
      'لم يُمنح الوصول. يمكنك السماح به من إعدادات الصحة في هاتفك.';

  @override
  String get hlUnavailable =>
      'بيانات الصحة غير متاحة على هذا الهاتف. على أندرويد، ثبّتي Health Connect.';

  @override
  String get hlCardTitle => 'من بياناتك الصحية';

  @override
  String get hlNoData => 'لا نوم ولا خطوات مسجّلة اليوم بعد.';

  @override
  String hlSleep(int hours, int minutes) {
    return '$hours س $minutes د من النوم';
  }

  @override
  String hlSteps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count خطوة',
      few: '$count خطوات',
      two: 'خطوتان',
      one: 'خطوة واحدة',
    );
    return '$_temp0';
  }

  @override
  String hlWeightsAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'أُضيف $count وزناً إلى تسجيلاتك',
      few: 'أُضيفت $count أوزان إلى تسجيلاتك',
      two: 'أُضيف وزنان إلى تسجيلاتك',
      one: 'أُضيف وزن واحد إلى تسجيلاتك',
    );
    return '$_temp0';
  }

  @override
  String get ins2AvgCycle => 'متوسط طول الدورة';

  @override
  String get ins2AvgPeriod => 'متوسط مدة الحيض';

  @override
  String get ins2Variation => 'تفاوت طول الدورة';

  @override
  String get ins2Regular => 'منتظمة';

  @override
  String get ins2Irregular => 'غير منتظمة';

  @override
  String get ins2NeedMore => 'تحتاج 3 دورات';

  @override
  String get ins2InfoCycle =>
      'تمتد الدورة من أول يوم في الحيض حتى اليوم السابق للحيض التالي. لدى البالغات، المعتاد بين 21 و35 يوماً، وقد تتغير قليلاً من شهر لآخر.';

  @override
  String get ins2InfoPeriod =>
      'يستمر النزيف عادة من 2 إلى 7 أيام. الحيض الذي يتجاوز 7 أيام أو الغزير جداً يستحق أن تذكريه للطبيب.';

  @override
  String get ins2InfoVariation =>
      'الفرق بين أطول دورة وأقصر دورة لديك مؤخراً. حتى 7 أيام تُعدّ الدورة منتظمة. قد يؤثر التوتر أو السفر أو المرض أو تغيّر الوزن في ذلك.';

  @override
  String get ins2GotIt => 'فهمت';

  @override
  String get ins2Trends => 'اتجاه الدورات';

  @override
  String get ins2TrendEmpty => 'سجّلي دورتين لرؤية كيف يتغيّر طول دورتك.';

  @override
  String get ins2Band => 'النطاق المعتاد (21–35 يوماً)';

  @override
  String get ins2LegOvulation => 'الإباضة';

  @override
  String get ins2Last3 => 'آخر 3';

  @override
  String get ins2All => 'الكل';

  @override
  String get ins2History => 'سجل الدورات';

  @override
  String get ins2Report => 'تقرير للطبيب';

  @override
  String get ins2ReportBody =>
      'ملخّص واضح لدوراتك وأعراضك لمشاركته في موعدك القادم.';

  @override
  String get ins2ReportCta => 'إنشاء التقرير';

  @override
  String get ins2AskTitle => 'لديكِ أسئلة عن دورتك؟';

  @override
  String get ins2AskBody => 'يشرح Petaly أنماطك بكلمات بسيطة.';

  @override
  String get repPreview => 'معاينة التقرير';

  @override
  String get repShare => 'مشاركة PDF';

  @override
  String get repTitle => 'تقرير الدورة';

  @override
  String get repSummary => 'الملخّص';

  @override
  String get repCycles => 'الدورات';

  @override
  String get repColStart => 'البداية';

  @override
  String get repColCycle => 'الدورة';

  @override
  String get repColPeriod => 'الحيض';

  @override
  String get repInProgress => 'جارية';

  @override
  String get repSymptoms => 'الأعراض الأكثر تسجيلاً';

  @override
  String get repMoods => 'الحالات المزاجية الأكثر تسجيلاً';

  @override
  String get repNone => 'لا شيء مسجّل بعد.';

  @override
  String get repDisclaimer =>
      'أُعدّ بواسطة Petaly من تسجيلات المستخدمة نفسها. التوقعات تقديرية. هذا التقرير ليس تشخيصاً.';

  @override
  String get repNoData => 'سجّلي دورة واحدة على الأقل لإنشاء تقرير.';

  @override
  String get repError => 'تعذّر إنشاء التقرير. حاولي مرة أخرى.';

  @override
  String ins2Based(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'بناءً على $count دورة سجّلتِها',
      many: 'بناءً على $count دورة سجّلتِها',
      few: 'بناءً على $count دورات سجّلتِها',
      two: 'بناءً على دورتين سجّلتِهما',
      one: 'بناءً على دورة واحدة سجّلتِها',
      zero: 'سجّلي دوراتك لرؤية تحليلاتك',
    );
    return '$_temp0';
  }

  @override
  String ins2VarDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days يوم',
      many: '$days يوماً',
      few: '$days أيام',
      two: 'يومان',
      one: 'يوم واحد',
      zero: 'لا تفاوت',
    );
    return '$_temp0';
  }

  @override
  String ins2TrendAllIn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'كانت آخر $count دورة كاملة ضمن النطاق المعتاد.',
      many: 'كانت آخر $count دورة كاملة ضمن النطاق المعتاد.',
      few: 'كانت آخر $count دورات كاملة ضمن النطاق المعتاد.',
      two: 'كانت آخر دورتين كاملتين ضمن النطاق المعتاد.',
      one: 'كانت دورتك الكاملة الأخيرة ضمن النطاق المعتاد.',
    );
    return '$_temp0';
  }

  @override
  String ins2TrendSomeOut(int out, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      out,
      locale: localeName,
      other:
          'كانت $out من آخر $total دورات خارج النطاق المعتاد. إذا تكرّر ذلك فتحدّثي مع طبيب.',
      two:
          'كانت دورتان من آخر $total دورات خارج النطاق المعتاد. إذا تكرّر ذلك فتحدّثي مع طبيب.',
      one:
          'كانت دورة واحدة من آخر $total دورات خارج النطاق المعتاد. قد يحدث هذا؛ وإذا تكرّر فتحدّثي مع طبيب.',
    );
    return '$_temp0';
  }

  @override
  String repCoverage(String from, String to) {
    return 'الفترة: $from – $to';
  }

  @override
  String repCreated(String date) {
    return 'أُنشئ في $date';
  }

  @override
  String repFor(String name) {
    return 'لـ $name';
  }

  @override
  String repTimesDays(int count, int from, int to) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مرة · الأيام $from–$to من الدورة',
      few: '$count مرات · الأيام $from–$to من الدورة',
      two: 'مرتان · الأيام $from–$to من الدورة',
      one: 'مرة واحدة · اليوم $from من الدورة',
    );
    return '$_temp0';
  }

  @override
  String get insCycleSetting => 'طول الدورة (الإعداد)';

  @override
  String get iv3Typical => 'دورتكِ المعتادة';

  @override
  String get iv3Cycle => 'الدورة';

  @override
  String get iv3Period => 'الحيض';

  @override
  String get iv3Variation => 'التفاوت';

  @override
  String get iv3Glance => 'دورتكِ في لمحة';

  @override
  String get iv3GlanceNote =>
      'بحسب متوسط دورتكِ. أيام الخصوبة والإباضة تقديرات.';

  @override
  String get iv3ByPhase => 'كيف تشعرين خلال دورتكِ';

  @override
  String get iv3ByPhaseSub =>
      'المزاج والعَرَض الأكثر تسجيلاً لديكِ في كل مرحلة، من تسجيلاتكِ أنتِ.';

  @override
  String get iv3ByPhaseEmpty =>
      'سجّلي مزاجكِ أو أعراضكِ في بضعة أيام من كل مرحلة لتري نمطكِ هنا.';

  @override
  String get iv3NothingYet => 'لا تسجيلات بعد';

  @override
  String get iv3AskPattern => 'اسألي Petaly عن نمطي';

  @override
  String get iv3AskPatternQ => 'لماذا أشعر بشكل مختلف في كل مرحلة من دورتي؟';

  @override
  String get iv3MostLogged => 'الأكثر تسجيلاً';

  @override
  String get iv3Symptoms => 'الأعراض';

  @override
  String get iv3Moods => 'المزاج';

  @override
  String get iv3More => 'المزيد';

  @override
  String get iv3TodayPin => 'اليوم';

  @override
  String iv3DaysUnit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'يوم',
      many: 'يوماً',
      few: 'أيام',
      two: 'يومان',
      one: 'يوم',
      zero: 'يوم',
    );
    return '$_temp0';
  }

  @override
  String get iv4Unlock => 'اعرضيه مع Premium';

  @override
  String get iv4MoodTitle => 'مزاجكِ مع الوقت';

  @override
  String get iv4Last30 => 'آخر 30 يوماً';

  @override
  String get iv4MoodEmpty => 'سجّلي مزاجكِ في بضعة أيام لتري منحناكِ هنا.';

  @override
  String get iv4FeelTitle => 'متى تظهر مشاعركِ';

  @override
  String get iv4FeelSub => 'كم مرة سجّلتِ كلاً منها في كل يوم من دورتكِ.';

  @override
  String get iv4Often => 'غالباً';

  @override
  String get iv4Rarely => 'نادراً';

  @override
  String get iv4FeelEmpty =>
      'سجّلي المزاج أو الأعراض خلال دورة لتري هذا الرسم.';

  @override
  String get iv4TimeTitle => 'أعراضكِ، دورة بعد دورة';

  @override
  String get iv4TimeSub => 'كل علامة يوم سجّلتِه فيه، خلال دوراتكِ الأخيرة.';

  @override
  String get iv4TimeEmpty => 'سجّلي الأعراض خلال دورة لتري هذا الرسم.';

  @override
  String get iv4CycleDay => 'يوم الدورة';

  @override
  String get iv4Now => 'الآن';

  @override
  String iv4Logs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مرة',
      many: '$count مرة',
      few: '$count مرات',
      two: 'مرتان',
      one: 'مرة واحدة',
      zero: 'لا مرة',
    );
    return '$_temp0';
  }

  @override
  String get lblMoodCalm => 'هادئة';

  @override
  String get lblMoodHappy => 'سعيدة';

  @override
  String get lblMoodEnergetic => 'نشيطة';

  @override
  String get lblMoodLow => 'محبطة';

  @override
  String get lblMoodIrritable => 'متوترة';

  @override
  String get lblMoodAnxious => 'قلقة';

  @override
  String get lblMoodSensitive => 'حساسة';

  @override
  String get lblMoodSwings => 'تقلبات مزاجية';

  @override
  String get lblSymNone => 'كل شيء بخير';

  @override
  String get lblSymCramps => 'تقلصات';

  @override
  String get lblSymHeadache => 'صداع';

  @override
  String get lblSymBloating => 'انتفاخ';

  @override
  String get lblSymFatigue => 'إرهاق';

  @override
  String get lblSymAcne => 'حب الشباب';

  @override
  String get lblSymBackPain => 'ألم الظهر';

  @override
  String get lblSymNausea => 'غثيان';

  @override
  String get lblSymCravings => 'رغبة في الأكل';

  @override
  String get lblSymTenderBreasts => 'ألم الثدي';

  @override
  String get lblSymAbdominalPain => 'ألم البطن';

  @override
  String get lblSymInsomnia => 'أرق';

  @override
  String get lblSymDizziness => 'دوخة';

  @override
  String get lblSymDiarrhea => 'إسهال';

  @override
  String get lblSymConstipation => 'إمساك';

  @override
  String get lblSymJointPain => 'ألم المفاصل';

  @override
  String get lblFlowNone => 'لا شيء';

  @override
  String get lblFlowLight => 'خفيف';

  @override
  String get lblFlowMedium => 'متوسط';

  @override
  String get lblFlowHeavy => 'غزير';

  @override
  String get lblDisNone => 'لا إفرازات';

  @override
  String get lblDisCreamy => 'كريمية';

  @override
  String get lblDisWatery => 'مائية';

  @override
  String get lblDisSticky => 'لزجة';

  @override
  String get lblDisEggWhite => 'مثل بياض البيض';

  @override
  String get lblDisSpotting => 'تبقيع';

  @override
  String get lblDisUnusual => 'غير معتادة';

  @override
  String get lblSexNone => 'لا علاقة';

  @override
  String get lblSexProtected => 'علاقة محمية';

  @override
  String get lblSexUnprotected => 'علاقة غير محمية';

  @override
  String get lblSexMasturbation => 'استمناء';

  @override
  String get lblSexHighDrive => 'رغبة مرتفعة';

  @override
  String get lblSexNeutralDrive => 'رغبة عادية';

  @override
  String get lblSexLowDrive => 'رغبة منخفضة';

  @override
  String get lblActNone => 'لا رياضة';

  @override
  String get lblActWalking => 'مشي';

  @override
  String get lblActYoga => 'يوغا';

  @override
  String get lblActGym => 'نادي رياضي';

  @override
  String get lblActRunning => 'جري';

  @override
  String get lblActCycling => 'ركوب الدراجة';

  @override
  String get lblActSwimming => 'سباحة';

  @override
  String get lblActDancing => 'رقص';

  @override
  String get lblActTeamSports => 'رياضات جماعية';

  @override
  String get lblPillOnTime => 'في الوقت';

  @override
  String get lblPillLate => 'متأخرة';

  @override
  String get lblPillMissed => 'فائتة';

  @override
  String get lblTestPositive => 'إيجابي';

  @override
  String get lblTestNegative => 'سلبي';

  @override
  String get lblTestUnclear => 'غير واضح';

  @override
  String get lblTestFaintLine => 'خط باهت';

  @override
  String get lblGoalTrack => 'متابعة دورتي';

  @override
  String get lblGoalBody => 'فهم طاقتي';

  @override
  String get lblGoalTrying => 'محاولة الحمل';

  @override
  String get lblGoalPregnancy => 'متابعة حملي';

  @override
  String get lblHealthTrack => 'متابعة دورتي';

  @override
  String get lblHealthSymptoms => 'فهم أعراضي';

  @override
  String get lblHealthLearn => 'التعرف على صحتي';

  @override
  String get lblHealthPregnancy => 'التخطيط للحمل';

  @override
  String get lblFocusCycle => 'متابعة الدورة';

  @override
  String get lblFocusSymptoms => 'فهم الأعراض';

  @override
  String get lblFocusPregnancy => 'رحلة الحمل';

  @override
  String get lblPatternRegular => 'منتظمة';

  @override
  String get lblPatternIrregular => 'غير منتظمة';

  @override
  String get lblPatternNone => 'لا دورة حالياً';

  @override
  String get logCatOther => 'أخرى';

  @override
  String get lblOthStress => 'توتر';

  @override
  String get lblOthTravel => 'سفر';

  @override
  String get lblOthMeditation => 'تأمّل';

  @override
  String get lblOthJournaling => 'كتابة اليوميات';

  @override
  String get lblOthPelvic => 'تمارين قاع الحوض';

  @override
  String get lblOthBreathing => 'تمارين التنفّس';

  @override
  String get lblOthIllness => 'مرض أو إصابة';

  @override
  String get lblOthAlcohol => 'كحول';

  @override
  String get lblOthPoorSleep => 'نوم سيئ';

  @override
  String get logKwOther => 'عادات نمط الحياة';

  @override
  String get logViewChart => 'عرض الرسم البياني';

  @override
  String get chartLast90 => 'آخر 90 يوماً';

  @override
  String get chartEmpty => 'سجّلي يومين على الأقل لرؤية الرسم البياني.';

  @override
  String get chartTempNote =>
      'بعد الإباضة ترتفع الحرارة غالباً بنحو 0.2–0.5 درجة مئوية وتبقى مرتفعة حتى الدورة التالية. قيسيها كل صباح في الوقت نفسه قبل النهوض. هذه ليست وسيلة لمنع الحمل.';

  @override
  String get chartWeightNote =>
      'قد يزيد الوزن قليلاً قبل الدورة وخلالها، غالباً بسبب احتباس الماء. انظري إلى الاتجاه العام لا إلى يوم واحد.';

  @override
  String get chartPeriodBand => 'أيام الدورة';

  @override
  String get patTitle => 'أنماط أعراضي';

  @override
  String get patCurrent => 'الحالية';

  @override
  String get patLegPeriod => 'الدورة';

  @override
  String get patLegFertile => 'أيام الخصوبة';

  @override
  String get patLegLogged => 'مسجّل';

  @override
  String get patAsk => 'اسألي Petaly عن هذا';

  @override
  String get patEmptyTitle => 'سجّلي أعراضك لكي:';

  @override
  String get patEmpty1 => 'تريها عبر دوراتك';

  @override
  String get patEmpty2 => 'تعرفي متى تعود';

  @override
  String get patEmpty3 => 'تفهميها مع Petaly';

  @override
  String patPeriod(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'سجّلتِه خلال الدورة في $count من آخر $total دورات.',
      few: 'سجّلتِه خلال الدورة في $count من آخر $total دورات.',
      two: 'سجّلتِه خلال الدورة في $count من آخر دورتين.',
    );
    return '$_temp0';
  }

  @override
  String patAfter(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'سجّلتِه في الأيام التي تلي الدورة في $count من آخر $total دورات.',
      few: 'سجّلتِه في الأيام التي تلي الدورة في $count من آخر $total دورات.',
      two: 'سجّلتِه في الأيام التي تلي الدورة في $count من آخر دورتين.',
    );
    return '$_temp0';
  }

  @override
  String patFertile(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'سجّلتِه حول نافذة الخصوبة في $count من آخر $total دورات.',
      few: 'سجّلتِه حول نافذة الخصوبة في $count من آخر $total دورات.',
      two: 'سجّلتِه حول نافذة الخصوبة في $count من آخر دورتين.',
    );
    return '$_temp0';
  }

  @override
  String patBefore(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other:
          'سجّلتِه بين نافذة الخصوبة والدورة التالية في $count من آخر $total دورات.',
      few:
          'سجّلتِه بين نافذة الخصوبة والدورة التالية في $count من آخر $total دورات.',
      two: 'سجّلتِه بين نافذة الخصوبة والدورة التالية في $count من آخر دورتين.',
    );
    return '$_temp0';
  }

  @override
  String patNotYet(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'سُجّل $count مرة حتى الآن. سجّليه في دورتين لاكتشاف نمط.',
      few: 'سُجّل $count مرات حتى الآن. سجّليه في دورتين لاكتشاف نمط.',
      two: 'سُجّل مرتين حتى الآن. سجّليه في دورتين لاكتشاف نمط.',
      one: 'سُجّل مرة واحدة حتى الآن. سجّليه في دورتين لاكتشاف نمط.',
    );
    return '$_temp0';
  }

  @override
  String patQuestion(String symptom) {
    return 'كثيراً ما أسجّل «$symptom» في الوقت نفسه من دورتي. ما السبب، وما الذي قد يساعد؟';
  }

  @override
  String patPage(int index, int total) {
    return '$index من $total';
  }

  @override
  String get msgFromLuma => 'من Petaly';

  @override
  String get msgEmpty =>
      'سيكتب لك Petaly هنا مع تقدّم دورتك وعند تسجيل الأعراض.';

  @override
  String get msgToday => 'اليوم';

  @override
  String get msgYesterday => 'أمس';

  @override
  String get msgUnread => 'غير مقروءة';

  @override
  String get msgThPeriod => 'بدأت دورتك';

  @override
  String get msgThFollicular => 'الطاقة تعود';

  @override
  String get msgThFertile => 'إنها نافذة خصوبتك';

  @override
  String get msgThOvulation => 'حان وقت الإباضة';

  @override
  String get msgThLuteal => 'مرحلتك الأصفرية';

  @override
  String get msgSymAsk => 'ما مدى شدّته اليوم؟';

  @override
  String get msgMild => 'خفيف';

  @override
  String get msgStrong => 'قوي';

  @override
  String get msgSevere => 'قوي جداً';

  @override
  String get msgRespMild => 'جيد أنه خفيف. إليك ما يساعد غالباً:';

  @override
  String get msgRespStrong =>
      'آسفة لأنه قوي اليوم. استريحي إن استطعت، ويمكن للصيدلي أن ينصحك بمسكّن مناسب لك. وهذا يساعد غالباً أيضاً:';

  @override
  String get msgRespSevere =>
      'إذا كان قوياً جداً أو مفاجئاً أو مختلفاً عن المعتاد، فتواصلي مع طبيب. اطلبي مساعدة عاجلة عند ألم شديد مع حمّى أو إغماء أو نزيف غزير جداً.';

  @override
  String get msgSymPreview => 'سؤال سريع وبعض الأفكار التي قد تساعد.';

  @override
  String get msgAskMore => 'اسألي Petaly المزيد';

  @override
  String get msgThanks => 'شكراً';

  @override
  String get msgTyping => 'Petaly تكتب…';

  @override
  String get msgTipCramps =>
      'الدفء على أسفل البطن، أو التمدد الخفيف، أو المشي القصير قد يخفف التقلصات.';

  @override
  String get msgTipHeadache =>
      'اشربي الماء، واستريحي في غرفة هادئة خافتة الإضاءة، وحافظي على انتظام الوجبات والنوم.';

  @override
  String get msgTipBloating =>
      'تقليل الملح، والوجبات الصغيرة، وشرب الكثير من الماء، والمشي الخفيف تساعد غالباً على تخفيف الانتفاخ.';

  @override
  String get msgTipFatigue =>
      'نامي أبكر قليلاً، وتناولي أطعمة غنية بالحديد مثل العدس أو السبانخ، وتعرّضي لضوء النهار.';

  @override
  String get msgTipAcne =>
      'اغسلي بشرتك بلطف مرتين يومياً، وتجنّبي العبث بالحبوب، واختاري منتجات لا تسدّ المسام.';

  @override
  String get msgTipBackPain =>
      'الدفء والتمدد الخفيف وتغيير الوضعية كثيراً قد يخفف ألم الظهر.';

  @override
  String get msgTipNausea =>
      'الوجبات الصغيرة المتكررة والزنجبيل والهواء النقي قد تساعد. اطلبي المساعدة إذا لم تستطيعي الاحتفاظ بالسوائل.';

  @override
  String get msgTipCravings =>
      'الوجبات المنتظمة الغنية بالبروتين والألياف تحافظ على استقرار طاقتك، ولا بأس بقطعة حلوى صغيرة.';

  @override
  String msgSymTitle(String symptom) {
    return '$symptom: سؤال سريع';
  }

  @override
  String msgSymIntro(String symptom) {
    return 'مرحباً! سجّلتِ: $symptom. لنلقِ نظرة معاً.';
  }

  @override
  String get ncTitle => 'الإشعارات';

  @override
  String get ncNew => 'جديد';

  @override
  String get ncEarlier => 'سابقاً';

  @override
  String get ncUpcoming => 'قادم';

  @override
  String get ncEmpty => 'لا جديد حالياً.';

  @override
  String get ncReminderSettings => 'إعدادات التذكيرات';

  @override
  String get ncNoUpcoming =>
      'فعّلي التذكيرات لتخطيط التسجيل اليومي وتنبيهات الدورة.';

  @override
  String ncNextPeriod(String date) {
    return 'الدورة القادمة (تقدير): $date';
  }

  @override
  String ncNextFertile(String date) {
    return 'نافذة الخصوبة ابتداءً من $date (تقدير)';
  }

  @override
  String ncDailyAt(String time) {
    return 'تذكير التسجيل اليومي في $time';
  }

  @override
  String ncPillAt(String time) {
    return 'تذكير حبة منع الحمل في $time';
  }

  @override
  String ncBellNew(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'الإشعارات، $count جديداً',
      few: 'الإشعارات، $count جديدة',
      two: 'الإشعارات، اثنان جديدان',
      one: 'الإشعارات، واحد جديد',
      zero: 'الإشعارات',
    );
    return '$_temp0';
  }

  @override
  String get onbGetStarted => 'لنبدأ';

  @override
  String get onbIAgree => 'أوافق';

  @override
  String get onbGoToDashboard => 'الانتقال إلى لوحتي';

  @override
  String get onbSkipDontRemember => 'لا أتذكّر';

  @override
  String get onbSkipNotSure => 'لستُ متأكدة';

  @override
  String get onbSkipFeelGood => 'أشعر أنني بخير اليوم';

  @override
  String get onbSaveError => 'تعذّر حفظ إجاباتك. حاولي مرة أخرى.';

  @override
  String get onbWelcomeTagline => 'اعرفي جسدكِ.\nأحبّي رحلتكِ.';

  @override
  String get onbWelcomeSubtitle =>
      'تابعي دورتكِ، وافهمي صحتكِ،\nوكوني في أفضل حال.';

  @override
  String get onbPrivacyTitle => 'جسدكِ.\nبياناتكِ.';

  @override
  String get onbPrivacySubtitle => 'صُمّم Petaly ليحمي خصوصيتكِ.';

  @override
  String get onbPrivacyFactPhone => 'تُحفَظ تسجيلاتكِ على هذا الهاتف.';

  @override
  String get onbPrivacyFactShare =>
      'لا نشارك أي شيء إلا إذا سألتِ المساعد، ونستأذنكِ أولًا.';

  @override
  String get onbPrivacyFactDelete => 'احذفي كل شيء في أي وقت من الإعدادات.';

  @override
  String get onbPrivacyData =>
      'أوافق على أن يعالج Petaly بياناتي الصحية (الدورة الشهرية والأعراض والملاحظات) لتشغيل التطبيق من أجلي.';

  @override
  String get onbPrivacyEstimates =>
      'أفهم أن التوقعات مجرد تقديرات، وليست نصيحة طبية ولا وسيلة لمنع الحمل.';

  @override
  String get onbAcceptAll => 'الموافقة على الكل';

  @override
  String get onbNameTitle => 'بماذا\nنناديكِ؟';

  @override
  String get onbNameSubtitle => 'اختياري. يبقى اسمكِ داخل التطبيق.';

  @override
  String get onbNameHint => 'اسمكِ أو لقبكِ';

  @override
  String onbGreet(String name) {
    return 'سعداء بلقائكِ،\n$name!';
  }

  @override
  String get onbFocusTitle => 'على ماذا تودّين\nالتركيز؟';

  @override
  String get onbFocusSubtitle => 'يمكنكِ تغيير ذلك لاحقًا في أي وقت.';

  @override
  String get onbFocusCycle => 'تتبّع\nالدورة';

  @override
  String get onbFocusSymptoms => 'فهم\nالأعراض';

  @override
  String get onbFocusPregnancy => 'رحلة\nالحمل';

  @override
  String get onbGoalsTitle => 'ما أهدافكِ\nالصحية؟';

  @override
  String get onbGoalsSubtitle => 'اختاري ما يهمّكِ.';

  @override
  String get onbGoalTrack => 'تتبّع\nدورتي';

  @override
  String get onbGoalSymptoms => 'فهم\nأعراضي';

  @override
  String get onbGoalLearn => 'التعرّف على\nصحتي';

  @override
  String get onbGoalPregnancy => 'التخطيط\nللحمل';

  @override
  String get onbFeelingTitle => 'ما شعوركِ تجاه\nمحاولة الحمل؟';

  @override
  String get onbFeelingSubtitle =>
      'كل إجابة مقبولة. تساعدنا على اختيار الأسلوب المناسب.';

  @override
  String get onbFeelingExcited => 'متحمّسة';

  @override
  String get onbFeelingExcitedDetail =>
      'رائع. سنعرض لكِ تقديرات فترة الخصوبة ونشرح كل مرحلة خطوة بخطوة.';

  @override
  String get onbFeelingUnsure => 'مترددة قليلًا';

  @override
  String get onbFeelingUnsureDetail =>
      'هذا شائع جدًا. سنُبقي الأمور بسيطة ونشرح لكِ معنى كل يوم في دورتكِ.';

  @override
  String get onbFeelingWorried => 'قلقة أو متوترة';

  @override
  String get onbFeelingWorriedDetail =>
      'لستِ وحدكِ. التوتر شائع أثناء المحاولة. يركّز Petaly على معلومات هادئة وواضحة.';

  @override
  String get onbFeelingMixed => 'مشاعر مختلطة';

  @override
  String get onbFeelingMixedDetail =>
      'كل ذلك طبيعي. يمكنكِ تسجيل شعوركِ كل يوم ورؤية كيف يتغيّر مع دورتكِ.';

  @override
  String get onbTimingTitle => 'متى تودّين\nأن تحملي؟';

  @override
  String get onbTimingAsap => 'في أقرب وقت ممكن';

  @override
  String get onbTimingNoRush => 'لا عجلة، أتعلّم فقط';

  @override
  String get onbDurationTitle => 'منذ متى\nتحاولين؟';

  @override
  String get onbDurationStarting => 'بدأتُ للتو';

  @override
  String get onbDurationUnder3 => 'أقل من 3 أشهر';

  @override
  String get onbDuration3to6 => 'من 3 إلى 6 أشهر';

  @override
  String get onbDuration6to12 => 'من 6 إلى 12 شهرًا';

  @override
  String get onbDurationOverYear => 'أكثر من سنة';

  @override
  String get onbDueTitle => 'ما موعد\nولادتكِ المتوقّع؟';

  @override
  String get onbDueSubtitle => 'التاريخ الذي حدّده لكِ\nطبيبكِ أو قابلتكِ.';

  @override
  String get onbDuePlaceholder => 'اختاري موعد الولادة';

  @override
  String get onbDueSheetTitle => 'موعد ولادتكِ';

  @override
  String get onbRegularTitle => 'هل دورتكِ\nمنتظمة؟';

  @override
  String get onbRegularSubtitle => 'يؤثّر ذلك في مدى ثقتنا\nبالتقديرات.';

  @override
  String get onbRegularRegularHint => 'بالطول نفسه تقريبًا في كل مرة';

  @override
  String get onbRegularRegularDetail =>
      'رائع. يمكننا تقدير دورتكِ الشهرية القادمة من طول دورتكِ، ويتحسّن التقدير كلما سجّلتِ أكثر.';

  @override
  String get onbRegularIrregularHint => 'يتغيّر طولها بأكثر من بضعة أيام';

  @override
  String get onbRegularIrregularDetail =>
      'سنتريّث في التوقعات في البداية، ونتعرّف على إيقاعكِ من الدورات التي تسجّلينها.';

  @override
  String get onbRegularNoneHint => 'مثلًا بعد الولادة أو مع بعض الأدوية';

  @override
  String get onbRegularNoneDetail =>
      'لا مشكلة. يمكنكِ تسجيل شعوركِ، وإضافة دورتكِ الشهرية متى جاءت.';

  @override
  String get onbLastTitle => 'متى بدأت دورتكِ\nالشهرية الأخيرة؟';

  @override
  String get onbLastSubtitle => 'يساعدنا ذلك على تقدير\nموعد دورتكِ القادمة.';

  @override
  String get onbLastPlaceholder => 'اختاري تاريخًا';

  @override
  String get onbLastSheetTitle => 'أول يوم من دورتكِ الأخيرة';

  @override
  String get onbPeriodLengthTitle => 'كم تستمر\nدورتكِ الشهرية؟';

  @override
  String get onbPeriodLengthSubtitle => 'احسبي كل الأيام التي فيها نزيف.';

  @override
  String get onbCycleLengthTitle => 'كم يبلغ طول\nدورتكِ؟';

  @override
  String get onbCycleLengthSubtitle =>
      'تستمر الدورة في المتوسط\nبين 21 و35 يومًا.';

  @override
  String get onbFeelTitle => 'كيف تشعرين\nاليوم؟';

  @override
  String onbFeelTitleNamed(String name) {
    return '$name، كيف تشعرين\nاليوم؟';
  }

  @override
  String get onbFeelSubtitle => 'اختاري ما يناسبكِ. سيكون هذا أول تسجيل لكِ.';

  @override
  String get onbRemindersTitle => 'هل تودّين تلقّي\nتذكيرات لطيفة؟';

  @override
  String get onbRemindersSubtitle =>
      'ابقي على اطّلاع بدورتكِ\nوبعافيتكِ اليومية.';

  @override
  String get onbRemindersToggle => 'تفعيل الإشعارات';

  @override
  String get onbRemindersFooter => 'يمكنكِ تغيير ذلك في أي وقت\nمن الإعدادات.';

  @override
  String get onbAssistantTitle => 'أسئلتكِ الصحية،\nبإجابات مليئة بالاهتمام.';

  @override
  String get onbAssistantSubtitle => 'احصلي على رؤى مخصّصة\nومعلومات موثوقة.';

  @override
  String get onbAskTry => 'جرّبي أن تسألي:';

  @override
  String get onbAskTired => '«لماذا أشعر بالتعب؟»';

  @override
  String get onbAskNormal => '«ما الطبيعي خلال دورتي؟»';

  @override
  String get onbAllSetTitle => 'كل شيء جاهز!';

  @override
  String get onbAllSetBody => 'أهلًا بكِ في Petaly.\nلنعتنِ بصحتكِ\nمعًا.';

  @override
  String onbStepOf(int step, int total) {
    return 'الخطوة $step من $total';
  }

  @override
  String get onbFewerDays => 'أيام أقل';

  @override
  String get onbMoreDays => 'أيام أكثر';

  @override
  String onbDaysUnit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'يوم',
      many: 'يومًا',
      few: 'أيام',
      two: 'يومان',
      one: 'يوم',
      zero: 'يوم',
    );
    return '$_temp0';
  }

  @override
  String onbDaysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count يوم',
      many: '$count يومًا',
      few: '$count أيام',
      two: 'يومان',
      one: 'يوم واحد',
      zero: '$count يوم',
    );
    return '$_temp0';
  }

  @override
  String get onbSplashOpening => 'جارٍ فتح Petaly';

  @override
  String get onbSplashTagline => 'دورتكِ، بوضوح.';

  @override
  String get onbSplashErrorTitle => 'تعذّر فتح Petaly';

  @override
  String get onbSplashErrorBody =>
      'لا تزال تسجيلاتكِ محفوظة على هذا الهاتف. حاولي مرة أخرى، وإذا تكرّر الأمر فأعيدي تشغيل هاتفكِ.';

  @override
  String get onbSplashTryAgain => 'إعادة المحاولة';

  @override
  String pwHeadlineTrial(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days أيام',
      one: 'يوم واحد',
    );
    return 'جرّبي Petaly Premium مجانًا لمدة $_temp0';
  }

  @override
  String get pwNoPaymentToday => 'لا دفعات اليوم';

  @override
  String get pwTodayTitle => 'اليوم';

  @override
  String get pwTodayBody => 'يبدأ وصولك الكامل إلى Premium مجانًا.';

  @override
  String get pwAnytimeTitle => 'في أي وقت';

  @override
  String get pwAnytimeBody =>
      'ألغي من إعدادات App Store. لا يُخصم أي مبلغ قبل انتهاء التجربة.';

  @override
  String pwChargeTitle(int day) {
    return 'اليوم $day';
  }

  @override
  String pwChargeBody(String rate) {
    return 'يبدأ اشتراكك بسعر $rate ويتجدد تلقائياً، ما لم تلغي قبل انتهاء التجربة بـ24 ساعة على الأقل.';
  }

  @override
  String get pwIncluded => 'ما يتضمنه';

  @override
  String get pwBestValue => 'الأفضل قيمة';

  @override
  String get pwPatternsLocked =>
      'يُظهر لكِ Premium متى تعود أعراضكِ عادةً خلال دورتكِ.';

  @override
  String get pwPatternsUnlock => 'اعرضي أنماطي';

  @override
  String get pgTri1 => 'الثلث الأول';

  @override
  String get pgTri2 => 'الثلث الثاني';

  @override
  String get pgTri3 => 'الثلث الثالث';

  @override
  String get pgThisWeek => 'هذا الأسبوع';

  @override
  String get pgYourBaby => 'جنينك';

  @override
  String get pgYourBody => 'جسمك';

  @override
  String get pgTip => 'نصيحة الأسبوع';

  @override
  String get pgWarnTitle => 'متى تطلبين المساعدة';

  @override
  String get pgWarn =>
      'اتصلي فوراً بالطبيب أو بقسم الولادة في حال النزيف، أو ألم شديد في البطن، أو تسرّب سائل، أو صداع قوي أو تشوّش في الرؤية، أو حمّى، أو إذا قلّت حركة الجنين عن المعتاد.';

  @override
  String get pgPickWeek => 'اختاري أسبوع حملك';

  @override
  String get pgPickWeekHint =>
      'سنحسب موعد ولادتك المتوقع، ويمكنك تغييره في أي وقت.';

  @override
  String get pgUseDueDate => 'أعرف موعد ولادتي';

  @override
  String get pgSave => 'حفظ';

  @override
  String get pgEmptyTitle => 'تابعي حملك أسبوعاً بعد أسبوع';

  @override
  String get pgEmptyBody =>
      'أضيفي أسبوعك الحالي أو موعد ولادتك لتري كيف ينمو جنينك.';

  @override
  String get pgAdd => 'أضيفي الأسبوع أو الموعد';

  @override
  String get pgChange => 'تغيير الأسبوع أو الموعد';

  @override
  String get pgDetails => 'عرض هذا الأسبوع';

  @override
  String get pgPast =>
      'مرّ موعد ولادتك المتوقع. إن وصل طفلك فمبروك! يمكنك تغيير هدفك من الإعدادات.';

  @override
  String get pgUnitCm => 'سم';

  @override
  String get pgUnitG => 'غ';

  @override
  String get pgUnitKg => 'كغ';

  @override
  String get pgAbout => 'نحو';

  @override
  String get pgFruitPoppySeed => 'بذرة خشخاش';

  @override
  String get pgFruitSesameSeed => 'بذرة سمسم';

  @override
  String get pgFruitLentil => 'حبة عدس';

  @override
  String get pgFruitBlueberry => 'حبة توت أزرق';

  @override
  String get pgFruitOlive => 'حبة زيتون';

  @override
  String get pgFruitCherry => 'حبة كرز';

  @override
  String get pgFruitStrawberry => 'حبة فراولة';

  @override
  String get pgFruitChestnut => 'حبة كستناء';

  @override
  String get pgFruitKiwi => 'حبة كيوي';

  @override
  String get pgFruitLemon => 'ليمونة';

  @override
  String get pgFruitPeach => 'خوخة';

  @override
  String get pgFruitApple => 'تفاحة';

  @override
  String get pgFruitAvocado => 'حبة أفوكادو';

  @override
  String get pgFruitPear => 'إجاصة';

  @override
  String get pgFruitBellPepper => 'حبة فلفل حلو';

  @override
  String get pgFruitMango => 'حبة مانجو';

  @override
  String get pgFruitBanana => 'موزة';

  @override
  String get pgFruitCarrot => 'جزرة';

  @override
  String get pgFruitSweetPotato => 'حبة بطاطا حلوة';

  @override
  String get pgFruitGrapefruit => 'حبة ليمون هندي';

  @override
  String get pgFruitCorn => 'كوز ذرة';

  @override
  String get pgFruitBroccoli => 'رأس بروكلي';

  @override
  String get pgFruitLettuce => 'رأس خس';

  @override
  String get pgFruitCucumber => 'خيارة';

  @override
  String get pgFruitEggplant => 'حبة باذنجان';

  @override
  String get pgFruitSquash => 'قرعة عسلية';

  @override
  String get pgFruitCoconut => 'جوزة هند';

  @override
  String get pgFruitPineapple => 'حبة أناناس';

  @override
  String get pgFruitCantaloupe => 'شمامة';

  @override
  String get pgFruitCabbage => 'رأس ملفوف';

  @override
  String get pgFruitPumpkin => 'يقطينة صغيرة';

  @override
  String get pgFruitHoneydew => 'بطيخة صفراء';

  @override
  String get pgFruitRomaine => 'رأس خس روماني';

  @override
  String get pgFruitWatermelon => 'بطيخة صغيرة';

  @override
  String get pgS0Baby =>
      'يستقر الجنين الصغير جداً في بطانة الرحم، ويبدأ تكوّن الأنبوب العصبي الذي يصبح الدماغ والحبل الشوكي.';

  @override
  String get pgS0Body =>
      'قد تلاحظين تأخر الدورة، وحساسية الثدي، والتعب، أو تقلصات خفيفة. يمكن لاختبار الحمل المنزلي عادة اكتشاف هرمون الحمل الآن.';

  @override
  String get pgS0Tip =>
      'إن لم تفعلي بعد، ابدئي مكمّل حمض الفوليك يومياً واحجزي موعداً أول مع الطبيب أو القابلة.';

  @override
  String get pgS1Baby =>
      'يبدأ القلب بالنبض، وتظهر براعم صغيرة تصبح الذراعين والساقين، ويبدأ الوجه بالتشكّل.';

  @override
  String get pgS1Body =>
      'قد يأتي الغثيان، المعروف بغثيان الصباح، في أي وقت من اليوم. التعب وكثرة التبول شائعان أيضاً.';

  @override
  String get pgS1Tip =>
      'الوجبات الصغيرة المتكررة والوجبات الخفيفة الجافة قد تخفف الغثيان. اطلبي المساعدة الطبية إذا لم تستطيعي الاحتفاظ بالسوائل.';

  @override
  String get pgS2Baby =>
      'تتكوّن جميع الأعضاء الرئيسية، وتنفصل أصابع اليدين والقدمين، ويقوم الجنين بحركات صغيرة لا تشعرين بها بعد.';

  @override
  String get pgS2Body =>
      'قد يبدأ خصرك بالاتساع، وغالباً ما يخف الغثيان قرب نهاية الثلث الأول.';

  @override
  String get pgS2Tip =>
      'اسألي عن فحوص الثلث الأول وعن صورة الموجات فوق الصوتية لتحديد عمر الحمل.';

  @override
  String get pgS3Baby => 'تتصلّب العظام، ويستطيع الجنين القيام بتعابير بوجهه.';

  @override
  String get pgS3Body =>
      'تشعر كثيرات بطاقة أكبر في الثلث الثاني، وقد يبدأ البطن بالظهور.';

  @override
  String get pgS3Tip =>
      'الرياضة الخفيفة المنتظمة، مثل المشي أو السباحة، مفيدة عادة لكِ ولجنينك.';

  @override
  String get pgS4Baby =>
      'أصبح الجنين يسمع الأصوات، ويغطي جلده زغب ناعم وطبقة واقية.';

  @override
  String get pgS4Body =>
      'قد تشعرين بأولى حركات الجنين، غالباً بين الأسبوعين 16 و22.';

  @override
  String get pgS4Tip =>
      'تُجرى صورة الموجات فوق الصوتية التفصيلية في منتصف الحمل عادة بين الأسبوعين 18 و22.';

  @override
  String get pgS5Baby =>
      'يكتسب الجنين وزناً، وينام ويستيقظ بدورات، وتصبح حركاته أقوى.';

  @override
  String get pgS5Body =>
      'قد يظهر ألم الظهر وتشنجات الساقين وحرقة المعدة مع نمو البطن.';

  @override
  String get pgS5Tip =>
      'النوم على جانبك مع وسادة بين ركبتيك قد يكون أكثر راحة.';

  @override
  String get pgS6Baby =>
      'تستمر الرئتان في النمو، ويستطيع الجنين فتح عينيه وإغلاقهما، ويتفاعل مع الضوء والصوت.';

  @override
  String get pgS6Body =>
      'قد تشعرين بضيق في التنفس أو تورّم في القدمين، وغالباً ما يُقترح فحص السكر في هذه الفترة.';

  @override
  String get pgS6Tip => 'من الأسبوع 28، تعرّفي على النمط المعتاد لحركات جنينك.';

  @override
  String get pgS7Baby =>
      'يكتسب الجنين دهوناً تساعده على تنظيم حرارة جسمه بعد الولادة.';

  @override
  String get pgS7Body =>
      'قد تشدّ تقلصات التمرين بطنك من حين لآخر، وقد يصبح النوم أصعب.';

  @override
  String get pgS7Tip => 'ابدئي بالتفكير في تفضيلاتك للولادة ومن سيكون بجانبك.';

  @override
  String get pgS8Baby =>
      'معظم الأعضاء مكتملة النضج، والرئتان من آخر ما يكتمل. ينقلب كثير من الأجنة ليصبح الرأس إلى الأسفل.';

  @override
  String get pgS8Body =>
      'الشعور بضغط أسفل البطن وكثرة التبول أمر شائع مع نزول الجنين.';

  @override
  String get pgS8Tip =>
      'جهّزي حقيبة المستشفى واحتفظي بأرقام الهواتف المهمة في متناول يدك.';

  @override
  String get pgS9Baby =>
      'من الأسبوع 37 يُعدّ الجنين مكتمل النمو وجاهزاً للحياة خارج الرحم.';

  @override
  String get pgS9Body =>
      'انتبهي لعلامات المخاض: تقلصات منتظمة تزداد قوة، أو نزول ماء الرأس.';

  @override
  String get pgS9Tip =>
      'استريحي كلما استطعت، واتصلي بقسم الولادة إذا ظننتِ أن المخاض بدأ.';

  @override
  String get pgS10Baby =>
      'تجاوز موعد الولادة المتوقع أمر شائع. يستمر الجنين في النمو وتتم متابعته عن قرب أكثر.';

  @override
  String get pgS10Body =>
      'قد يتحدث معك فريق الرعاية عن فحوص إضافية وعن موعد التفكير في تحريض الولادة.';

  @override
  String get pgS10Tip =>
      'تابعي حركات الجنين، واتصلي بقسم الولادة فوراً إذا قلّت.';

  @override
  String pgWeek(int week) {
    return 'الأسبوع $week';
  }

  @override
  String pgWeekDay(int week, int day) {
    String _temp0 = intl.Intl.pluralLogic(
      day,
      locale: localeName,
      other: 'الأسبوع $week، اليوم $day',
      zero: 'الأسبوع $week',
    );
    return '$_temp0';
  }

  @override
  String pgSizeOf(String fruit) {
    return 'بحجم $fruit تقريباً';
  }

  @override
  String pgDaysToGo(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'بقي $days يوم',
      many: 'بقي $days يوماً',
      few: 'بقيت $days أيام',
      two: 'بقي يومان',
      one: 'بقي يوم واحد',
      zero: 'الموعد اليوم',
    );
    return '$_temp0';
  }

  @override
  String pgDue(String date) {
    return 'الموعد المتوقع: $date';
  }

  @override
  String pgProgress(int week) {
    return '$week من 40 أسبوعاً';
  }

  @override
  String pgAskQ(int week) {
    return 'أنا في الأسبوع $week من الحمل. ما الطبيعي أن أشعر به هذا الأسبوع، وما الذي قد يساعد؟';
  }

  @override
  String get progSection => 'برامج 7 أيام';

  @override
  String get progStart => 'ابدئي البرنامج';

  @override
  String get progDoneButton => 'تحديد اليوم كمنجز';

  @override
  String get progDoneToday => 'تم لليوم. نراكِ غداً!';

  @override
  String get progComplete => 'اكتمل البرنامج! 🎉';

  @override
  String get progCompleteBody => 'واصلتِ 7 أيام. احتفظي بما ساعدك أكثر.';

  @override
  String get progStop => 'إيقاف البرنامج';

  @override
  String get progAgain => 'البدء من جديد';

  @override
  String get progSleepName => 'نوم أفضل قبل الدورة';

  @override
  String get progSleepDesc => '7 خطوات صغيرة لأمسيات أهدأ ونوم أعمق.';

  @override
  String get progSleepD1T => 'حدّدي وقتاً للاسترخاء';

  @override
  String get progSleepD1B =>
      'اختاري وقتاً قبل النوم بثلاثين دقيقة لتخفيف الإضاءة وإبعاد الشاشات.';

  @override
  String get progSleepD2T => 'بارد ومظلم وهادئ';

  @override
  String get progSleepD2B =>
      'اجعلي غرفتك أبرد وأظلم قليلاً الليلة، فحرارة الجسم ترتفع غالباً قبل الدورة.';

  @override
  String get progSleepD3T => 'وقف الكافيين';

  @override
  String get progSleepD3B =>
      'لا كافيين بعد الثانية ظهراً اليوم، ولاحظي كيف تنامين.';

  @override
  String get progSleepD4T => 'نزهة مسائية قصيرة';

  @override
  String get progSleepD4B =>
      'عشر دقائق من المشي الهادئ في بداية المساء قد تساعدك على نوم أعمق.';

  @override
  String get progSleepD5T => 'عشاء غني بالمغنيسيوم';

  @override
  String get progSleepD5B =>
      'أضيفي الخضار الورقية أو المكسّرات أو البقوليات إلى العشاء، فكثيرات يجدنها مهدّئة.';

  @override
  String get progSleepD6T => 'اكتبيه';

  @override
  String get progSleepD6B => 'خصّصي خمس دقائق لكتابة مهام الغد لكي يرتاح ذهنك.';

  @override
  String get progSleepD7T => 'حافظي على الإيقاع';

  @override
  String get progSleepD7B =>
      'نامي واستيقظي في الوقت نفسه حتى في عطلة نهاية الأسبوع. لقد بنيتِ روتيناً!';

  @override
  String get progPmsName => 'تخفيف متلازمة ما قبل الدورة طبيعياً';

  @override
  String get progPmsDesc =>
      '7 أيام من العادات الصغيرة للأسبوع الذي يسبق الدورة.';

  @override
  String get progPmsD1T => 'لاحظي علاماتك';

  @override
  String get progPmsD1B =>
      'سجّلي شعورك اليوم، فمعرفة علاماتك هي الخطوة الأولى.';

  @override
  String get progPmsD2T => 'ملح أقل وماء أكثر';

  @override
  String get progPmsD2B =>
      'اختاري الأطعمة الطازجة بدل الوجبات المالحة، واشربي الماء طوال اليوم لتخفيف الانتفاخ.';

  @override
  String get progPmsD3T => 'تحرّكي بلطف';

  @override
  String get progPmsD3B =>
      'عشرون دقيقة من المشي أو اليوغا أو الرقص قد ترفع مزاجك وتخفف التقلصات.';

  @override
  String get progPmsD4T => 'وجبات منتظمة';

  @override
  String get progPmsD4B =>
      'تناولي وجبات منتظمة غنية بالبروتين والألياف للحفاظ على استقرار الطاقة والرغبة في الأكل.';

  @override
  String get progPmsD5T => 'أخرجي التوتر مع الزفير';

  @override
  String get progPmsD5B =>
      'جرّبي تنفّس 4-7-8 لمدة دقيقتين: شهيق 4، حبس 7، زفير 8.';

  @override
  String get progPmsD6T => 'دفء وراحة';

  @override
  String get progPmsD6B =>
      'خطّطي لأمسية دافئة: مشروب ساخن وكمّادة دافئة ونوم مبكر.';

  @override
  String get progPmsD7T => 'خطّطي مسبقاً';

  @override
  String get progPmsD7B =>
      'دوّني ما ساعدك أكثر هذا الأسبوع وخطّطي له للأيام التي تسبق دورتك القادمة.';

  @override
  String progDayOf(int day) {
    return 'اليوم $day من 7';
  }

  @override
  String get rcCard => 'ملخّص دورتك الأخيرة';

  @override
  String get rcInRange => 'هذا ضمن النطاق المعتاد من 21 إلى 35 يوماً.';

  @override
  String get rcOutRange =>
      'هذا خارج النطاق المعتاد من 21 إلى 35 يوماً. قد يحدث ذلك مرة؛ وإذا تكرّر فتحدّثي مع طبيب.';

  @override
  String get rcPeriodBody => 'يستمر الحيض عادة من 2 إلى 7 أيام.';

  @override
  String get rcLoggedBody => 'كل يوم تسجّلينه يجعل تقديراتك وأنماطك أدق.';

  @override
  String get rcMoodBody => 'غالباً ما يتبع المزاج هرموناتك على مدار الدورة.';

  @override
  String get rcEndT => 'مستعدة لدورة جديدة';

  @override
  String get rcEndB => 'تم تحديث تقديراتك. نلتقي في الملخّص القادم.';

  @override
  String rcLengthT(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'استمرت دورتك $days يوماً',
      few: 'استمرت دورتك $days أيام',
      two: 'استمرت دورتك يومين',
      one: 'استمرت دورتك يوماً واحداً',
    );
    return '$_temp0';
  }

  @override
  String rcPeriodT(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'استمر حيضك $days يوماً',
      few: 'استمر حيضك $days أيام',
      two: 'استمر حيضك يومين',
      one: 'استمر حيضك يوماً واحداً',
    );
    return '$_temp0';
  }

  @override
  String rcLoggedT(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'سجّلتِ $days يوماً',
      few: 'سجّلتِ $days أيام',
      two: 'سجّلتِ يومين',
      one: 'سجّلتِ يوماً واحداً',
      zero: 'لم تسجّلي أي يوم هذه المرة',
    );
    return '$_temp0';
  }

  @override
  String rcSymptomT(String symptom) {
    return 'الأكثر تسجيلاً: $symptom';
  }

  @override
  String rcSymptomB(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'سُجّل $count مرة. اسألي Petaly عمّا قد يساعد في المرة القادمة.',
      few: 'سُجّل $count مرات. اسألي Petaly عمّا قد يساعد في المرة القادمة.',
      two: 'سُجّل مرتين. اسألي Petaly عمّا قد يساعد في المرة القادمة.',
      one: 'سُجّل مرة واحدة. اسألي Petaly عمّا قد يساعد في المرة القادمة.',
    );
    return '$_temp0';
  }

  @override
  String rcMoodT(String mood) {
    return 'مزاجك الأكثر تكراراً: $mood';
  }

  @override
  String get setTitle => 'الإعدادات';

  @override
  String get setPremiumActive => 'مفعّل';

  @override
  String get setPremiumSoon => 'قريبًا · التتبّع يبقى مجانيًا';

  @override
  String get setManageSubscription => 'إدارة الاشتراك';

  @override
  String get setPrivacyPolicy => 'سياسة الخصوصية';

  @override
  String get setTerms => 'شروط الاستخدام';

  @override
  String get setDefaultCycle => 'طول الدورة الافتراضي';

  @override
  String get setPeriodLength => 'مدة الدورة الشهرية';

  @override
  String get setLengthsHint =>
      'يُستخدم حتى تسجّلي دورتين أو أكثر. بعدها يُستخدم متوسطك الفعلي.';

  @override
  String get setDailyPlan => 'الخطة اليومية';

  @override
  String get setTrackingGoal => 'هدف التتبّع';

  @override
  String get setGoalRoutine => 'بناء روتين يومي';

  @override
  String get setTimeToMove => 'وقت الحركة';

  @override
  String setMinutes(int minutes) {
    return '$minutes دقيقة';
  }

  @override
  String get setFoodPreference => 'تفضيل الطعام';

  @override
  String get setFoodEverything => 'الكل';

  @override
  String get setFoodVegetarian => 'نباتي';

  @override
  String get setFoodVegan => 'نباتي صرف';

  @override
  String get setEnergyMode => 'وضع الطاقة';

  @override
  String get setEnergyModeHint =>
      'خطّطي حسب تسجيلك اليومي وأوقفي تقديرات الدورة مؤقتًا.';

  @override
  String get setRemindersAllOff => 'كلها متوقفة';

  @override
  String setRemindersOn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تذكير مفعّل',
      few: '$count تذكيرات مفعّلة',
      two: 'تذكيران مفعّلان',
      one: 'تذكير واحد مفعّل',
    );
    return '$_temp0';
  }

  @override
  String get setUnits => 'الوحدات';

  @override
  String get setUnitsImperial => 'lb و °F';

  @override
  String get setUnitsMetric => 'kg و °C';

  @override
  String get setDataLocal => 'بياناتك تبقى على هذا الهاتف';

  @override
  String get setDataLocalHint => 'لا يُرفع أو يُشارك أي شيء.';

  @override
  String get setExport => 'تصدير بياناتي';

  @override
  String get setExportHint => 'جدول بيانات (CSV) ونسخة كاملة (JSON).';

  @override
  String get setExportEmpty => 'لا يوجد ما يُصدَّر بعد. سجّلي يومًا أولًا.';

  @override
  String get setExportSubject => 'بياناتي في Petaly';

  @override
  String get setExportFailed => 'تعذّر فتح المشاركة. حاولي مرة أخرى.';

  @override
  String get setDeleteAll => 'حذف كل بياناتي';

  @override
  String get setDeleteTitle => 'حذف كل شيء؟';

  @override
  String get setDeleteBody =>
      'سيؤدي هذا إلى حذف كل الدورات والتسجيلات والإعدادات من هذا الهاتف. لا يمكن التراجع عن ذلك.';

  @override
  String get setDeleteConfirm => 'حذف كل شيء';

  @override
  String setFooter(String version) {
    return 'Petaly $version · تُحفظ تسجيلاتك على هذا الجهاز.';
  }

  @override
  String get remTitle => 'التذكيرات';

  @override
  String get remIntro => 'فقط ما تفعّلينه. بلا إعلانات ولا تسويق، أبدًا.';

  @override
  String get remBlocked =>
      'الإشعارات متوقفة لتطبيق Petaly. فعّليها من إعدادات الهاتف ← Petaly ← الإشعارات، ثم حاولي مرة أخرى.';

  @override
  String get remSectionCycle => 'دورتك';

  @override
  String get remPregnancyPaused =>
      'تذكيرات الدورة متوقفة مؤقتًا أثناء متابعتك لحملك.';

  @override
  String get remPeriodSoon => 'اقتراب الدورة الشهرية';

  @override
  String remPeriodSoonHint(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'قبل $days يومًا من موعدها المحتمل',
      few: 'قبل $days أيام من موعدها المحتمل',
      two: 'قبل يومين من موعدها المحتمل',
      one: 'قبل يوم من موعدها المحتمل',
    );
    return '$_temp0';
  }

  @override
  String get remPeriodStart => 'هل بدأت دورتك الشهرية؟';

  @override
  String get remPeriodStartHint => 'في اليوم الأكثر احتمالًا';

  @override
  String get remFertile => 'فترة الخصوبة';

  @override
  String get remFertileOff => 'يحتاج إلى التقديرات (وضع الطاقة مفعّل)';

  @override
  String get remFertileHint => 'عندما قد تبدأ (تقدير)';

  @override
  String get remCycleAt => 'تذكيرات الدورة الساعة';

  @override
  String get remSectionDaily => 'كل يوم';

  @override
  String get remDaily => 'التسجيل اليومي';

  @override
  String remAt(String time) {
    return 'الساعة $time';
  }

  @override
  String get remTime => 'الوقت';

  @override
  String get remPill => 'تذكير الحبوب';

  @override
  String get remSectionPrivacy => 'الخصوصية';

  @override
  String get remDiscreet => 'نص متحفّظ';

  @override
  String get remDiscreetHint => 'لا تذكر شاشة القفل أبدًا «الدورة الشهرية».';

  @override
  String get remFooter =>
      'تُجدوَل التذكيرات على هذا الهاتف. لا يُرسل أي شيء إلى خادم.';

  @override
  String get remPickTitle => 'موعد التذكير';

  @override
  String remChangeTime(String label, String time) {
    return '$label $time. تغيير';
  }

  @override
  String get remDaysBefore => 'عدد الأيام قبلها';

  @override
  String get remOneLess => 'يوم أقل';

  @override
  String get remOneMore => 'يوم أكثر';

  @override
  String remPreviewLabel(String title, String body) {
    return 'معاينة شاشة القفل: $title. $body';
  }

  @override
  String get remNow => 'الآن';

  @override
  String get notifDailyTitle => 'كيف تشعرين اليوم؟';

  @override
  String get notifDailyBody =>
      'تسجيل لمدة 10 ثوانٍ يساعد Petaly على فهم أنماطك.';

  @override
  String get notifDailyQuiet => 'حان وقت تسجيلك.';

  @override
  String get notifPillTitle => 'تذكير الحبوب';

  @override
  String get notifPillBody => 'حان وقت تناول حبتك.';

  @override
  String get notifPillQuiet => 'تذكيرك اليومي.';

  @override
  String get notifPeriodSoonTitle => 'قد تبدأ دورتك الشهرية قريبًا';

  @override
  String notifPeriodSoonBody(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'قد تبدأ بعد $days يومًا تقريبًا. تقدير مبني على دوراتك.',
      few: 'قد تبدأ بعد $days أيام تقريبًا. تقدير مبني على دوراتك.',
      two: 'قد تبدأ بعد يومين تقريبًا. تقدير مبني على دوراتك.',
      one: 'قد تبدأ بعد يوم واحد تقريبًا. تقدير مبني على دوراتك.',
    );
    return '$_temp0';
  }

  @override
  String get notifGentle => 'تذكير لطيف من Petaly.';

  @override
  String get notifPeriodStartTitle => 'هل بدأت دورتك الشهرية؟';

  @override
  String get notifPeriodStartBody =>
      'سجّليها في Petaly وستتحدّث تقديراتك فورًا.';

  @override
  String get notifQuickCheckIn => 'حان وقت تسجيل سريع.';

  @override
  String get notifFertileTitle => 'قد تبدأ فترة خصوبتك اليوم';

  @override
  String get notifFertileBody => 'هذا تقدير وليس وسيلة لمنع الحمل.';

  @override
  String get notifTrialTitle => 'تنتهي تجربتك المجانية بعد يومين';

  @override
  String get notifTrialBody =>
      'تنتهي تجربتك المجانية بعد يومين. لن يتم تحصيل أي مبلغ إذا ألغيتِ قبل ذلك.';

  @override
  String get notifTrialQuiet =>
      'تذكير بخصوص حسابك. افتحي Petaly لمعرفة التفاصيل.';

  @override
  String get premTitle => 'Petaly Premium';

  @override
  String get premClose => 'إغلاق Premium';

  @override
  String get premHeadlineActive => 'مساحتك لفهم أعمق';

  @override
  String get premHeadline => 'فهم أعمق قليلًا،\nمع Petaly Premium';

  @override
  String get premFree => 'تتبّع دورتك يبقى مجانيًا. دائمًا.';

  @override
  String get premBenefitAi => 'مساحة أكبر لأسئلتك';

  @override
  String get premBenefitAiDetail => 'أسئلة أكثر بكثير، كل يوم';

  @override
  String get premBenefitInsights => 'نظرة أقرب إلى أنماطك';

  @override
  String get premBenefitInsightsDetail => 'سجل دوراتك كاملًا وأنماط أعراضك';

  @override
  String get premBenefitReport => 'وقت للتأمل في أسبوعك';

  @override
  String get premBenefitReportDetail =>
      'ملخص أسبوعي بالذكاء الاصطناعي وملف PDF لطبيبك';

  @override
  String get premPlannedUsd => 'الخطط المقترحة · USD';

  @override
  String get premPlannedTag => 'مقترحة · USD';

  @override
  String get premYearly => 'سنوي';

  @override
  String get premMonthly => 'شهري';

  @override
  String premPerYear(String price) {
    return '$price/سنة';
  }

  @override
  String premPerMonth(String price) {
    return '$price/شهر';
  }

  @override
  String premAboutMonthly(String price) {
    return 'حوالي $price/شهر';
  }

  @override
  String premTrialYear(int days, String price) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days يومًا',
      few: '$days أيام',
      two: 'يومين',
      one: 'يوم واحد',
    );
    return 'تجربة مجانية لمدة $_temp0، ثم $price/سنة. يمكنك الإلغاء في أي وقت من الإعدادات. يتجدد تلقائياً ما لم تلغي قبل انتهاء التجربة بـ24 ساعة على الأقل.';
  }

  @override
  String premRenewYear(String price) {
    return '$price/سنة. يتجدد تلقائيًا. يمكنك الإلغاء في أي وقت من الإعدادات.';
  }

  @override
  String premTrialMonth(int days, String price) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days يومًا',
      few: '$days أيام',
      two: 'يومين',
      one: 'يوم واحد',
    );
    return 'تجربة مجانية لمدة $_temp0، ثم $price/شهر. يمكنك الإلغاء في أي وقت من الإعدادات. يتجدد تلقائياً ما لم تلغي قبل انتهاء التجربة بـ24 ساعة على الأقل.';
  }

  @override
  String premRenewMonth(String price) {
    return '$price/شهر. يتجدد تلقائيًا. يمكنك الإلغاء في أي وقت من الإعدادات.';
  }

  @override
  String premPlannedOffer(String price) {
    return 'العرض السنوي المقترح: تجربة مجانية لمدة 7 أيام، ثم $price/سنة. يمكنك الإلغاء في أي وقت من الإعدادات. يؤكّد المتجر أهليتك.';
  }

  @override
  String get premSoon => 'تعذّر تحميل الخطط. تحقّقي من اتصالك وحاولي مجدداً.';

  @override
  String get premActiveNote => 'Premium مفعّل في حسابك.';

  @override
  String get premActiveButton => 'Premium مفعّل';

  @override
  String get premStartTrial => 'ابدئي التجربة المجانية';

  @override
  String get premContinue => 'المتابعة مع Premium';

  @override
  String get premRestore => 'استعادة المشتريات';

  @override
  String get premRestored => 'تمت استعادة المشتريات.';

  @override
  String get premNoSubscription => 'لم يتم العثور على اشتراك فعّال.';

  @override
  String get premTerms => 'الشروط';

  @override
  String get premPrivacy => 'الخصوصية';

  @override
  String get premLinkUnavailable =>
      'هذه الصفحة غير متاحة بعد. حاولي مرة أخرى لاحقًا.';

  @override
  String get premErrProcessing =>
      'لا تزال عملية الشراء قيد المعالجة. جرّبي استعادة المشتريات بعد قليل.';

  @override
  String get premErrNotFound =>
      'لم يتم العثور على اشتراك Premium فعّال لحساب المتجر هذا.';

  @override
  String get premErrUnreachable =>
      'تعذّر الوصول إلى المتجر. تحقّقي من اتصالك وحاولي مرة أخرى.';

  @override
  String get premErrPurchaseFailed => 'تعذّر إتمام الشراء. حاولي مرة أخرى.';

  @override
  String get premErrRestoreFailed =>
      'تعذّرت استعادة المشتريات. تحقّقي من اتصالك وحاولي مرة أخرى.';

  @override
  String get premErrUnavailable =>
      'الشراء غير متاح على هذا الجهاز بعد. حاولي مرة أخرى لاحقًا.';

  @override
  String get coreEstimate => 'تقدير';

  @override
  String get corePhasePeriod => 'الدورة الشهرية';

  @override
  String get corePhaseFollicular => 'المرحلة الجريبية';

  @override
  String get corePhaseFertile => 'فترة الخصوبة (تقدير)';

  @override
  String get corePhaseOvulation => 'الإباضة (تقدير)';

  @override
  String get corePhaseLuteal => 'المرحلة الأصفرية';

  @override
  String get corePeriodStartQuestion => 'متى بدأت دورتك الشهرية؟';

  @override
  String get coreSavedToday => 'تم حفظ بداية الدورة الشهرية لليوم.';

  @override
  String coreSavedOn(String date) {
    return 'تم حفظ بداية الدورة الشهرية في $date.';
  }

  @override
  String get coreSavedOnTime =>
      'تم الحفظ. في اليوم المُقدَّر تمامًا. تم تحديث التوقعات.';

  @override
  String coreSavedEarlier(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other:
          'تم الحفظ. جاءت قبل الموعد المُقدَّر بـ$days يومًا. تم تحديث التوقعات.',
      few:
          'تم الحفظ. جاءت قبل الموعد المُقدَّر بـ$days أيام. تم تحديث التوقعات.',
      two: 'تم الحفظ. جاءت قبل الموعد المُقدَّر بيومين. تم تحديث التوقعات.',
      one: 'تم الحفظ. جاءت قبل الموعد المُقدَّر بيوم واحد. تم تحديث التوقعات.',
    );
    return '$_temp0';
  }

  @override
  String coreSavedLater(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other:
          'تم الحفظ. جاءت بعد الموعد المُقدَّر بـ$days يومًا. تم تحديث التوقعات.',
      few:
          'تم الحفظ. جاءت بعد الموعد المُقدَّر بـ$days أيام. تم تحديث التوقعات.',
      two: 'تم الحفظ. جاءت بعد الموعد المُقدَّر بيومين. تم تحديث التوقعات.',
      one: 'تم الحفظ. جاءت بعد الموعد المُقدَّر بيوم واحد. تم تحديث التوقعات.',
    );
    return '$_temp0';
  }

  @override
  String get coreSaveFailed => 'تعذّر الحفظ. حاولي مرة أخرى.';

  @override
  String get coreChooseDate => 'اختاري تاريخًا';

  @override
  String coreDateChange(String date) {
    return 'التاريخ، $date. تغيير';
  }

  @override
  String get corePrevMonth => 'الشهر السابق';

  @override
  String get coreNextMonth => 'الشهر التالي';

  @override
  String get coreProgress => 'التقدّم';

  @override
  String coreStep(int current, int total) {
    return 'الخطوة $current من $total';
  }

  @override
  String corePart(int current, int total) {
    return 'الجزء $current من $total';
  }

  @override
  String coreDaysUnit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'يومًا',
      few: 'أيام',
      two: 'أيام',
      one: 'يوم',
    );
    return '$_temp0';
  }

  @override
  String coreDaysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count يومًا',
      few: '$count أيام',
      two: 'يومان',
      one: 'يوم واحد',
    );
    return '$_temp0';
  }

  @override
  String get svViewProfile => 'عرض الملف الشخصي';

  @override
  String get svAddName => 'أضيفي اسمك';

  @override
  String get svExperienceTitle => 'تجربتك مع Petaly';

  @override
  String svModeChanged(String mode) {
    return 'الآن: $mode';
  }

  @override
  String get svPremiumBody =>
      'إحصاءات أعمق وإجابات أكثر. يبقى التتبّع مجانياً.';

  @override
  String get svPremiumCta => 'اكتشفي Premium';

  @override
  String get svSecCycle => 'دورتك';

  @override
  String get svSecApp => 'التطبيق';

  @override
  String get svSecPrivacy => 'الخصوصية والبيانات';

  @override
  String get svSecSubscription => 'الاشتراك';

  @override
  String get svSecAbout => 'المساعدة وحول التطبيق';

  @override
  String get svCycleOvulation => 'الدورة والإباضة';

  @override
  String svCycleSummary(int cycle, int period) {
    return 'الدورة $cycle يوماً · الحيض $period أيام';
  }

  @override
  String get svPrivacyHint => 'على هذا الهاتف · تصدير · حذف';

  @override
  String get svAbout => 'حول Petaly';

  @override
  String svAboutHint(String version) {
    return 'الإصدار $version';
  }

  @override
  String get svProtectedTitle => 'بياناتك محمية';

  @override
  String get svProtectedBody =>
      'تبقى بياناتك على هذا الهاتف. لا إعلانات ولا بيع للبيانات، ويمكنك حذف كل شيء في أي وقت.';

  @override
  String get svLearnMore => 'اعرفي المزيد';

  @override
  String get svProfileTitle => 'الملف الشخصي';

  @override
  String get svChooseAvatar => 'اختاري صورة';

  @override
  String get svAvatarInitial => 'الحرف الأول';

  @override
  String get svNameLabel => 'اسمك';

  @override
  String get svNameHint => 'الاسم أو اللقب';

  @override
  String get svNameSaved => 'تم حفظ الاسم.';

  @override
  String get svLifestyle => 'نمط الحياة';

  @override
  String get svLifestyleHint => 'تُستخدم لاقتراحات خطتك اليومية.';

  @override
  String get svPrivacyTitle => 'الخصوصية والبيانات';

  @override
  String get svFactPhone => 'تُحفظ بياناتك على هذا الهاتف.';

  @override
  String get svFactNoAds => 'لا إعلانات ولا تتبّع لأغراض إعلانية.';

  @override
  String get svFactConsent => 'لا يخرج أي شيء من هاتفك دون أن نسألك أولاً.';

  @override
  String get svFactDelete => 'يمكنك حذف كل شيء في أي وقت.';

  @override
  String get svLegal => 'قانوني';

  @override
  String get svAboutBody =>
      'يساعدك Petaly على فهم دورتك. يقدّم تقديرات ومعلومات، وليس نصيحة طبية أو تشخيصاً، وليس وسيلة لمنع الحمل. إذا كان هناك ما يقلقك، تحدّثي مع طبيبة أو ممرضة.';

  @override
  String get svLicenses => 'تراخيص المصادر المفتوحة';

  @override
  String get svCredits =>
      'الرسوم وبعض الأيقونات: أعمال أصلية من Petaly. الأيقونات: Iconsax (MIT).';

  @override
  String get svPregnancyDueTitle => 'متى موعد الولادة المتوقع؟';

  @override
  String svAvatarPortrait(int n) {
    return 'صورة $n';
  }

  @override
  String get svAiConsent => 'المساعد الذكي';

  @override
  String get svAiConsentOn =>
      'مفعّل: يُرسَل سؤالك وملخص تسجيلاتك إلى Google عندما تسألين';

  @override
  String get svAiConsentOff =>
      'متوقف: لا يُرسَل شيء. سيسألك Petaly من جديد قبل سؤالك التالي';

  @override
  String get shellToday => 'اليوم';

  @override
  String get shellCalendar => 'التقويم';

  @override
  String get shellInsights => 'الإحصاءات';

  @override
  String get shellAdvice => 'نصائح';

  @override
  String get shellMessages => 'الرسائل';

  @override
  String get phasePeriod => 'الدورة الشهرية';

  @override
  String get phaseFollicular => 'المرحلة الجريبية';

  @override
  String get phaseFertile => 'فترة الخصوبة (تقدير)';

  @override
  String get phaseOvulation => 'الإباضة (تقدير)';

  @override
  String get phaseLuteal => 'المرحلة الأصفرية';

  @override
  String get phaseShortFertile => 'فترة الخصوبة';

  @override
  String get phaseShortOvulation => 'الإباضة';

  @override
  String get phaseHintMenstruation =>
      'غالبًا ما تنخفض الطاقة أثناء الدورة الشهرية. الراحة والدفء قد يخففان التقلصات.';

  @override
  String get phaseHintFollicular =>
      'تشعر كثيرات بطاقة أكبر الآن مع ارتفاع هرمون الإستروجين.';

  @override
  String get phaseHintFertile =>
      'هذه فترة خصوبتك المقدّرة. ليست وسيلة لمنع الحمل.';

  @override
  String get phaseHintOvulation =>
      'قد تحدث الإباضة في حدود اليوم. هذا تقدير، وليس وسيلة لمنع الحمل.';

  @override
  String get phaseHintLuteal =>
      'غالبًا ما تنخفض الطاقة في الأيام التي تسبق الدورة. النوم مبكرًا قد يساعدك.';

  @override
  String get todayStatusEnergy => 'خطّطي حسب طاقتك';

  @override
  String get todayStatusNoData => 'أضيفي آخر دورة شهرية لتري دورتك';

  @override
  String todayStatusPeriodDay(int day) {
    return 'اليوم $day من الدورة الشهرية';
  }

  @override
  String todayStatusRange(int from, int to) {
    String _temp0 = intl.Intl.pluralLogic(
      to,
      locale: localeName,
      other: 'قد تبدأ الدورة الشهرية خلال $from إلى $to يوم',
      many: 'قد تبدأ الدورة الشهرية خلال $from إلى $to يومًا',
      few: 'قد تبدأ الدورة الشهرية خلال $from إلى $to أيام',
      two: 'قد تبدأ الدورة الشهرية خلال $from إلى $to يوم',
      one: 'قد تبدأ الدورة الشهرية خلال $from إلى $to يوم',
      zero: 'قد تبدأ الدورة الشهرية خلال $from إلى $to يوم',
    );
    return '$_temp0';
  }

  @override
  String todayStatusInDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'قد تبدأ الدورة الشهرية خلال $days يوم',
      many: 'قد تبدأ الدورة الشهرية خلال $days يومًا',
      few: 'قد تبدأ الدورة الشهرية خلال $days أيام',
      two: 'قد تبدأ الدورة الشهرية خلال يومين',
      one: 'قد تبدأ الدورة الشهرية خلال يوم واحد',
      zero: 'قد تبدأ الدورة الشهرية اليوم',
    );
    return '$_temp0';
  }

  @override
  String todaySubEstimatedFor(String date) {
    return 'التقدير: $date';
  }

  @override
  String get todaySubVaries =>
      'دوراتك متفاوتة، لذا هذه فترة وليست تاريخًا محددًا.';

  @override
  String get todayStatusTomorrow => 'قد تبدأ الدورة الشهرية غدًا';

  @override
  String get todayStatusToday => 'الدورة الشهرية متوقعة اليوم';

  @override
  String get todaySubExpectedToday => 'هذا تقدير. سجّليها عندما تبدأ.';

  @override
  String get todayStatusAnyDay => 'قد تبدأ الدورة الشهرية في أي يوم الآن';

  @override
  String todaySubPastEstimate(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days يوم بعد التقدير، وما زلتِ ضمن فترتك المعتادة.',
      many: '$days يومًا بعد التقدير، وما زلتِ ضمن فترتك المعتادة.',
      few: '$days أيام بعد التقدير، وما زلتِ ضمن فترتك المعتادة.',
      two: 'يومان بعد التقدير، وما زلتِ ضمن فترتك المعتادة.',
      one: 'يوم واحد بعد التقدير، وما زلتِ ضمن فترتك المعتادة.',
      zero: '$days يوم بعد التقدير، وما زلتِ ضمن فترتك المعتادة.',
    );
    return '$_temp0';
  }

  @override
  String todayStatusLate(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'تأخرت الدورة الشهرية $days يوم عن التقدير',
      many: 'تأخرت الدورة الشهرية $days يومًا عن التقدير',
      few: 'تأخرت الدورة الشهرية $days أيام عن التقدير',
      two: 'تأخرت الدورة الشهرية يومين عن التقدير',
      one: 'تأخرت الدورة الشهرية يومًا واحدًا عن التقدير',
      zero: 'تأخرت الدورة الشهرية $days يوم عن التقدير',
    );
    return '$_temp0';
  }

  @override
  String get todaySubLate =>
      'قد يؤخر التوتر أو السفر أو المرض الدورة الشهرية. إن كان هناك احتمال للحمل، يمكن لاختبار أن يخبرك.';

  @override
  String get todayEditPeriod => 'عدّلي الدورة';

  @override
  String get todayLogPeriodStart => 'سجّلي بداية الدورة';

  @override
  String get todayLogFeels => 'سجّلي شعورك اليوم';

  @override
  String get todaySymptoms => 'الأعراض';

  @override
  String get todayLogTest => 'سجّلي اختبارًا';

  @override
  String get todayDailyInsights => 'ملاحظاتي اليومية';

  @override
  String get todayDailyGuides => 'أدلة يومية';

  @override
  String get todayJournal => 'يومياتي';

  @override
  String get todayPatterns => 'أنماطي';

  @override
  String get todayCycleHistory => 'سجل الدورات';

  @override
  String get todayRingDay => 'يوم';

  @override
  String get todaySettingsTooltip => 'الإعدادات';

  @override
  String get todayOpenCalendar => 'افتحي التقويم';

  @override
  String get todayEnergyToday => 'طاقة اليوم';

  @override
  String get todayFutureSnack => 'يمكنك التسجيل لليوم أو للأيام السابقة.';

  @override
  String get todayFertileEst => 'فترة الخصوبة (تقدير)';

  @override
  String get todayOvulationEst => 'الإباضة (تقدير)';

  @override
  String get todayEstimatesOnly => 'تقديرات فقط. ليست وسيلة لمنع الحمل.';

  @override
  String todayDayCount(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days يوم',
      many: '$days يومًا',
      few: '$days أيام',
      two: 'يومان',
      one: 'يوم واحد',
      zero: '$days يوم',
    );
    return '$_temp0';
  }

  @override
  String get todayConfLearning => 'قيد التعلّم';

  @override
  String get todayConfLow => 'ثقة منخفضة';

  @override
  String get todayConfGood => 'ثقة جيدة';

  @override
  String get todayConfHigh => 'ثقة عالية';

  @override
  String get todayNextPeriod => 'الدورة الشهرية القادمة';

  @override
  String todayMostLikely(String date) {
    return 'الأرجح: $date';
  }

  @override
  String todayNextSem(
    String from,
    String to,
    String likely,
    String confidence,
  ) {
    return 'الدورة الشهرية القادمة محتملة بين $from و$to، والأرجح $likely. $confidence.';
  }

  @override
  String get todayEnergyModeNote =>
      'وضع الطاقة مفعّل، لذا لا تعرض صفحة اليوم تاريخًا محددًا.';

  @override
  String get todayHowEstimate => 'كيف نقدّر';

  @override
  String get todayHowLumaEstimates => 'كيف تقدّر Petaly';

  @override
  String todayWhyLearning(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other:
          'بناءً على طول الدورة الذي اخترتِه ($days يوم). سجّلي دورتك القادمة وستبدأ Petaly بتعلّم إيقاعك.',
      many:
          'بناءً على طول الدورة الذي اخترتِه ($days يومًا). سجّلي دورتك القادمة وستبدأ Petaly بتعلّم إيقاعك.',
      few:
          'بناءً على طول الدورة الذي اخترتِه ($days أيام). سجّلي دورتك القادمة وستبدأ Petaly بتعلّم إيقاعك.',
      two: 'بناءً على طول الدورة الذي اخترتِه (يومان). سجّلي دورتك القادمة وستبدأ Petaly بتعلّم إيقاعك.',
      one: 'بناءً على طول الدورة الذي اخترتِه (يوم واحد). سجّلي دورتك القادمة وستبدأ Petaly بتعلّم إيقاعك.',
      zero:
          'بناءً على طول الدورة الذي اخترتِه ($days يوم). سجّلي دورتك القادمة وستبدأ Petaly بتعلّم إيقاعك.',
    );
    return '$_temp0';
  }

  @override
  String todaySpanRange(int from, int to) {
    String _temp0 = intl.Intl.pluralLogic(
      to,
      locale: localeName,
      other: '$from–$to يوم',
      many: '$from–$to يومًا',
      few: '$from–$to أيام',
      two: '$from–$to يوم',
      one: '$from–$to يوم',
      zero: '$from–$to يوم',
    );
    return '$_temp0';
  }

  @override
  String todayWhyVaries(int n, String span) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other:
          'استمرت آخر $n دورة $span، لذا الفترة أوسع. هذا شائع، وستصبح أدق كلما سجّلتِ.',
      many:
          'استمرت آخر $n دورة $span، لذا الفترة أوسع. هذا شائع، وستصبح أدق كلما سجّلتِ.',
      few:
          'استمرت آخر $n دورات $span، لذا الفترة أوسع. هذا شائع، وستصبح أدق كلما سجّلتِ.',
      two:
          'استمرت آخر دورتين $span، لذا الفترة أوسع. هذا شائع، وستصبح أدق كلما سجّلتِ.',
      one:
          'استمرت آخر دورة $span، لذا الفترة أوسع. هذا شائع، وستصبح أدق كلما سجّلتِ.',
      zero:
          'استمرت آخر $n دورة $span، لذا الفترة أوسع. هذا شائع، وستصبح أدق كلما سجّلتِ.',
    );
    return '$_temp0';
  }

  @override
  String todayWhyFewBased(int n, String span) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'بناءً على $n دورة مسجّلة ($span).',
      many: 'بناءً على $n دورة مسجّلة ($span).',
      few: 'بناءً على $n دورات مسجّلة ($span).',
      two: 'بناءً على دورتين مسجّلتين ($span).',
      one: 'بناءً على دورة واحدة مسجّلة ($span).',
      zero: 'بناءً على $n دورة مسجّلة ($span).',
    );
    return '$_temp0';
  }

  @override
  String todayWhyFewMore(int more) {
    String _temp0 = intl.Intl.pluralLogic(
      more,
      locale: localeName,
      other: 'سجّلي $more دورة أخرى لتصبح أدق.',
      many: 'سجّلي $more دورة أخرى لتصبح أدق.',
      few: 'سجّلي $more دورات أخرى لتصبح أدق.',
      two: 'سجّلي دورتين أخريين لتصبح أدق.',
      one: 'سجّلي دورة أخرى لتصبح أدق.',
      zero: 'سجّلي $more دورة أخرى لتصبح أدق.',
    );
    return '$_temp0';
  }

  @override
  String todayWhySteady(int n, String span) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'بناءً على آخر $n دورة ($span).',
      many: 'بناءً على آخر $n دورة ($span).',
      few: 'بناءً على آخر $n دورات ($span).',
      two: 'بناءً على آخر دورتين ($span).',
      one: 'بناءً على آخر دورة ($span).',
      zero: 'بناءً على آخر $n دورة ($span).',
    );
    return '$_temp0';
  }

  @override
  String get todayExpOwnTitle => 'من دوراتك أنتِ';

  @override
  String get todayExpOwnBody =>
      'نحسب متوسط آخر 6 دورات لديك. وقبل ذلك، نستخدم طول الدورة الذي اخترتِه.';

  @override
  String get todayExpWindowTitle => 'فترة، وليست يومًا واحدًا';

  @override
  String get todayExpWindowBody =>
      'تتغير الدورات ببضعة أيام، لذا نعرض الأيام التي يُرجّح أن تبدأ فيها دورتك. كلما تفاوتت دوراتك، اتسعت الفترة.';

  @override
  String get todayExpSureTitle => 'مدى ثقتنا';

  @override
  String get todayExpSureBody =>
      'قيد التعلّم: لا توجد دورة كاملة بعد. منخفضة: دورة أو دورتان، أو دورات متفاوتة كثيرًا. جيدة وعالية: 3 دورات منتظمة أو أكثر.';

  @override
  String get todayExpLearnTitle => 'تتعلّم كلما سجّلتِ';

  @override
  String get todayExpLearnBody => 'كل دورة تسجّلينها تحدّث الفترة فورًا.';

  @override
  String get todayExpDisclaimer =>
      'تقديرات فقط، وليست نصيحة طبية ولا وسيلة لمنع الحمل.';

  @override
  String get todayPlanTitle => 'خطتك اليومية';

  @override
  String get todayPlanEnergyQ => 'كيف طاقتك؟';

  @override
  String get todayPlanLow => 'منخفضة';

  @override
  String get todayPlanSteady => 'مستقرة';

  @override
  String get todayPlanHigh => 'عالية';

  @override
  String todayPlanMove(int minutes) {
    return 'حركة · $minutes دقيقة';
  }

  @override
  String get todayPlanMeal => 'فكرة وجبة';

  @override
  String get todayPlanCare => 'العناية بنفسك';

  @override
  String todayPlanSwap(String title) {
    return 'استبدلي: $title';
  }

  @override
  String get todayPlanStop => 'توقّفي إذا شعرتِ بأي ألم.';

  @override
  String get todayPlanUndone => 'تحديد كغير منجز';

  @override
  String get todayPlanDone => 'تحديد كمنجز';

  @override
  String get todayIdeaMoveStrollTitle => 'نزهة سهلة في الهواء الطلق';

  @override
  String get todayIdeaMoveStrollSteps =>
      'اختاري طريقًا مستويًا. امشي بخطى هادئة، ثم خففي السرعة في الدقائق الأخيرة.';

  @override
  String get todayIdeaMoveChairTitle => 'حركة لطيفة على الكرسي';

  @override
  String get todayIdeaMoveChairSteps =>
      'اجلسي براحة، وحرّكي كتفيكِ وكاحليكِ في دوائر. بدّلي بين المشي البطيء جالسةً وفترات راحة.';

  @override
  String get todayIdeaMoveLoopTitle => 'جولة في حيّك';

  @override
  String get todayIdeaMoveLoopSteps =>
      'ابدئي بمشي خفيف. زيدي السرعة حتى تشعري بالراحة، ثم أنهي ببطء.';

  @override
  String get todayIdeaMoveStretchTitle => 'استراحة تمدد وقوفًا';

  @override
  String get todayIdeaMoveStretchSteps =>
      'امشي بلطف في مكانك. بدّلي بين التمدد الجانبي وتمدد خفيف لعضلة الساق، مع استراحة بين الحركات.';

  @override
  String get todayIdeaMoveBriskTitle => 'فترات من المشي السريع';

  @override
  String get todayIdeaMoveBriskSteps =>
      'امشي بهدوء للإحماء. بدّلي بين دقيقة من المشي السريع ودقيقة بخطى هادئة. ثم استرخي تدريجيًا.';

  @override
  String get todayIdeaMoveCircuitTitle => 'تمارين متتالية في غرفة المعيشة';

  @override
  String get todayIdeaMoveCircuitSteps =>
      'ابدئي بالمشي الخفيف في مكانك للإحماء. بدّلي بين الجلوس والوقوف من الكرسي، والضغط على الحائط، والخطوات الجانبية، مع راحة بين الجولات.';

  @override
  String get todayIdeaMealChickpeaTitle => 'طبق الحمص بالليمون';

  @override
  String get todayIdeaMealChickpeaSteps =>
      'اغسلي الحمص وقطّعي الخيار شرائح. اخلطيهما مع أرز مطبوخ وعصير ليمون وزيت زيتون.';

  @override
  String get todayIdeaMealOatsTitle => 'شوفان بزبدة الفول السوداني';

  @override
  String get todayIdeaMealOatsSteps =>
      'اطهي الشوفان في الماء على نار هادئة حتى يلين. أضيفي زبدة الفول السوداني وزيّنيه بشرائح الموز.';

  @override
  String get todayIdeaMealLentilTitle => 'توست بالعدس والطماطم';

  @override
  String get todayIdeaMealLentilSteps =>
      'سخّني العدس المطبوخ مع الطماطم المقطعة. ضعيه على خبز محمّص وأضيفي أعشابًا طازجة.';

  @override
  String get todayIdeaMealAvocadoTitle => 'توست بالأفوكادو والليم';

  @override
  String get todayIdeaMealAvocadoSteps =>
      'اهرسي الأفوكادو مع عصير الليم. افرديه على التوست وزيّنيه بشرائح الطماطم.';

  @override
  String get todayIdeaMealYogurtTitle => 'زبادي بالتوت';

  @override
  String get todayIdeaMealYogurtSteps =>
      'ضعي زبادي سادة في وعاء. أضيفي التوت والشوفان ورشة قرفة.';

  @override
  String get todayIdeaMealTunaTitle => 'لفافة التونة والخيار';

  @override
  String get todayIdeaMealTunaSteps =>
      'اخلطي التونة المعلبة مع عصير الليمون وزيت الزيتون. أضيفي شرائح الخيار ولفّيها في خبز التورتيلا.';

  @override
  String get todayIdeaCareOutsideTitle => 'دقيقة هادئة في الخارج';

  @override
  String get todayIdeaCareOutsideSteps =>
      'اخرجي أو اجلسي قرب نافذة. انتبهي لثلاثة أصوات من حولك ودعي كتفيكِ يسترخيان.';

  @override
  String get todayIdeaCareEveningTitle => 'حضّري لأمسية مريحة';

  @override
  String get todayIdeaCareEveningSteps =>
      'اختاري وقتًا للاسترخاء. جهّزي شيئًا مريحًا للقراءة وخففي إضاءة قريبة منك.';

  @override
  String get todayIdeaCarePauseTitle => 'استراحة بين المهام';

  @override
  String get todayIdeaCarePauseSteps =>
      'ضعي هاتفك جانبًا، واجلسي براحة، وامنحي نفسك دقيقة قبل بدء مهمتك التالية.';

  @override
  String get todayPregJournal => 'مذكرات حملك';

  @override
  String get todayPregDueToday => 'موعد ولادتك المتوقع اليوم';

  @override
  String get todayPregTimeline => 'مسار حملك';

  @override
  String todayPregDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days يوم على موعد ولادتك',
      many: '$days يومًا على موعد ولادتك',
      few: '$days أيام على موعد ولادتك',
      two: 'يومان على موعد ولادتك',
      one: 'يوم واحد على موعد ولادتك',
      zero: '$days يوم على موعد ولادتك',
    );
    return '$_temp0';
  }

  @override
  String todayPregDueDate(String date) {
    return 'موعد الولادة المتوقع · $date';
  }

  @override
  String get todayPregDueHelp => 'موعد الولادة المتوقع';

  @override
  String get todayPregAddDue => 'أضيفي موعد الولادة المتوقع';

  @override
  String get todayPregEditDue => 'عدّلي موعد الولادة';

  @override
  String get todayPregClear => 'امسحي التاريخ';

  @override
  String get calGoToday => 'الانتقال إلى اليوم';

  @override
  String get calMonth => 'شهر';

  @override
  String get calYear => 'سنة';

  @override
  String get calPrevMonth => 'الشهر السابق';

  @override
  String get calNextMonth => 'الشهر التالي';

  @override
  String get calPrevYear => 'السنة السابقة';

  @override
  String get calNextYear => 'السنة التالية';

  @override
  String get calPredictionsUpdated => 'تم تحديث التوقعات';

  @override
  String get calSaveError => 'تعذّر حفظ أيام دورتك. حاولي مرة أخرى.';

  @override
  String get calLegendPredicted => 'الدورة المتوقعة';

  @override
  String get calLegendPossible => 'قد تبدأ (فترة واسعة)';

  @override
  String get calPredictedEst => 'الدورة المتوقعة (تقدير)';

  @override
  String calCycleDay(int day) {
    return 'اليوم $day من الدورة';
  }

  @override
  String get calPeriodStarted => 'بدأت الدورة';

  @override
  String calFlow(String flow) {
    return 'النزيف: $flow';
  }

  @override
  String calOvulationTest(String result) {
    return 'اختبار الإباضة: $result';
  }

  @override
  String calPregnancyTest(String result) {
    return 'اختبار الحمل: $result';
  }

  @override
  String calWater(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count كوب ماء',
      many: '$count كوبًا من الماء',
      few: '$count أكواب ماء',
      two: 'كوبا ماء',
      one: 'كوب ماء واحد',
      zero: '$count كوب ماء',
    );
    return '$_temp0';
  }

  @override
  String get calFutureEmpty => 'يمكنك تسجيل هذا اليوم عندما يحين.';

  @override
  String get calNothingLogged => 'لا توجد أعراض أو أنشطة مسجّلة.';

  @override
  String get calLogDay => 'سجّلي هذا اليوم';

  @override
  String get calEditDay => 'عدّلي هذا اليوم';

  @override
  String get calStatPeriodDays => 'أيام الدورة المسجّلة';

  @override
  String get calStatCycles => 'الدورات المتابَعة';

  @override
  String get calNoDataBanner => 'سجّلي آخر دورة لتري التوقعات.';

  @override
  String get calTapDays => 'اضغطي على الأيام التي كانت فيها دورتك.';

  @override
  String calDaysSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم تحديد $count يوم',
      many: 'تم تحديد $count يومًا',
      few: 'تم تحديد $count أيام',
      two: 'تم تحديد يومين',
      one: 'تم تحديد يوم واحد',
      zero: 'لم تحدّدي أي يوم',
    );
    return '$_temp0';
  }

  @override
  String get calSaving => 'جارٍ الحفظ…';

  @override
  String get calFooterHint =>
      'اضغطي على يوم لتعديله. لا يمكن تسجيل الأيام القادمة بعد.';

  @override
  String get calSemSeparator => '، ';

  @override
  String get calSemLogged => 'دورة مسجّلة';

  @override
  String get calSemPredicted => 'دورة متوقعة';

  @override
  String get calSemPossible => 'قد تبدأ الدورة';

  @override
  String get calSemFertile => 'فترة خصوبة مقدّرة';

  @override
  String get calSemOvulation => 'إباضة مقدّرة';

  @override
  String get calSemToday => 'اليوم';

  @override
  String get calSemHasLog => 'يوجد تسجيل';

  @override
  String get calSemUnavailable => 'غير متاح';

  @override
  String get insNeeds3 => 'تحتاج إلى 3 دورات';

  @override
  String get insVeryRegular => 'منتظمة جدًا';

  @override
  String get insFairlyRegular => 'منتظمة إلى حد ما';

  @override
  String get insIrregular => 'غير منتظمة';

  @override
  String get insAvgCycle => 'متوسط الدورة';

  @override
  String get insPeriodSetting => 'مدة الدورة (الإعداد)';

  @override
  String get insAvgPeriod => 'متوسط مدة الدورة';

  @override
  String get insCyclesLogged => 'الدورات المسجّلة';

  @override
  String get insRegularity => 'الانتظام';

  @override
  String insUnitDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'يوم',
      many: 'يومًا',
      few: 'أيام',
      two: 'يوم',
      one: 'يوم',
      zero: 'يوم',
    );
    return '$_temp0';
  }

  @override
  String get insLog2 => 'سجّلي دورتين لتري طول دورتك.';

  @override
  String get insUntilThen => 'حتى ذلك الحين، الأرقام أعلاه مأخوذة من إعداداتك.';

  @override
  String get insTopSymptoms => 'الأعراض الأكثر تسجيلًا';

  @override
  String get insSymptomsEmpty => 'سجّلي أعراضك لبضعة أيام لتري الأنماط.';

  @override
  String get insTopMoods => 'الحالات المزاجية الأكثر تسجيلًا';

  @override
  String get insMoodsEmpty => 'سجّلي مزاجك لبضعة أيام لتري الأنماط.';

  @override
  String insDaySoFar(int day) {
    return 'اليوم $day حتى الآن';
  }

  @override
  String get insYourCycles => 'دوراتك';

  @override
  String get insShowFewer => 'عرض أقل';

  @override
  String get insSeeAll => 'عرض الكل';

  @override
  String get insDashHint =>
      'كل شرطة تمثل يومًا. الشرطات الوردية الداكنة هي أيام الدورة.';

  @override
  String insSemPeriodDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count يوم من الدورة',
      many: '$count يومًا من الدورة',
      few: '$count أيام من الدورة',
      two: 'يومان من الدورة',
      one: 'يوم واحد من الدورة',
      zero: '$count يوم من الدورة',
    );
    return '$_temp0';
  }

  @override
  String get insPeriodLength => 'مدة الدورة';

  @override
  String insPeriodsLast(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'تستمر دورتك $days يوم في المتوسط',
      many: 'تستمر دورتك $days يومًا في المتوسط',
      few: 'تستمر دورتك $days أيام في المتوسط',
      two: 'تستمر دورتك يومين في المتوسط',
      one: 'تستمر دورتك يومًا واحدًا في المتوسط',
      zero: 'تستمر دورتك $days يوم في المتوسط',
    );
    return '$_temp0';
  }

  @override
  String get msgReview => 'راجعي ما سجّلتِه';

  @override
  String get msgReviewSub => 'افتحي المزاج والأعراض التي سجّلتِها اليوم.';

  @override
  String get msgCheckin => 'تسجيلك اليومي';

  @override
  String get msgCheckinSub => 'سجّلي شعورك اليوم.';

  @override
  String get msgCalendar => 'تقويم دورتك';

  @override
  String get msgCalendarSub => 'تصفّحي الأيام السابقة وعدّلي أي تسجيل.';

  @override
  String get msgGuides => 'أدلة ليومك';

  @override
  String get msgGuidesSub => 'اقرئي عن تقويمك والحركة والوجبات.';

  @override
  String get tdAskDefault => 'لماذا تشعرين هكذا اليوم؟ اسألي Petaly';

  @override
  String get tdAskPeriodQ => 'ما الذي يساعدني على الشعور بتحسّن خلال الدورة؟';

  @override
  String get tdLogSymptoms => 'سجّلي أعراضك';

  @override
  String get tdLoggedToday => 'سُجّل اليوم';

  @override
  String get tdSymptomsToExpect => 'أعراض قد تظهر';

  @override
  String get tdChanceTitle => 'احتمال الحمل اليوم';

  @override
  String get tdChanceLow => 'منخفض';

  @override
  String get tdChanceMedium => 'متوسط';

  @override
  String get tdChanceHigh => 'مرتفع';

  @override
  String get tdChanceLowBody =>
      'أنتِ خارج نافذة الخصوبة المقدّرة. الاحتمال أقل، لكنه ليس صفراً أبداً.';

  @override
  String get tdChanceHighBody =>
      'أنتِ داخل نافذة الخصوبة المقدّرة. تعيش الحيوانات المنوية حتى 5 أيام، والبويضة نحو يوم واحد بعد الإباضة.';

  @override
  String get tdStEstimateT => 'مجرد تقدير';

  @override
  String get tdStEstimateB =>
      'تُقدَّر هذه الأيام من تسجيلاتك وقد تكون خاطئة. Petaly ليس وسيلة لمنع الحمل.';

  @override
  String get tdStMen1T => 'خلال الدورة';

  @override
  String get tdStMen1B =>
      'التقلّصات وانخفاض الطاقة وألم أسفل الظهر شائعة في الأيام الأولى، حين يتخلّص الرحم من بطانته.';

  @override
  String get tdStMen2T => 'ما قد يساعد';

  @override
  String get tdStMen2B =>
      'الدفء على البطن، والحركة الخفيفة، وشرب ما يكفي من الماء، وأطعمة غنية بالحديد مثل العدس أو السبانخ.';

  @override
  String get tdStMen3T => 'متى تستشيرين الطبيب';

  @override
  String get tdStMen3B =>
      'إذا امتلأت الفوطة أو السدادة كل ساعة لعدة ساعات، أو شعرتِ بألم شديد أو دوار، فاستشيري طبيباً.';

  @override
  String get tdStFol1T => 'الطاقة تعود';

  @override
  String get tdStFol1B =>
      'يرتفع الإستروجين بعد الدورة. تشعر كثيرات بخفّة أكبر وتركيز أفضل ورغبة في التواصل.';

  @override
  String get tdStFol2T => 'البشرة والمزاج';

  @override
  String get tdStFol2B =>
      'غالباً ما تبدو البشرة أنقى ويكون المزاج أكثر استقراراً في هذه المرحلة.';

  @override
  String get tdStFol3T => 'استفيدي من ذلك';

  @override
  String get tdStFol3B =>
      'وقت مناسب لبدء عادة جديدة أو تمرين أقوى، إن رغبتِ في ذلك.';

  @override
  String get tdStFer1T => 'أيام خصوبتك';

  @override
  String get tdStFer1B =>
      'قد تصبح الإفرازات أكثر شفافية وانزلاقاً، وقد تزداد الرغبة.';

  @override
  String get tdStFer2T => 'علامات صغيرة';

  @override
  String get tdStFer2B =>
      'تشعر بعضهن بانتفاخ خفيف أو حساسية في الثدي أو وخزة قصيرة في جانب واحد أسفل البطن.';

  @override
  String get tdStOvu1T => 'حول الإباضة';

  @override
  String get tdStOvu1B =>
      'تتحرّر بويضة. تشعر بعضهن بوخزة قصيرة في جانب واحد أسفل البطن.';

  @override
  String get tdStOvu2T => 'علامات الجسم';

  @override
  String get tdStOvu2B =>
      'الإفرازات الشفافة المطاطية شائعة، وترتفع حرارة الجسم قليلاً بعدها.';

  @override
  String get tdStLut1T => 'قبل الدورة';

  @override
  String get tdStLut1B =>
      'يرتفع البروجسترون ثم ينخفض الهرمونان معاً. الانتفاخ والرغبة في الأكل وحساسية الثدي وتقلّب المزاج أمور شائعة.';

  @override
  String get tdStLut2T => 'ما قد يساعد';

  @override
  String get tdStLut2B =>
      'الوجبات المنتظمة، والتقليل من الملح والكافيين، والنوم الجيد، والحركة الخفيفة قد تخفّف متلازمة ما قبل الدورة.';

  @override
  String get tdStLut3T => 'متى تستشيرين الطبيب';

  @override
  String get tdStLut3B =>
      'إذا كانت تقلّبات المزاج قوية جداً أو تعيق حياتك اليومية، فتحدّثي مع طبيب. المساعدة متاحة.';

  @override
  String get tdStoryClose => 'إغلاق';

  @override
  String get tdStoryNext => 'التالي';

  @override
  String get tdStoryPrev => 'السابق';

  @override
  String get tdStoryAsk => 'اسألي Petaly عن ذلك';

  @override
  String get tdMyCycles => 'دوراتي';

  @override
  String get tdPrevCycle => 'طول الدورة السابقة';

  @override
  String get tdPrevPeriod => 'مدة الحيض السابق';

  @override
  String get tdNormal => 'طبيعي';

  @override
  String get tdOutside => 'خارج النطاق المعتاد';

  @override
  String get tdRangesNote =>
      'النطاقات المعتادة: الدورة 21–35 يوماً، والحيض 2–7 أيام. للتثقيف فقط، وليس تشخيصاً.';

  @override
  String get tdCyclesEmpty => 'سجّلي دورتين لرؤية طول دورتك هنا.';

  @override
  String get tdLogPast => 'سجّلي دورات سابقة';

  @override
  String tdAskSymptom(String symptom) {
    return '$symptom اليوم؟ اسألي Petaly عن السبب';
  }

  @override
  String tdAskSymptomQ(String symptom) {
    return 'سجّلتُ اليوم: $symptom. ما السبب المحتمل، وما الذي قد يساعد؟';
  }

  @override
  String tdAskPeriod(int day) {
    return 'اليوم $day من دورتك؟ اسألي Petaly عمّا يساعد';
  }

  @override
  String tdStoryOf(int index, int total) {
    return 'القصة $index من $total';
  }

  @override
  String get tdGreetMorning => 'صباح الخير';

  @override
  String get tdGreetAfternoon => 'مساء الخير';

  @override
  String get tdGreetEvening => 'مساء الخير';

  @override
  String tdGreetName(String greeting, String name) {
    return '$greeting، $name';
  }

  @override
  String get tdNoteTitle => 'ملاحظة Petaly';

  @override
  String get tdFeelTitle => 'كيف تشعرين اليوم؟';

  @override
  String get tdFeelSaved => 'تم الحفظ لليوم';

  @override
  String get tdAskWhy => 'اسألي Petaly عن السبب';

  @override
  String get tdAskPill => 'اسألي Petaly أي سؤال';

  @override
  String tdCycleDay(int day) {
    return 'اليوم $day من الدورة';
  }

  @override
  String get tdPhaseTrack => 'مراحل دورتك';

  @override
  String get tdPhPeriod => 'الدورة';

  @override
  String get tdPhFollicular => 'الجريبية';

  @override
  String get tdPhOvulation => 'الإباضة';

  @override
  String get tdPhLuteal => 'الأصفرية';

  @override
  String get ttcFertileTitle => 'نافذة خصوبتك مفتوحة';

  @override
  String get ttcFertileBody =>
      'هذه أفضل أيامك للمحاولة. يمكن لاختبارات الإباضة كشف ارتفاع الهرمون قبل الإباضة بـ24 إلى 36 ساعة.';

  @override
  String get ttcSoonBody =>
      'ابدئي اختبارات الإباضة قبل ذلك بأيام، في الوقت نفسه كل يوم.';

  @override
  String get ttcTestInBody =>
      'تكون الاختبارات أدق ابتداءً من موعد الدورة المتوقع، إلا إذا بدأت الدورة قبله.';

  @override
  String get ttcTestNow => 'يمكنك إجراء اختبار الحمل الآن';

  @override
  String get ttcTestNowBody =>
      'حان موعد دورتك. معظم الاختبارات دقيقة من اليوم، وبول الصباح يعطي أوضح نتيجة.';

  @override
  String get ttcPositiveTitle => 'اختبار حمل إيجابي؟';

  @override
  String get ttcPositiveBody =>
      'مبروك! حتى الخط الباهت يعني الحمل عادة. احجزي موعداً للتأكيد، ودعي Petaly يتابع حملك.';

  @override
  String get ttcSwitch => 'الانتقال إلى وضع الحمل';

  @override
  String get ttcLogOvu => 'سجّلي اختبار إباضة';

  @override
  String get ttcLogPreg => 'سجّلي اختبار حمل';

  @override
  String get ttcStripTitle => 'اقرئي اختبار الإباضة';

  @override
  String get ttcStripHint =>
      'حرّكي المؤشر حتى يشبه خط الاختبار الخط الظاهر على شريطك.';

  @override
  String get ttcControl => 'خط التحكم';

  @override
  String get ttcTestLine => 'خط الاختبار';

  @override
  String get ttcStripNeg => 'أفتح من خط التحكم: سلبي.';

  @override
  String get ttcStripClose =>
      'داكن تقريباً بالقدر نفسه: قد يكون الارتفاع قد بدأ. أعيدي الاختبار لاحقاً اليوم.';

  @override
  String get ttcStripPos =>
      'بالقدر نفسه أو أغمق: إيجابي. الإباضة مرجّحة خلال 24 إلى 36 ساعة.';

  @override
  String get ttcStripDone => 'تم';

  @override
  String get ttcReadStrip => 'اقرئي شريطي';

  @override
  String ttcSoonTitle(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'نافذة الخصوبة بعد $days يوماً',
      few: 'نافذة الخصوبة بعد $days أيام',
      two: 'نافذة الخصوبة بعد يومين',
      one: 'نافذة الخصوبة غداً',
    );
    return '$_temp0';
  }

  @override
  String ttcTestIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'اختبار الحمل بعد $days يوماً',
      few: 'اختبار الحمل بعد $days أيام',
      two: 'اختبار الحمل بعد يومين',
      one: 'اختبار الحمل غداً',
    );
    return '$_temp0';
  }

  @override
  String ttcTests(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count اختبار إباضة في هذه الدورة',
      few: '$count اختبارات إباضة في هذه الدورة',
      two: 'اختبارا إباضة في هذه الدورة',
      one: 'اختبار إباضة واحد في هذه الدورة',
      zero: 'لا اختبار إباضة في هذه الدورة بعد',
    );
    return '$_temp0';
  }

  @override
  String ttcLhPositive(String date) {
    return 'إيجابي في $date. تحدث الإباضة عادة خلال يوم إلى يومين (تقدير).';
  }

  @override
  String get wrTitle => 'تقريرك الأسبوعي';

  @override
  String get wrLockedBody =>
      'كل أسبوع يقرأ Petaly تسجيلاتك ويكتب ملخّصاً شخصياً قصيراً: ما الذي تغيّر، وما الذي برز، ونصيحة للأسبوع القادم.';

  @override
  String get wrCreate => 'اكتبي تقريري';

  @override
  String get wrWriting => 'Petaly تكتب تقريرك…';

  @override
  String get wrNotEnough =>
      'سجّلي يومين على الأقل هذا الأسبوع للحصول على تقريرك.';

  @override
  String get wrUpdate => 'تحديث التقرير';

  @override
  String get wrNote =>
      'كتبه الذكاء الاصطناعي من تسجيلاتك. للتثقيف فقط، وليس نصيحة طبية.';

  @override
  String wrWeekOf(String date) {
    return 'أسبوع $date';
  }

  @override
  String get wgEmpty => 'افتحي Petaly لتسجيل دورتك';

  @override
  String get wgUpdate => 'افتحي Petaly للتحديث';

  @override
  String get wgPeriodToday => 'قد تبدأ الدورة اليوم';

  @override
  String get wgDiscreetToday => 'التالي: اليوم';

  @override
  String get wgEnergy => 'نظّمي يومك حسب طاقتك';

  @override
  String get wgName => 'دورتك اليوم';

  @override
  String get wgDescription =>
      'يوم الدورة والمرحلة والدورة القادمة بنظرة واحدة.';

  @override
  String wgDay(int day) {
    return 'اليوم $day';
  }

  @override
  String wgPeriodIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'الدورة بعد $days يوماً',
      few: 'الدورة بعد $days أيام',
      two: 'الدورة بعد يومين',
      one: 'الدورة بعد يوم',
    );
    return '$_temp0';
  }

  @override
  String wgDiscreetIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'التالي بعد $days يوماً',
      few: 'التالي بعد $days أيام',
      two: 'التالي بعد يومين',
      one: 'التالي بعد يوم',
    );
    return '$_temp0';
  }

  @override
  String wgPeriodDay(int day) {
    return 'الدورة · اليوم $day';
  }

  @override
  String wgLate(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'الدورة متأخرة $days يوماً',
      few: 'الدورة متأخرة $days أيام',
      two: 'الدورة متأخرة يومين',
      one: 'الدورة متأخرة يوماً',
    );
    return '$_temp0';
  }
}
