// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get accTitle => 'Konto & Backup';

  @override
  String get accRowSignedOut => 'Sichere deine Daten';

  @override
  String get accHeroTitle => 'Halte deine Daten sicher';

  @override
  String get accHeroBody =>
      'Petaly funktioniert ohne Konto, und deine Daten bleiben auf diesem Handy. Melde dich an, um ein privates Backup zu behalten und alles auf einem neuen Handy zurückzubekommen.';

  @override
  String get accPrivacy =>
      'Nur dein Konto kann dein Backup lesen, und du kannst es jederzeit löschen.';

  @override
  String get accApple => 'Mit Apple fortfahren';

  @override
  String get accGoogle => 'Mit Google fortfahren';

  @override
  String get accOr => 'oder';

  @override
  String get accEmailHint => 'Deine E-Mail';

  @override
  String get accSendLink => 'Anmeldelink senden';

  @override
  String get accEmailInvalid => 'Gib eine gültige E-Mail-Adresse ein.';

  @override
  String get accSentTitle => 'Schau in dein Postfach';

  @override
  String get accResend => 'Erneut senden';

  @override
  String get accUseOther => 'Andere E-Mail verwenden';

  @override
  String get accBackupTitle => 'Backup';

  @override
  String get accNever => 'Noch nicht gesichert';

  @override
  String get accSaving => 'Wird gesichert…';

  @override
  String get accFailed =>
      'Backup fehlgeschlagen. Prüfe deine Verbindung und versuch es erneut.';

  @override
  String get accAuto => 'Automatisches Backup';

  @override
  String get accAutoHint => 'Ein paar Sekunden nach jeder Änderung.';

  @override
  String get accBackUpNow => 'Jetzt sichern';

  @override
  String get accRestore => 'Aus Backup wiederherstellen';

  @override
  String get accRestoreTitle => 'Backup wiederherstellen?';

  @override
  String get accRestoreBody =>
      'Die Daten auf diesem Handy werden durch das Backup deines Kontos ersetzt.';

  @override
  String get accRestoreConfirm => 'Wiederherstellen';

  @override
  String get accSignOut => 'Abmelden';

  @override
  String get accSignOutHint => 'Deine Daten bleiben auf diesem Handy.';

  @override
  String get accDelete => 'Konto löschen';

  @override
  String get accDeleteTitle => 'Konto löschen?';

  @override
  String get accDeleteBody =>
      'Damit werden dein Konto und sein Backup endgültig gelöscht. Die Daten auf diesem Handy bleiben.';

  @override
  String get accDeleted => 'Dein Konto wurde gelöscht.';

  @override
  String get accSignedOutToast =>
      'Abgemeldet. Deine Daten sind noch auf diesem Handy.';

  @override
  String get accRestored => 'Dein Backup wurde wiederhergestellt.';

  @override
  String get accBackedUp => 'Gesichert.';

  @override
  String get accChoiceTitle => 'Ein Backup wurde gefunden';

  @override
  String get accUseBackup => 'Backup verwenden';

  @override
  String get accKeepPhone => 'Daten dieses Handys behalten';

  @override
  String get accKeepPhoneHint =>
      'Das Backup wird durch die Daten dieses Handys ersetzt.';

  @override
  String get accErrUnavailable =>
      'Konten sind in dieser Version nicht verfügbar.';

  @override
  String get accErrOffline =>
      'Keine Verbindung. Prüfe dein Internet und versuch es erneut.';

  @override
  String get accErrFailed =>
      'Etwas ist schiefgelaufen. Versuch es noch einmal.';

  @override
  String get accCancel => 'Abbrechen';

  @override
  String accSentBody(String email) {
    return 'Wir haben einen Anmeldelink an $email gesendet. Öffne ihn auf diesem Handy, um dich anzumelden. Das kann eine Minute dauern.';
  }

  @override
  String accSignedInAs(String name) {
    return 'Angemeldet als $name';
  }

  @override
  String accLast(String time) {
    return 'Letztes Backup: $time';
  }

  @override
  String accChoiceBody(String date) {
    return 'Dein Konto hat ein Backup vom $date, und auf diesem Handy sind auch Daten. Welche möchtest du behalten?';
  }

  @override
  String get advTitle => 'Tägliche Tipps';

  @override
  String get advSubtitle =>
      'Kurze, klare Texte über deinen Zyklus und deinen Körper.';

  @override
  String get advSearchHint => 'Artikel suchen';

  @override
  String get advClearSearch => 'Suche löschen';

  @override
  String get advAll => 'Alle';

  @override
  String get advSaved => 'Gespeichert';

  @override
  String get advGettingStarted => 'Erste Schritte';

  @override
  String get advSeeAll => 'Alle ansehen';

  @override
  String advSeeAllIn(String section) {
    return 'Alle in $section ansehen';
  }

  @override
  String advFeatured(String category) {
    return 'Empfohlen · $category';
  }

  @override
  String advFeaturedLabel(String title) {
    return 'Empfohlen: $title';
  }

  @override
  String get advRead => 'Lesen';

  @override
  String advReadingTime(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes Min. Lesezeit',
    );
    return '$_temp0';
  }

  @override
  String advReadingTimeLong(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes Minuten Lesezeit',
      one: '1 Minute Lesezeit',
    );
    return '$_temp0';
  }

  @override
  String advArticleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Artikel',
      one: '1 Artikel',
    );
    return '$_temp0';
  }

  @override
  String advNoMatchTitle(String query) {
    return 'Kein Artikel passt zu „$query“.';
  }

  @override
  String get advNoMatchHint =>
      'Versuch ein anderes Wort, zum Beispiel Krämpfe, Schlaf oder Eisprung.';

  @override
  String get advSavedEmptyTitle => 'Noch nichts gespeichert.';

  @override
  String get advSavedEmptyHint =>
      'Tippe oben in einem Artikel auf das Lesezeichen, um ihn hier für später aufzuheben.';

  @override
  String get advSaveArticle => 'Artikel speichern';

  @override
  String get advRemoveSaved => 'Aus Gespeichert entfernen';

  @override
  String get advDoctorTitle => 'Wann du ärztlichen Rat suchen solltest';

  @override
  String get advSources => 'Quellen';

  @override
  String get advEducationNote =>
      'Nur zur Information, keine ärztliche Beratung. Wenn dich etwas beunruhigt, sprich mit einer Ärztin, einem Arzt oder einer Pflegekraft.';

  @override
  String get advKeepReading => 'Weiterlesen';

  @override
  String get advCatCycle => 'Dein Zyklus';

  @override
  String get advCatPeriods => 'Periode';

  @override
  String get advCatSymptoms => 'Symptome & Körper';

  @override
  String get advCatFertility => 'Fruchtbarkeit & Kinderwunsch';

  @override
  String get advCatPregnancy => 'Schwangerschaft: Grundlagen';

  @override
  String get advCatMind => 'Kopf & Stimmung';

  @override
  String get advCatNutrition => 'Ernährung & Bewegung';

  @override
  String get advCatApp => 'Petaly nutzen';

  @override
  String get askTitle => 'Frag Petaly';

  @override
  String get askIntro =>
      'Warum fühlst du dich heute so? Antworten auf Basis deiner eigenen Einträge.';

  @override
  String get askEducation => 'Nur Information, keine medizinische Beratung.';

  @override
  String get askSuggestToday => 'Warum fühle ich mich heute so?';

  @override
  String get askSuggestTired => 'Warum bin ich so müde?';

  @override
  String get askSuggestNormal => 'Was ist in meinem Zyklus normal?';

  @override
  String get askSuggestCravings =>
      'Warum habe ich vor meiner Periode Heißhunger?';

  @override
  String get askHint => 'Frag etwas zu deinem Körper oder Zyklus…';

  @override
  String get askSend => 'Senden';

  @override
  String get askThinking =>
      'Petaly denkt nach… das kann bis zu einer Minute dauern.';

  @override
  String get askConsentTitle => 'Vor deiner ersten Frage';

  @override
  String get askConsentBody =>
      'Für die Antwort sendet Petaly deine Frage und eine Zusammenfassung deiner Einträge (Zyklustag und Phase, Zykluslängen und was du in den letzten 7 Tagen eingetragen hast, etwa Blutung, Symptome, Stimmungen und Gewohnheiten) an einen KI-Dienst von Google. Nie deinen Namen, deine Notizen, Sex oder dein Gewicht. Petaly speichert nichts. Die Antworten dienen nur der Information und sind keine medizinische Beratung.';

  @override
  String get askConsentAgree => 'Einverstanden';

  @override
  String get askConsentNotNow => 'Nicht jetzt';

  @override
  String get askLimit =>
      'Du hast die kostenlosen Fragen für heute genutzt. Komm morgen wieder.';

  @override
  String get askErrNotConfigured =>
      'Der Assistent ist noch nicht bereit. Versuch es später noch einmal.';

  @override
  String get askErrBusy =>
      'Gerade kommen viele Fragen. Versuch es in einer Minute noch einmal.';

  @override
  String get askErrOffline =>
      'Der Assistent ist nicht erreichbar. Prüfe deine Verbindung.';

  @override
  String get askErrFailed =>
      'Etwas ist schiefgelaufen. Versuch es noch einmal.';

  @override
  String get askNewChat => 'Neues Gespräch';

  @override
  String get askNotSaved => 'Dieses Gespräch wird nicht gespeichert.';

  @override
  String askLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Heute noch $count kostenlose Fragen',
      one: 'Heute noch 1 kostenlose Frage',
    );
    return '$_temp0';
  }

  @override
  String get bdEnergy => 'Energie';

  @override
  String get bdSleep => 'Schlaf';

  @override
  String get bdMood => 'Stimmung';

  @override
  String get bdFromLog => 'Aus deinem Eintrag';

  @override
  String get bdEnergyV0 => 'Niedriger';

  @override
  String get bdEnergyV1 => 'Steigend';

  @override
  String get bdEnergyV2 => 'Auf dem Höhepunkt';

  @override
  String get bdEnergyV3 => 'Ruhiger';

  @override
  String get bdSleepV0 => 'Braucht Ruhe';

  @override
  String get bdSleepV1 => 'Erholsam';

  @override
  String get bdSleepV2 => 'Meist ruhig';

  @override
  String get bdSleepV3 => 'Leichter';

  @override
  String get bdMoodV0 => 'Nach innen gekehrt';

  @override
  String get bdMoodV1 => 'Heller';

  @override
  String get bdMoodV2 => 'Gesellig';

  @override
  String get bdMoodV3 => 'Empfindlicher';

  @override
  String get bdEnergyB0 =>
      'Während der Periode sind die Hormone am niedrigsten, viele fühlen sich langsamer. Sanfte Bewegung und eisenreiches Essen können helfen.';

  @override
  String get bdEnergyB1 =>
      'Nach der Periode steigt das Östrogen. Viele haben mehr Energie und Fokus: eine gute Zeit, Neues anzufangen.';

  @override
  String get bdEnergyB2 =>
      'Rund um den Eisprung erreicht das Östrogen seinen Höhepunkt. Viele fühlen sich besonders energiegeladen und gesellig.';

  @override
  String get bdEnergyB3 =>
      'Nach dem Eisprung steigt das Progesteron. Die Energie wird oft ruhiger, besonders in den letzten Tagen vor der Periode.';

  @override
  String get bdSleepB0 =>
      'Krämpfe und Hormonschwankungen können den Schlaf während der Periode stören. Früher ins Bett und etwas Wärme können helfen.';

  @override
  String get bdSleepB1 =>
      'In dieser Phase schlafen viele gut. Eine feste Schlafenszeit hilft, gut auszuruhen.';

  @override
  String get bdSleepB2 =>
      'Rund um den Eisprung ist der Schlaf oft ruhig. Morgenlicht hilft, deinen Rhythmus zu halten.';

  @override
  String get bdSleepB3 =>
      'Progesteron wärmt den Körper etwas, deshalb kann der Schlaf vor der Periode leichter sein. Ein kühleres Zimmer kann helfen.';

  @override
  String get bdMoodB0 =>
      'Während der Periode wünschen sich viele mehr Ruhe. Eine gute Zeit, langsamer zu machen und auf dich zu achten.';

  @override
  String get bdMoodB1 =>
      'Steigendes Östrogen hebt oft Stimmung und Motivation. Achte darauf, was dir diese Woche leichtfällt.';

  @override
  String get bdMoodB2 =>
      'Rund um den Eisprung fühlen sich viele selbstbewusster und geselliger.';

  @override
  String get bdMoodB3 =>
      'Hormonschwankungen können Gefühle vor der Periode verstärken. Das ist häufig und geht vorbei.';

  @override
  String get bdAskEnergy => 'Warum ist meine Energie heute so?';

  @override
  String get bdAskSleep => 'Warum verändert sich mein Schlaf im Zyklus?';

  @override
  String get bdAskMood => 'Warum verändert sich meine Stimmung im Zyklus?';

  @override
  String get cvPredicted => 'Erwartet';

  @override
  String get cvFertile => 'Fruchtbar';

  @override
  String get cvMayStart => 'Möglicher Beginn';

  @override
  String get cvEstimates =>
      'Erwartete Tage, fruchtbares Fenster und Eisprung sind Schätzungen.';

  @override
  String get appName => 'Petaly';

  @override
  String get commonContinue => 'Weiter';

  @override
  String get commonDone => 'Fertig';

  @override
  String get commonCancel => 'Abbrechen';

  @override
  String get commonSave => 'Speichern';

  @override
  String get commonBack => 'Zurück';

  @override
  String get commonClose => 'Schließen';

  @override
  String get commonSkipForNow => 'Vorerst überspringen';

  @override
  String get commonGotIt => 'Verstanden';

  @override
  String get commonTryAgain => 'Versuch es noch einmal.';

  @override
  String get commonToday => 'Heute';

  @override
  String get settingsLanguage => 'Sprache';

  @override
  String get settingsLanguageSystem => 'Sprache des Telefons';

  @override
  String get settingsLanguageSheetTitle => 'Wähle deine Sprache';

  @override
  String settingsLanguageSystemHint(String language) {
    return 'Folgt deinem Telefon: $language';
  }

  @override
  String get logPrevDay => 'Vorheriger Tag';

  @override
  String get logNextDay => 'Nächster Tag';

  @override
  String logCycleDay(int day) {
    return 'Zyklustag $day';
  }

  @override
  String get logSearchHint => 'Symptome, Stimmung, Tests suchen…';

  @override
  String get logSearchClear => 'Suche löschen';

  @override
  String logNoMatch(String query) {
    return 'Nichts passt zu „$query“. Versuch ein anderes Wort.';
  }

  @override
  String get logCategories => 'Kategorien';

  @override
  String get logEdit => 'Bearbeiten';

  @override
  String get logEditCategories => 'Kategorien bearbeiten';

  @override
  String get logSaveDay => 'Tag speichern';

  @override
  String get logSavedToday => 'Für heute gespeichert.';

  @override
  String logSavedOn(String date) {
    return 'Gespeichert: $date.';
  }

  @override
  String get logSaveDayError =>
      'Dieser Tag konnte nicht gespeichert werden. Versuch es noch einmal.';

  @override
  String get logSaveStorageError =>
      'Speichern fehlgeschlagen. Vielleicht ist dein Speicher voll. Gib etwas Platz frei und versuch es noch einmal.';

  @override
  String get logCatPeriod => 'Periode';

  @override
  String get logCatMood => 'Stimmung';

  @override
  String get logCatSymptoms => 'Symptome';

  @override
  String get logCatDischarge => 'Ausfluss';

  @override
  String get logCatSex => 'Sex und Libido';

  @override
  String get logCatActivity => 'Bewegung';

  @override
  String get logCatTests => 'Tests';

  @override
  String get logCatPills => 'Tabletten';

  @override
  String get logCatWater => 'Wasser';

  @override
  String get logCatWeight => 'Gewicht';

  @override
  String get logCatTemperature => 'Basaltemperatur';

  @override
  String get logCatNotes => 'Notizen';

  @override
  String get logKwPeriod => 'Blutung Beginn';

  @override
  String get logKwWater => 'trinken Gläser';

  @override
  String get logKwWeight => 'kg lb';

  @override
  String get logKwTemperature => 'Körpertemperatur Temperatur';

  @override
  String get logKwTests => 'Eisprung Schwangerschaft Test';

  @override
  String get logKwPills => 'Pille hinzufügen Verhütung';

  @override
  String get logPeriodStarted => 'Periode hat an diesem Tag begonnen';

  @override
  String get logOvulationTest => 'Ergebnis Ovulationstest';

  @override
  String get logPregnancyTest => 'Ergebnis Schwangerschaftstest';

  @override
  String get logWaterServing => '1 Glas = 250 ml';

  @override
  String get logWaterLess => 'Ein Glas weniger';

  @override
  String get logWaterMore => 'Ein Glas mehr';

  @override
  String logWaterGoal(int goal) {
    String _temp0 = intl.Intl.pluralLogic(
      goal,
      locale: localeName,
      other: '/ $goal Gläser',
      one: '/ 1 Glas',
    );
    return '$_temp0';
  }

  @override
  String logWaterValue(int count, int goal) {
    String _temp0 = intl.Intl.pluralLogic(
      goal,
      locale: localeName,
      other: '$count von $goal Gläsern',
      one: '$count von 1 Glas',
    );
    return '$_temp0';
  }

  @override
  String get logWeightPrompt => 'Gewicht eintragen';

  @override
  String get logWeightPicker => 'Dein Gewicht';

  @override
  String get logTempPrompt => 'Temperatur eintragen';

  @override
  String get logClearWeight => 'Gewicht löschen';

  @override
  String get logEditWeight => 'Gewicht bearbeiten';

  @override
  String get logClearTemp => 'Basaltemperatur löschen';

  @override
  String get logEditTemp => 'Basaltemperatur bearbeiten';

  @override
  String get logUnitKg => 'kg';

  @override
  String get logUnitLb => 'lb';

  @override
  String get logBirthControl => 'Antibabypille';

  @override
  String get logOtherPills => 'Andere Tabletten';

  @override
  String get logAddPill => 'Tablette hinzufügen';

  @override
  String get logEditPills => 'Tabletten bearbeiten';

  @override
  String get logNotesHintToday => 'Sonst noch etwas zu heute?';

  @override
  String get logNotesHintDay => 'Sonst noch etwas zu diesem Tag?';

  @override
  String get logLayoutHint =>
      'Zum Sortieren ziehen. Schalte aus, was du nicht erfasst.';

  @override
  String logReorder(String category) {
    return '$category verschieben';
  }

  @override
  String get logAlwaysOn => 'Immer an';

  @override
  String logShowCategory(String category) {
    return '$category anzeigen';
  }

  @override
  String get logResetDefault => 'Standard wiederherstellen';

  @override
  String get logPillsHint =>
      'Vitamine, Eisen, Schmerzmittel… Füge hinzu, was du nimmst, und hake es im Tageseintrag ab.';

  @override
  String get logPillName => 'Name der Tablette';

  @override
  String get logPillDuplicate => 'Diese Tablette ist schon in deiner Liste.';

  @override
  String get logNoPills => 'Noch keine Tabletten.';

  @override
  String logRemovePill(String pill) {
    return '$pill entfernen';
  }

  @override
  String get remPatterns => 'Symptom-Hinweis';

  @override
  String get remPatternsHint =>
      'Am Morgen, an dem ein häufiges Symptom zurückkommen könnte (aus deinen Mustern).';

  @override
  String get notifPatternBody =>
      'Du trägst es oft an diesem Punkt deines Zyklus ein. Plane heute etwas Sanftes für dich.';

  @override
  String get ciGood => '😊 Gut';

  @override
  String get ciOkay => '😐 Okay';

  @override
  String get ciLow => '😔 Gedrückt';

  @override
  String notifPatternTitle(String symptom) {
    return '$symptom könnte heute zurückkommen';
  }

  @override
  String get hlRowHint => 'Schlaf, Schritte und Gewicht';

  @override
  String get hlIntro =>
      'Verbinde dich, um Schlaf und Schritte neben deinem Zyklus zu sehen und dein Gewicht automatisch einzutragen. Petaly liest diese Daten nur. Sie bleiben auf deinem Handy, außer du schaltest das Backup in deinem Konto ein.';

  @override
  String get hlConnect => 'Verbinden';

  @override
  String get hlConnected => 'Verbunden';

  @override
  String get hlDisconnect => 'Trennen';

  @override
  String get hlRevokeNote =>
      'Um den Zugriff ganz zu entziehen, öffne die Health-Einstellungen deines Handys.';

  @override
  String get hlDenied =>
      'Der Zugriff wurde nicht erlaubt. Du kannst ihn in den Health-Einstellungen erlauben.';

  @override
  String get hlUnavailable =>
      'Gesundheitsdaten sind auf diesem Handy nicht verfügbar. Installiere unter Android Health Connect.';

  @override
  String get hlCardTitle => 'Aus deinen Gesundheitsdaten';

  @override
  String get hlNoData => 'Heute noch kein Schlaf und keine Schritte erfasst.';

  @override
  String hlSleep(int hours, int minutes) {
    return '$hours Std. $minutes Min. Schlaf';
  }

  @override
  String hlSteps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Schritte',
      one: '1 Schritt',
    );
    return '$_temp0';
  }

  @override
  String hlWeightsAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Gewichte eingetragen',
      one: '1 Gewicht eingetragen',
    );
    return '$_temp0';
  }

  @override
  String get ins2AvgCycle => 'Durchschnittliche Zykluslänge';

  @override
  String get ins2AvgPeriod => 'Durchschnittliche Periodenlänge';

  @override
  String get ins2Variation => 'Schwankung der Zykluslänge';

  @override
  String get ins2Regular => 'Regelmäßig';

  @override
  String get ins2Irregular => 'Unregelmäßig';

  @override
  String get ins2NeedMore => 'Braucht 3 Zyklen';

  @override
  String get ins2InfoCycle =>
      'Ein Zyklus reicht vom ersten Tag der Periode bis zum Tag vor der nächsten. Bei Erwachsenen sind 21 bis 35 Tage üblich, mit kleinen Schwankungen von Monat zu Monat.';

  @override
  String get ins2InfoPeriod =>
      'Die Blutung dauert meist 2 bis 7 Tage. Perioden über 7 Tage oder sehr starke Blutungen solltest du ärztlich ansprechen.';

  @override
  String get ins2InfoVariation =>
      'Der Unterschied zwischen deinem längsten und kürzesten Zyklus der letzten Zeit. Bis zu 7 Tage gelten als regelmäßig. Stress, Reisen, Krankheit oder Gewichtsänderungen können ihn verändern.';

  @override
  String get ins2GotIt => 'Verstanden';

  @override
  String get ins2Trends => 'Zyklusverlauf';

  @override
  String get ins2TrendEmpty =>
      'Trage 2 Perioden ein, um zu sehen, wie sich deine Zykluslänge verändert.';

  @override
  String get ins2Band => 'Üblicher Bereich (21–35 Tage)';

  @override
  String get ins2LegOvulation => 'Eisprung';

  @override
  String get ins2Last3 => 'Letzte 3';

  @override
  String get ins2All => 'Alle';

  @override
  String get ins2History => 'Zyklusverlauf im Detail';

  @override
  String get ins2Report => 'Bericht für die Ärztin oder den Arzt';

  @override
  String get ins2ReportBody =>
      'Eine klare Übersicht deiner Zyklen und Symptome für deinen nächsten Termin.';

  @override
  String get ins2ReportCta => 'Bericht erstellen';

  @override
  String get ins2AskTitle => 'Fragen zu deinem Zyklus?';

  @override
  String get ins2AskBody =>
      'Petaly erklärt deine eigenen Muster in einfachen Worten.';

  @override
  String get repPreview => 'Berichtsvorschau';

  @override
  String get repShare => 'PDF teilen';

  @override
  String get repTitle => 'Zyklusbericht';

  @override
  String get repSummary => 'Übersicht';

  @override
  String get repCycles => 'Zyklen';

  @override
  String get repColStart => 'Beginn';

  @override
  String get repColCycle => 'Zyklus';

  @override
  String get repColPeriod => 'Periode';

  @override
  String get repInProgress => 'läuft';

  @override
  String get repSymptoms => 'Häufigste Symptome';

  @override
  String get repMoods => 'Häufigste Stimmungen';

  @override
  String get repNone => 'Noch nichts eingetragen.';

  @override
  String get repDisclaimer =>
      'Mit Petaly aus den eigenen Einträgen der Nutzerin erstellt. Vorhersagen sind Schätzungen. Dieser Bericht ist keine Diagnose.';

  @override
  String get repNoData =>
      'Trage mindestens eine Periode ein, um einen Bericht zu erstellen.';

  @override
  String get repError =>
      'Der Bericht konnte nicht erstellt werden. Versuch es noch einmal.';

  @override
  String ins2Based(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Basierend auf $count eingetragenen Zyklen',
      one: 'Basierend auf 1 eingetragenen Zyklus',
      zero: 'Trage deine Perioden ein, um Auswertungen zu sehen',
    );
    return '$_temp0';
  }

  @override
  String ins2VarDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days Tage',
      one: '1 Tag',
      zero: 'Keine Schwankung',
    );
    return '$_temp0';
  }

  @override
  String ins2TrendAllIn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Deine letzten $count vollständigen Zyklen lagen im üblichen Bereich.',
      one: 'Dein letzter vollständiger Zyklus lag im üblichen Bereich.',
    );
    return '$_temp0';
  }

  @override
  String ins2TrendSomeOut(int out, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      out,
      locale: localeName,
      other:
          '$out deiner letzten $total Zyklen lagen außerhalb des üblichen Bereichs. Wenn es sich wiederholt, sprich mit einer Ärztin oder einem Arzt.',
      one:
          '1 deiner letzten $total Zyklen lag außerhalb des üblichen Bereichs. Das kommt vor; wenn es sich wiederholt, sprich mit einer Ärztin oder einem Arzt.',
    );
    return '$_temp0';
  }

  @override
  String repCoverage(String from, String to) {
    return 'Zeitraum: $from – $to';
  }

  @override
  String repCreated(String date) {
    return 'Erstellt am $date';
  }

  @override
  String repFor(String name) {
    return 'Für $name';
  }

  @override
  String repTimesDays(int count, int from, int to) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count-mal · Zyklustage $from–$to',
      one: '1-mal · Zyklustag $from',
    );
    return '$_temp0';
  }

  @override
  String get insCycleSetting => 'Zykluslänge (Einstellung)';

  @override
  String get iv3Typical => 'Dein typischer Zyklus';

  @override
  String get iv3Cycle => 'Zyklus';

  @override
  String get iv3Period => 'Periode';

  @override
  String get iv3Variation => 'Schwankung';

  @override
  String get iv3Glance => 'Dein Zyklus auf einen Blick';

  @override
  String get iv3GlanceNote =>
      'Nach deinem durchschnittlichen Zyklus. Fruchtbare Tage und Eisprung sind Schätzungen.';

  @override
  String get iv3ByPhase => 'Wie du dich im Zyklus fühlst';

  @override
  String get iv3ByPhaseSub =>
      'Deine häufigste Stimmung und dein häufigstes Symptom in jeder Phase, aus deinen eigenen Einträgen.';

  @override
  String get iv3ByPhaseEmpty =>
      'Trage an ein paar Tagen jeder Phase Stimmung oder Symptome ein, um hier dein eigenes Muster zu sehen.';

  @override
  String get iv3NothingYet => 'Noch nichts eingetragen';

  @override
  String get iv3AskPattern => 'Petaly nach meinem Muster fragen';

  @override
  String get iv3AskPatternQ =>
      'Warum fühle ich mich in jeder Zyklusphase anders?';

  @override
  String get iv3MostLogged => 'Am häufigsten eingetragen';

  @override
  String get iv3Symptoms => 'Symptome';

  @override
  String get iv3Moods => 'Stimmungen';

  @override
  String get iv3More => 'Mehr entdecken';

  @override
  String get iv3TodayPin => 'Heute';

  @override
  String iv3DaysUnit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tage',
      one: 'Tag',
    );
    return '$_temp0';
  }

  @override
  String get iv4Unlock => 'Mit Premium ansehen';

  @override
  String get iv4MoodTitle => 'Deine Stimmung im Verlauf';

  @override
  String get iv4Last30 => 'Letzte 30 Tage';

  @override
  String get iv4MoodEmpty =>
      'Trage an ein paar Tagen deine Stimmung ein, um hier deine Kurve zu sehen.';

  @override
  String get iv4FeelTitle => 'Wann sich deine Gefühle zeigen';

  @override
  String get iv4FeelSub =>
      'Wie oft du jedes an jedem Zyklustag eingetragen hast.';

  @override
  String get iv4Often => 'Oft';

  @override
  String get iv4Rarely => 'Selten';

  @override
  String get iv4FeelEmpty =>
      'Trage einen Zyklus lang Stimmungen oder Symptome ein, um dieses Diagramm zu sehen.';

  @override
  String get iv4TimeTitle => 'Deine Symptome, Zyklus für Zyklus';

  @override
  String get iv4TimeSub =>
      'Jeder Strich ist ein Tag, an dem du es eingetragen hast, über deine letzten Zyklen.';

  @override
  String get iv4TimeEmpty =>
      'Trage einen Zyklus lang Symptome ein, um dieses Diagramm zu sehen.';

  @override
  String get iv4CycleDay => 'Zyklustag';

  @override
  String get iv4Now => 'Jetzt';

  @override
  String iv4Logs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Mal',
      one: '1 Mal',
    );
    return '$_temp0';
  }

  @override
  String get lblMoodCalm => 'Ruhig';

  @override
  String get lblMoodHappy => 'Glücklich';

  @override
  String get lblMoodEnergetic => 'Energiegeladen';

  @override
  String get lblMoodLow => 'Niedergeschlagen';

  @override
  String get lblMoodIrritable => 'Gereizt';

  @override
  String get lblMoodAnxious => 'Ängstlich';

  @override
  String get lblMoodSensitive => 'Empfindlich';

  @override
  String get lblMoodSwings => 'Stimmungsschwankungen';

  @override
  String get lblSymNone => 'Alles in Ordnung';

  @override
  String get lblSymCramps => 'Krämpfe';

  @override
  String get lblSymHeadache => 'Kopfschmerzen';

  @override
  String get lblSymBloating => 'Blähungen';

  @override
  String get lblSymFatigue => 'Müdigkeit';

  @override
  String get lblSymAcne => 'Akne';

  @override
  String get lblSymBackPain => 'Rückenschmerzen';

  @override
  String get lblSymNausea => 'Übelkeit';

  @override
  String get lblSymCravings => 'Heißhunger';

  @override
  String get lblSymTenderBreasts => 'Empfindliche Brüste';

  @override
  String get lblSymAbdominalPain => 'Bauchschmerzen';

  @override
  String get lblSymInsomnia => 'Schlaflosigkeit';

  @override
  String get lblSymDizziness => 'Schwindel';

  @override
  String get lblSymDiarrhea => 'Durchfall';

  @override
  String get lblSymConstipation => 'Verstopfung';

  @override
  String get lblSymJointPain => 'Gelenkschmerzen';

  @override
  String get lblFlowNone => 'Keine';

  @override
  String get lblFlowLight => 'Leicht';

  @override
  String get lblFlowMedium => 'Mittel';

  @override
  String get lblFlowHeavy => 'Stark';

  @override
  String get lblDisNone => 'Kein Ausfluss';

  @override
  String get lblDisCreamy => 'Cremig';

  @override
  String get lblDisWatery => 'Wässrig';

  @override
  String get lblDisSticky => 'Klebrig';

  @override
  String get lblDisEggWhite => 'Eiweißartig';

  @override
  String get lblDisSpotting => 'Schmierblutung';

  @override
  String get lblDisUnusual => 'Ungewöhnlich';

  @override
  String get lblSexNone => 'Kein Sex';

  @override
  String get lblSexProtected => 'Geschützter Sex';

  @override
  String get lblSexUnprotected => 'Ungeschützter Sex';

  @override
  String get lblSexMasturbation => 'Selbstbefriedigung';

  @override
  String get lblSexHighDrive => 'Hohe Libido';

  @override
  String get lblSexNeutralDrive => 'Normale Libido';

  @override
  String get lblSexLowDrive => 'Niedrige Libido';

  @override
  String get lblActNone => 'Kein Sport';

  @override
  String get lblActWalking => 'Gehen';

  @override
  String get lblActYoga => 'Yoga';

  @override
  String get lblActGym => 'Fitnessstudio';

  @override
  String get lblActRunning => 'Laufen';

  @override
  String get lblActCycling => 'Radfahren';

  @override
  String get lblActSwimming => 'Schwimmen';

  @override
  String get lblActDancing => 'Tanzen';

  @override
  String get lblActTeamSports => 'Mannschaftssport';

  @override
  String get lblPillOnTime => 'Pünktlich genommen';

  @override
  String get lblPillLate => 'Zu spät genommen';

  @override
  String get lblPillMissed => 'Vergessen';

  @override
  String get lblTestPositive => 'Positiv';

  @override
  String get lblTestNegative => 'Negativ';

  @override
  String get lblTestUnclear => 'Unklar';

  @override
  String get lblTestFaintLine => 'Schwache Linie';

  @override
  String get lblGoalTrack => 'Meinen Zyklus verfolgen';

  @override
  String get lblGoalBody => 'Meine Energie verstehen';

  @override
  String get lblGoalTrying => 'Kinderwunsch';

  @override
  String get lblGoalPregnancy => 'Meine Schwangerschaft begleiten';

  @override
  String get lblHealthTrack => 'Meinen Zyklus verfolgen';

  @override
  String get lblHealthSymptoms => 'Meine Symptome verstehen';

  @override
  String get lblHealthLearn => 'Mehr über meine Gesundheit';

  @override
  String get lblHealthPregnancy => 'Schwangerschaft planen';

  @override
  String get lblFocusCycle => 'Zyklus-Tracking';

  @override
  String get lblFocusSymptoms => 'Symptom-Einblicke';

  @override
  String get lblFocusPregnancy => 'Meine Schwangerschaft';

  @override
  String get lblPatternRegular => 'Regelmäßig';

  @override
  String get lblPatternIrregular => 'Unregelmäßig';

  @override
  String get lblPatternNone => 'Gerade keine Periode';

  @override
  String get logCatOther => 'Sonstiges';

  @override
  String get lblOthStress => 'Stress';

  @override
  String get lblOthTravel => 'Reise';

  @override
  String get lblOthMeditation => 'Meditation';

  @override
  String get lblOthJournaling => 'Tagebuch';

  @override
  String get lblOthPelvic => 'Beckenbodentraining';

  @override
  String get lblOthBreathing => 'Atemübungen';

  @override
  String get lblOthIllness => 'Krankheit oder Verletzung';

  @override
  String get lblOthAlcohol => 'Alkohol';

  @override
  String get lblOthPoorSleep => 'Schlecht geschlafen';

  @override
  String get logKwOther => 'Gewohnheiten Lebensstil';

  @override
  String get logViewChart => 'Diagramm ansehen';

  @override
  String get chartLast90 => 'Letzte 90 Tage';

  @override
  String get chartEmpty =>
      'Trage mindestens 2 Tage ein, um dein Diagramm zu sehen.';

  @override
  String get chartTempNote =>
      'Nach dem Eisprung steigt die Temperatur oft um etwa 0,2–0,5 °C und bleibt bis zur nächsten Periode erhöht. Miss jeden Morgen zur gleichen Zeit, vor dem Aufstehen. Das ist keine Verhütungsmethode.';

  @override
  String get chartWeightNote =>
      'Das Gewicht kann vor und während der Periode etwas steigen, meist durch Wasser. Achte auf den Verlauf, nicht auf einen Tag.';

  @override
  String get chartPeriodBand => 'Periodentage';

  @override
  String get patTitle => 'Meine Symptommuster';

  @override
  String get patCurrent => 'Aktuell';

  @override
  String get patLegPeriod => 'Periode';

  @override
  String get patLegFertile => 'Fruchtbare Tage';

  @override
  String get patLegLogged => 'Eingetragen';

  @override
  String get patAsk => 'Petaly dazu fragen';

  @override
  String get patEmptyTitle => 'Trage deine Symptome ein, um:';

  @override
  String get patEmpty1 => 'sie über deine Zyklen hinweg zu sehen';

  @override
  String get patEmpty2 => 'zu erkennen, wann sie wiederkommen';

  @override
  String get patEmpty3 => 'sie mit Petaly zu verstehen';

  @override
  String patPeriod(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other:
          'Während deiner Periode eingetragen, in $count deiner letzten $total Zyklen.',
    );
    return '$_temp0';
  }

  @override
  String patAfter(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other:
          'In den Tagen nach deiner Periode eingetragen, in $count deiner letzten $total Zyklen.',
    );
    return '$_temp0';
  }

  @override
  String patFertile(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other:
          'Rund um dein fruchtbares Fenster eingetragen, in $count deiner letzten $total Zyklen.',
    );
    return '$_temp0';
  }

  @override
  String patBefore(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other:
          'Zwischen fruchtbarem Fenster und nächster Periode eingetragen, in $count deiner letzten $total Zyklen.',
    );
    return '$_temp0';
  }

  @override
  String patNotYet(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Bisher $count-mal eingetragen. Trage es in 2 Zyklen ein, um ein Muster zu sehen.',
      one: 'Bisher 1-mal eingetragen. Trage es in 2 Zyklen ein, um ein Muster zu sehen.',
    );
    return '$_temp0';
  }

  @override
  String patQuestion(String symptom) {
    return 'Ich trage „$symptom“ oft zur gleichen Zeit im Zyklus ein. Woran kann das liegen und was hilft?';
  }

  @override
  String patPage(int index, int total) {
    return '$index von $total';
  }

  @override
  String get msgFromLuma => 'Von Petaly';

  @override
  String get msgEmpty =>
      'Petaly schreibt dir hier im Laufe deines Zyklus und wenn du Symptome einträgst.';

  @override
  String get msgToday => 'Heute';

  @override
  String get msgYesterday => 'Gestern';

  @override
  String get msgUnread => 'Ungelesen';

  @override
  String get msgThPeriod => 'Deine Periode ist da';

  @override
  String get msgThFollicular => 'Die Energie kommt zurück';

  @override
  String get msgThFertile => 'Dein fruchtbares Fenster';

  @override
  String get msgThOvulation => 'Zeit für den Eisprung';

  @override
  String get msgThLuteal => 'Deine Lutealphase';

  @override
  String get msgSymAsk => 'Wie stark ist es heute?';

  @override
  String get msgMild => 'Leicht';

  @override
  String get msgStrong => 'Stark';

  @override
  String get msgSevere => 'Sehr stark';

  @override
  String get msgRespMild => 'Gut, dass es leicht ist. Das hilft oft:';

  @override
  String get msgRespStrong =>
      'Tut mir leid, dass es heute stark ist. Ruh dich aus, wenn du kannst. In der Apotheke berät man dich zu passenden Schmerzmitteln. Das hilft oft auch:';

  @override
  String get msgRespSevere =>
      'Wenn es sehr stark, plötzlich oder anders als sonst ist, wende dich an eine Ärztin oder einen Arzt. Hol dir sofort Hilfe bei starken Schmerzen mit Fieber, Ohnmacht oder sehr starker Blutung.';

  @override
  String get msgSymPreview =>
      'Eine kurze Nachfrage und ein paar Dinge, die helfen können.';

  @override
  String get msgAskMore => 'Petaly mehr fragen';

  @override
  String get msgThanks => 'Danke';

  @override
  String get msgTyping => 'Petaly schreibt…';

  @override
  String get msgTipCramps =>
      'Wärme auf dem Unterbauch, sanftes Dehnen oder ein kurzer Spaziergang können Krämpfe lindern.';

  @override
  String get msgTipHeadache =>
      'Trink Wasser, ruh dich in einem ruhigen, abgedunkelten Raum aus und halte Mahlzeiten und Schlaf regelmäßig.';

  @override
  String get msgTipBloating =>
      'Weniger Salz, kleine Mahlzeiten, viel Wasser und ein ruhiger Spaziergang helfen oft gegen Blähungen.';

  @override
  String get msgTipFatigue =>
      'Geh etwas früher schlafen, iss eisenreiche Lebensmittel wie Linsen oder Spinat und tank Tageslicht.';

  @override
  String get msgTipAcne =>
      'Wasch dich sanft zweimal täglich, drück nichts aus und nimm nicht komedogene Produkte.';

  @override
  String get msgTipBackPain =>
      'Wärme, sanftes Dehnen und häufige Positionswechsel können Rückenschmerzen lindern.';

  @override
  String get msgTipNausea =>
      'Kleine, häufige Mahlzeiten, Ingwer und frische Luft können helfen. Hol dir Hilfe, wenn du keine Flüssigkeit bei dir behältst.';

  @override
  String get msgTipCravings =>
      'Regelmäßige Mahlzeiten mit Eiweiß und Ballaststoffen halten die Energie stabiler; eine kleine Leckerei ist auch okay.';

  @override
  String msgSymTitle(String symptom) {
    return '$symptom: kurze Nachfrage';
  }

  @override
  String msgSymIntro(String symptom) {
    return 'Hallo! Du hast $symptom eingetragen. Schauen wir es uns gemeinsam an.';
  }

  @override
  String get ncTitle => 'Mitteilungen';

  @override
  String get ncNew => 'Neu';

  @override
  String get ncEarlier => 'Früher';

  @override
  String get ncUpcoming => 'Demnächst';

  @override
  String get ncEmpty => 'Du bist auf dem neuesten Stand.';

  @override
  String get ncReminderSettings => 'Erinnerungseinstellungen';

  @override
  String get ncNoUpcoming =>
      'Schalte Erinnerungen ein, um Check-ins und Zyklushinweise zu planen.';

  @override
  String ncNextPeriod(String date) {
    return 'Nächste Periode (Schätzung): $date';
  }

  @override
  String ncNextFertile(String date) {
    return 'Fruchtbares Fenster ab $date (Schätzung)';
  }

  @override
  String ncDailyAt(String time) {
    return 'Tägliche Check-in-Erinnerung um $time';
  }

  @override
  String ncPillAt(String time) {
    return 'Pillenerinnerung um $time';
  }

  @override
  String ncBellNew(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mitteilungen, $count neu',
      one: 'Mitteilungen, 1 neu',
      zero: 'Mitteilungen',
    );
    return '$_temp0';
  }

  @override
  String get onbGetStarted => 'Los geht’s';

  @override
  String get onbIAgree => 'Ich stimme zu';

  @override
  String get onbGoToDashboard => 'Zu meiner Übersicht';

  @override
  String get onbSkipDontRemember => 'Ich weiß es nicht mehr';

  @override
  String get onbSkipNotSure => 'Ich bin mir nicht sicher';

  @override
  String get onbSkipFeelGood => 'Mir geht’s heute gut';

  @override
  String get onbSaveError =>
      'Deine Antworten konnten nicht gespeichert werden. Versuch es noch einmal.';

  @override
  String get onbWelcomeTagline => 'Kenne deinen Körper.\nLiebe deinen Weg.';

  @override
  String get onbWelcomeSubtitle =>
      'Verfolge deinen Zyklus, verstehe\ndeine Gesundheit, fühl dich wohl.';

  @override
  String get onbPrivacyTitle => 'Dein Körper.\nDeine Daten.';

  @override
  String get onbPrivacySubtitle => 'Petaly ist von Grund auf privat.';

  @override
  String get onbPrivacyFactPhone =>
      'Deine Einträge werden auf diesem Telefon gespeichert.';

  @override
  String get onbPrivacyFactShare =>
      'Nichts wird geteilt, außer du fragst den Assistenten – und wir fragen dich vorher.';

  @override
  String get onbPrivacyFactDelete =>
      'Lösche jederzeit alles in den Einstellungen.';

  @override
  String get onbPrivacyData =>
      'Ich stimme zu, dass Petaly meine Gesundheitsdaten (Periode, Symptome und Notizen) verarbeitet, damit die App für mich funktioniert.';

  @override
  String get onbPrivacyEstimates =>
      'Ich verstehe, dass Vorhersagen Schätzungen sind – keine medizinische Beratung und keine Verhütungsmethode.';

  @override
  String get onbAcceptAll => 'Allem zustimmen';

  @override
  String get onbNameTitle => 'Wie sollen wir\ndich nennen?';

  @override
  String get onbNameSubtitle => 'Optional. Dein Name bleibt in der App.';

  @override
  String get onbNameHint => 'Vorname oder Spitzname';

  @override
  String onbGreet(String name) {
    return 'Schön, dich kennenzulernen,\n$name!';
  }

  @override
  String get onbFocusTitle => 'Worauf möchtest du\ndich konzentrieren?';

  @override
  String get onbFocusSubtitle => 'Du kannst das später jederzeit ändern.';

  @override
  String get onbFocusCycle => 'Zyklus\nverfolgen';

  @override
  String get onbFocusSymptoms => 'Symptome\nverstehen';

  @override
  String get onbFocusPregnancy => 'Schwanger-\nschaft';

  @override
  String get onbGoalsTitle => 'Was sind deine\nGesundheitsziele?';

  @override
  String get onbGoalsSubtitle => 'Wähle, was dir wichtig ist.';

  @override
  String get onbGoalTrack => 'Meinen Zyklus\nverfolgen';

  @override
  String get onbGoalSymptoms => 'Meine Symptome\nverstehen';

  @override
  String get onbGoalLearn => 'Mehr über meine\nGesundheit lernen';

  @override
  String get onbGoalPregnancy => 'Schwangerschaft\nplanen';

  @override
  String get onbFeelingTitle => 'Wie geht es dir mit\ndem Kinderwunsch?';

  @override
  String get onbFeelingSubtitle =>
      'Jede Antwort ist okay. Sie hilft uns, den richtigen Ton zu finden.';

  @override
  String get onbFeelingExcited => 'Voller Vorfreude';

  @override
  String get onbFeelingExcitedDetail =>
      'Wie schön. Wir zeigen dir Schätzungen für dein fruchtbares Fenster und erklären dir jede Phase.';

  @override
  String get onbFeelingUnsure => 'Etwas unsicher';

  @override
  String get onbFeelingUnsureDetail =>
      'Das geht vielen so. Wir halten alles einfach und erklären dir, was jeder Tag deines Zyklus bedeutet.';

  @override
  String get onbFeelingWorried => 'Besorgt oder gestresst';

  @override
  String get onbFeelingWorriedDetail =>
      'Du bist nicht allein. Stress ist beim Kinderwunsch häufig. Petaly setzt auf ruhige, klare Informationen.';

  @override
  String get onbFeelingMixed => 'Gemischte Gefühle';

  @override
  String get onbFeelingMixedDetail =>
      'Alles davon ist okay. Du kannst täglich eintragen, wie du dich fühlst, und sehen, wie es sich mit deinem Zyklus verändert.';

  @override
  String get onbTimingTitle => 'Wann möchtest du\nschwanger werden?';

  @override
  String get onbTimingAsap => 'So bald wie möglich';

  @override
  String get onbTimingNoRush => 'Keine Eile, ich informiere mich';

  @override
  String get onbDurationTitle => 'Wie lange versuchst\ndu es schon?';

  @override
  String get onbDurationStarting => 'Gerade erst angefangen';

  @override
  String get onbDurationUnder3 => 'Weniger als 3 Monate';

  @override
  String get onbDuration3to6 => '3 bis 6 Monate';

  @override
  String get onbDuration6to12 => '6 bis 12 Monate';

  @override
  String get onbDurationOverYear => 'Mehr als ein Jahr';

  @override
  String get onbDueTitle => 'Wann ist dein\nGeburtstermin?';

  @override
  String get onbDueSubtitle =>
      'Der Termin, den du von deiner\nÄrztin oder Hebamme hast.';

  @override
  String get onbDuePlaceholder => 'Geburtstermin wählen';

  @override
  String get onbDueSheetTitle => 'Dein Geburtstermin';

  @override
  String get onbRegularTitle => 'Ist dein Zyklus\nregelmäßig?';

  @override
  String get onbRegularSubtitle =>
      'Davon hängt ab, wie sehr wir\nden Schätzungen vertrauen.';

  @override
  String get onbRegularRegularHint => 'Ungefähr jedes Mal gleich lang';

  @override
  String get onbRegularRegularDetail =>
      'Super. Wir können deine nächste Periode aus deiner Zykluslänge schätzen, und die Schätzung wird mit jedem Eintrag genauer.';

  @override
  String get onbRegularIrregularHint =>
      'Die Länge schwankt um mehr als ein paar Tage';

  @override
  String get onbRegularIrregularDetail =>
      'Anfangs halten wir uns mit Vorhersagen zurück und lernen deinen Rhythmus aus den Perioden, die du einträgst.';

  @override
  String get onbRegularNoneHint =>
      'Zum Beispiel nach einer Geburt oder durch manche Medikamente';

  @override
  String get onbRegularNoneDetail =>
      'Kein Problem. Du kannst trotzdem eintragen, wie du dich fühlst, und eine Periode hinzufügen, sobald sie kommt.';

  @override
  String get onbLastTitle => 'Wann hat deine letzte\nPeriode begonnen?';

  @override
  String get onbLastSubtitle =>
      'So können wir deine nächste\nPeriode besser schätzen.';

  @override
  String get onbLastPlaceholder => 'Datum wählen';

  @override
  String get onbLastSheetTitle => 'Erster Tag deiner letzten Periode';

  @override
  String get onbPeriodLengthTitle => 'Wie lange dauert\ndeine Periode?';

  @override
  String get onbPeriodLengthSubtitle => 'Zähle alle Tage mit Blutung.';

  @override
  String get onbCycleLengthTitle => 'Wie lang ist\ndein Zyklus?';

  @override
  String get onbCycleLengthSubtitle =>
      'Im Schnitt dauert ein Zyklus\nzwischen 21 und 35 Tagen.';

  @override
  String get onbFeelTitle => 'Wie fühlst du\ndich heute?';

  @override
  String onbFeelTitleNamed(String name) {
    return '$name, wie fühlst\ndu dich heute?';
  }

  @override
  String get onbFeelSubtitle =>
      'Wähle beliebig viele. Das wird dein erster Eintrag.';

  @override
  String get onbRemindersTitle => 'Möchtest du sanfte\nErinnerungen?';

  @override
  String get onbRemindersSubtitle =>
      'Bleib über deinen Zyklus und\ndein Wohlbefinden informiert.';

  @override
  String get onbRemindersToggle => 'Mitteilungen aktivieren';

  @override
  String get onbRemindersFooter =>
      'Du kannst das jederzeit\nin den Einstellungen ändern.';

  @override
  String get onbAssistantTitle =>
      'Deine Gesundheitsfragen,\nliebevoll beantwortet.';

  @override
  String get onbAssistantSubtitle =>
      'Persönliche Einblicke\nund verlässliche Informationen.';

  @override
  String get onbAskTry => 'Frag zum Beispiel:';

  @override
  String get onbAskTired => '„Warum bin ich so müde?“';

  @override
  String get onbAskNormal => '„Was ist in meinem Zyklus normal?“';

  @override
  String get onbAllSetTitle => 'Alles bereit!';

  @override
  String get onbAllSetBody =>
      'Willkommen bei Petaly.\nLass uns gemeinsam auf\ndeine Gesundheit achten.';

  @override
  String onbStepOf(int step, int total) {
    return 'Schritt $step von $total';
  }

  @override
  String get onbFewerDays => 'Weniger Tage';

  @override
  String get onbMoreDays => 'Mehr Tage';

  @override
  String onbDaysUnit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tage',
      one: 'Tag',
    );
    return '$_temp0';
  }

  @override
  String onbDaysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tage',
      one: '1 Tag',
    );
    return '$_temp0';
  }

  @override
  String get onbSplashOpening => 'Petaly wird geöffnet';

  @override
  String get onbSplashTagline => 'Dein Zyklus, erklärt.';

  @override
  String get onbSplashErrorTitle => 'Petaly ließ sich nicht öffnen';

  @override
  String get onbSplashErrorBody =>
      'Deine Einträge sind weiterhin auf diesem Telefon gespeichert. Versuch es noch einmal und starte dein Telefon neu, falls es weiter passiert.';

  @override
  String get onbSplashTryAgain => 'Erneut versuchen';

  @override
  String pwHeadlineTrial(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days Tage',
      one: '1 Tag',
    );
    return 'Teste Petaly Premium $_temp0 kostenlos';
  }

  @override
  String get pwNoPaymentToday => 'Heute fällt keine Zahlung an';

  @override
  String get pwTodayTitle => 'Heute';

  @override
  String get pwTodayBody => 'Der volle Premium-Zugang beginnt, kostenlos.';

  @override
  String get pwAnytimeTitle => 'Jederzeit';

  @override
  String get pwAnytimeBody =>
      'Kündige in den App-Store-Einstellungen. Vor Ende der Testphase wird nichts abgebucht.';

  @override
  String pwChargeTitle(int day) {
    return 'Tag $day';
  }

  @override
  String pwChargeBody(String rate) {
    return 'Dein Abo startet zu $rate und verlängert sich automatisch, außer du kündigst mindestens 24 Stunden vor Ende des Tests.';
  }

  @override
  String get pwIncluded => 'Das ist enthalten';

  @override
  String get pwBestValue => 'Beste Wahl';

  @override
  String get pwPatternsLocked =>
      'Premium zeigt dir, wann in deinem Zyklus deine Symptome wiederkommen.';

  @override
  String get pwPatternsUnlock => 'Meine Muster ansehen';

  @override
  String get pgTri1 => 'Erstes Trimester';

  @override
  String get pgTri2 => 'Zweites Trimester';

  @override
  String get pgTri3 => 'Drittes Trimester';

  @override
  String get pgThisWeek => 'Diese Woche';

  @override
  String get pgYourBaby => 'Dein Baby';

  @override
  String get pgYourBody => 'Dein Körper';

  @override
  String get pgTip => 'Tipp der Woche';

  @override
  String get pgWarnTitle => 'Wann du Hilfe holen solltest';

  @override
  String get pgWarn =>
      'Ruf sofort deine Ärztin, deinen Arzt oder die Geburtsklinik an bei Blutungen, starken Bauchschmerzen, Flüssigkeitsabgang, starken Kopfschmerzen oder verschwommenem Sehen, Fieber oder wenn sich dein Baby weniger bewegt als sonst.';

  @override
  String get pgPickWeek => 'Wähle deine Schwangerschaftswoche';

  @override
  String get pgPickWeekHint =>
      'Wir berechnen deinen Geburtstermin. Du kannst ihn jederzeit ändern.';

  @override
  String get pgUseDueDate => 'Ich kenne meinen Geburtstermin';

  @override
  String get pgSave => 'Speichern';

  @override
  String get pgEmptyTitle => 'Begleite deine Schwangerschaft Woche für Woche';

  @override
  String get pgEmptyBody =>
      'Gib deine aktuelle Woche oder deinen Geburtstermin ein, um zu sehen, wie dein Baby wächst.';

  @override
  String get pgAdd => 'Woche oder Termin eingeben';

  @override
  String get pgChange => 'Woche oder Termin ändern';

  @override
  String get pgDetails => 'Diese Woche ansehen';

  @override
  String get pgPast =>
      'Dein Geburtstermin ist vorbei. Wenn dein Baby da ist: herzlichen Glückwunsch! Du kannst dein Ziel in den Einstellungen ändern.';

  @override
  String get pgUnitCm => 'cm';

  @override
  String get pgUnitG => 'g';

  @override
  String get pgUnitKg => 'kg';

  @override
  String get pgAbout => 'etwa';

  @override
  String get pgFruitPoppySeed => 'ein Mohnsamen';

  @override
  String get pgFruitSesameSeed => 'ein Sesamkorn';

  @override
  String get pgFruitLentil => 'eine Linse';

  @override
  String get pgFruitBlueberry => 'eine Heidelbeere';

  @override
  String get pgFruitOlive => 'eine Olive';

  @override
  String get pgFruitCherry => 'eine Kirsche';

  @override
  String get pgFruitStrawberry => 'eine Erdbeere';

  @override
  String get pgFruitChestnut => 'eine Kastanie';

  @override
  String get pgFruitKiwi => 'eine Kiwi';

  @override
  String get pgFruitLemon => 'eine Zitrone';

  @override
  String get pgFruitPeach => 'ein Pfirsich';

  @override
  String get pgFruitApple => 'ein Apfel';

  @override
  String get pgFruitAvocado => 'eine Avocado';

  @override
  String get pgFruitPear => 'eine Birne';

  @override
  String get pgFruitBellPepper => 'eine Paprika';

  @override
  String get pgFruitMango => 'eine Mango';

  @override
  String get pgFruitBanana => 'eine Banane';

  @override
  String get pgFruitCarrot => 'eine Karotte';

  @override
  String get pgFruitSweetPotato => 'eine Süßkartoffel';

  @override
  String get pgFruitGrapefruit => 'eine Grapefruit';

  @override
  String get pgFruitCorn => 'ein Maiskolben';

  @override
  String get pgFruitBroccoli => 'ein Brokkoli';

  @override
  String get pgFruitLettuce => 'ein Salatkopf';

  @override
  String get pgFruitCucumber => 'eine Gurke';

  @override
  String get pgFruitEggplant => 'eine Aubergine';

  @override
  String get pgFruitSquash => 'ein Butternut-Kürbis';

  @override
  String get pgFruitCoconut => 'eine Kokosnuss';

  @override
  String get pgFruitPineapple => 'eine Ananas';

  @override
  String get pgFruitCantaloupe => 'eine Cantaloupe-Melone';

  @override
  String get pgFruitCabbage => 'ein Kohlkopf';

  @override
  String get pgFruitPumpkin => 'ein kleiner Kürbis';

  @override
  String get pgFruitHoneydew => 'eine Honigmelone';

  @override
  String get pgFruitRomaine => 'ein Römersalat';

  @override
  String get pgFruitWatermelon => 'eine kleine Wassermelone';

  @override
  String get pgS0Baby =>
      'Der winzige Embryo nistet sich in der Gebärmutterschleimhaut ein. Das Neuralrohr, aus dem Gehirn und Rückenmark werden, beginnt sich zu bilden.';

  @override
  String get pgS0Body =>
      'Vielleicht bleibt deine Periode aus, die Brüste spannen, du bist müde oder hast leichte Krämpfe. Ein Schwangerschaftstest kann das Hormon jetzt meist nachweisen.';

  @override
  String get pgS0Tip =>
      'Falls noch nicht geschehen: Beginne mit einem täglichen Folsäure-Präparat und vereinbare einen ersten Termin bei Ärztin, Arzt oder Hebamme.';

  @override
  String get pgS1Baby =>
      'Das Herz beginnt zu schlagen, und kleine Knospen, aus denen Arme und Beine werden, erscheinen. Das Gesicht nimmt Form an.';

  @override
  String get pgS1Body =>
      'Übelkeit, oft Morgenübelkeit genannt, kann zu jeder Tageszeit kommen. Müdigkeit und häufiger Harndrang sind ebenfalls häufig.';

  @override
  String get pgS1Tip =>
      'Kleine, häufige Mahlzeiten und trockene Snacks können die Übelkeit lindern. Hol dir ärztliche Hilfe, wenn du keine Flüssigkeit bei dir behältst.';

  @override
  String get pgS2Baby =>
      'Alle wichtigen Organe bilden sich. Finger und Zehen trennen sich, und das Baby macht kleine Bewegungen, die du noch nicht spürst.';

  @override
  String get pgS2Body =>
      'Deine Taille kann breiter werden. Die Übelkeit lässt gegen Ende des ersten Trimesters oft nach.';

  @override
  String get pgS2Tip =>
      'Frag nach dem Ersttrimester-Screening und dem Ultraschall zur Bestimmung des Termins.';

  @override
  String get pgS3Baby =>
      'Die Knochen werden fester, und das Baby kann Grimassen machen.';

  @override
  String get pgS3Body =>
      'Viele fühlen sich im zweiten Trimester energiegeladener, und der Bauch wird langsam sichtbar.';

  @override
  String get pgS3Tip =>
      'Sanfte, regelmäßige Bewegung wie Spazierengehen oder Schwimmen tut dir und deinem Baby meist gut.';

  @override
  String get pgS4Baby =>
      'Das Baby kann jetzt Geräusche hören. Feine Härchen und eine Schutzschicht bedecken die Haut.';

  @override
  String get pgS4Body =>
      'Vielleicht spürst du die ersten Kindsbewegungen, oft zwischen Woche 16 und 22.';

  @override
  String get pgS4Tip =>
      'Der große Ultraschall in der Mitte der Schwangerschaft findet meist zwischen Woche 18 und 22 statt.';

  @override
  String get pgS5Baby =>
      'Das Baby nimmt zu, schläft und wacht in Phasen, und seine Bewegungen werden kräftiger.';

  @override
  String get pgS5Body =>
      'Rückenschmerzen, Wadenkrämpfe und Sodbrennen können auftreten, wenn der Bauch wächst.';

  @override
  String get pgS5Tip =>
      'Auf der Seite zu schlafen, mit einem Kissen zwischen den Knien, kann angenehmer sein.';

  @override
  String get pgS6Baby =>
      'Die Lunge entwickelt sich weiter, und die Augen können sich öffnen und schließen. Das Baby reagiert auf Licht und Geräusche.';

  @override
  String get pgS6Body =>
      'Vielleicht bist du kurzatmig oder hast geschwollene Füße. Ein Zuckertest wird oft um diese Zeit angeboten.';

  @override
  String get pgS6Tip =>
      'Lerne ab Woche 28 das gewohnte Bewegungsmuster deines Babys kennen.';

  @override
  String get pgS7Baby =>
      'Das Baby legt Fett zu, das ihm nach der Geburt hilft, seine Temperatur zu halten.';

  @override
  String get pgS7Body =>
      'Übungswehen können den Bauch ab und zu hart werden lassen, und das Schlafen kann schwerer fallen.';

  @override
  String get pgS7Tip =>
      'Denk langsam über deine Wünsche für die Geburt nach und darüber, wer dich begleitet.';

  @override
  String get pgS8Baby =>
      'Die meisten Organe sind ausgereift; die Lunge gehört zu den letzten. Viele Babys drehen sich mit dem Kopf nach unten.';

  @override
  String get pgS8Body =>
      'Druck im Unterbauch und häufiger Harndrang sind üblich, wenn das Baby tiefer rutscht.';

  @override
  String get pgS8Tip =>
      'Pack deine Kliniktasche und halte wichtige Telefonnummern bereit.';

  @override
  String get pgS9Baby =>
      'Ab Woche 37 gilt das Baby als reif und bereit für das Leben außerhalb des Bauches.';

  @override
  String get pgS9Body =>
      'Achte auf Geburtszeichen: regelmäßige, stärker werdende Wehen oder einen Blasensprung.';

  @override
  String get pgS9Tip =>
      'Ruh dich aus, wann immer du kannst, und ruf die Geburtsklinik an, wenn du glaubst, dass die Geburt begonnen hat.';

  @override
  String get pgS10Baby =>
      'Über den Termin zu gehen ist häufig. Das Baby wächst weiter und wird engmaschiger kontrolliert.';

  @override
  String get pgS10Body =>
      'Dein Betreuungsteam spricht vielleicht mit dir über zusätzliche Kontrollen und eine mögliche Einleitung.';

  @override
  String get pgS10Tip =>
      'Achte weiter auf die Bewegungen und ruf sofort die Geburtsklinik an, wenn sie weniger werden.';

  @override
  String pgWeek(int week) {
    return 'Woche $week';
  }

  @override
  String pgWeekDay(int week, int day) {
    String _temp0 = intl.Intl.pluralLogic(
      day,
      locale: localeName,
      other: 'Woche $week, Tag $day',
      zero: 'Woche $week',
    );
    return '$_temp0';
  }

  @override
  String pgSizeOf(String fruit) {
    return 'So groß wie $fruit';
  }

  @override
  String pgDaysToGo(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Noch $days Tage',
      one: 'Noch 1 Tag',
      zero: 'Heute ist der Termin',
    );
    return '$_temp0';
  }

  @override
  String pgDue(String date) {
    return 'Termin: $date';
  }

  @override
  String pgProgress(int week) {
    return '$week von 40 Wochen';
  }

  @override
  String pgAskQ(int week) {
    return 'Ich bin in Woche $week meiner Schwangerschaft. Was ist diese Woche normal und was hilft?';
  }

  @override
  String get progSection => '7-Tage-Programme';

  @override
  String get progStart => 'Programm starten';

  @override
  String get progDoneButton => 'Heute als erledigt markieren';

  @override
  String get progDoneToday => 'Für heute erledigt. Bis morgen!';

  @override
  String get progComplete => 'Programm geschafft! 🎉';

  @override
  String get progCompleteBody =>
      'Du hast 7 Tage durchgehalten. Behalte, was dir am meisten geholfen hat.';

  @override
  String get progStop => 'Programm beenden';

  @override
  String get progAgain => 'Neu starten';

  @override
  String get progSleepName => 'Besser schlafen vor der Periode';

  @override
  String get progSleepDesc =>
      '7 kleine Schritte für ruhigere Abende und tieferen Schlaf.';

  @override
  String get progSleepD1T => 'Leg eine Ruhezeit fest';

  @override
  String get progSleepD1B =>
      'Wähle eine Zeit 30 Minuten vor dem Schlafen, um das Licht zu dimmen und Bildschirme wegzulegen.';

  @override
  String get progSleepD2T => 'Kühl, dunkel, ruhig';

  @override
  String get progSleepD2B =>
      'Mach dein Zimmer heute Abend etwas kühler und dunkler. Die Körpertemperatur steigt vor der Periode oft an.';

  @override
  String get progSleepD3T => 'Koffein-Sperrstunde';

  @override
  String get progSleepD3B =>
      'Heute kein Koffein nach 14 Uhr, und achte darauf, wie du einschläfst.';

  @override
  String get progSleepD4T => 'Ein kurzer Abendspaziergang';

  @override
  String get progSleepD4B =>
      'Zehn Minuten ruhiges Gehen am frühen Abend können dir helfen, tiefer zu schlafen.';

  @override
  String get progSleepD5T => 'Ein magnesiumreiches Abendessen';

  @override
  String get progSleepD5B =>
      'Ergänze dein Abendessen um Blattgemüse, Nüsse oder Hülsenfrüchte. Viele empfinden das als beruhigend.';

  @override
  String get progSleepD6T => 'Schreib es auf';

  @override
  String get progSleepD6B =>
      'Nimm dir fünf Minuten, um die Aufgaben für morgen aufzuschreiben, damit dein Kopf zur Ruhe kommt.';

  @override
  String get progSleepD7T => 'Bleib im Rhythmus';

  @override
  String get progSleepD7B =>
      'Geh zur gleichen Zeit schlafen und steh zur gleichen Zeit auf, auch am Wochenende. Du hast eine Routine aufgebaut!';

  @override
  String get progPmsName => 'PMS natürlich lindern';

  @override
  String get progPmsDesc =>
      '7 Tage kleine Gewohnheiten für die Woche vor der Periode.';

  @override
  String get progPmsD1T => 'Erkenne deine Zeichen';

  @override
  String get progPmsD1B =>
      'Trag ein, wie du dich heute fühlst. Deine Zeichen zu kennen ist der erste Schritt.';

  @override
  String get progPmsD2T => 'Weniger Salz, mehr Wasser';

  @override
  String get progPmsD2B =>
      'Greif zu frischen Lebensmitteln statt salziger Snacks und trink über den Tag Wasser gegen Blähungen.';

  @override
  String get progPmsD3T => 'Beweg dich sanft';

  @override
  String get progPmsD3B =>
      'Zwanzig Minuten Gehen, Yoga oder Tanzen können die Stimmung heben und Krämpfe lindern.';

  @override
  String get progPmsD4T => 'Regelmäßige Mahlzeiten';

  @override
  String get progPmsD4B =>
      'Iss regelmäßig mit Eiweiß und Ballaststoffen, damit Energie und Heißhunger stabiler bleiben.';

  @override
  String get progPmsD5T => 'Atme Stress weg';

  @override
  String get progPmsD5B =>
      'Probier zwei Minuten 4-7-8-Atmung: 4 ein, 7 halten, 8 aus.';

  @override
  String get progPmsD6T => 'Wärme und Ruhe';

  @override
  String get progPmsD6B =>
      'Plane einen gemütlichen Abend: ein warmes Getränk, eine Wärmflasche und früh ins Bett.';

  @override
  String get progPmsD7T => 'Plane voraus';

  @override
  String get progPmsD7B =>
      'Notiere, was dir diese Woche am meisten geholfen hat, und plane es für die Tage vor der nächsten Periode.';

  @override
  String progDayOf(int day) {
    return 'Tag $day von 7';
  }

  @override
  String get rcCard => 'Dein letzter Zyklus im Rückblick';

  @override
  String get rcInRange => 'Das liegt im üblichen Bereich von 21 bis 35 Tagen.';

  @override
  String get rcOutRange =>
      'Das liegt außerhalb der üblichen 21 bis 35 Tage. Das kann vorkommen; wenn es sich wiederholt, sprich mit einer Ärztin oder einem Arzt.';

  @override
  String get rcPeriodBody => 'Eine Periode dauert meist 2 bis 7 Tage.';

  @override
  String get rcLoggedBody =>
      'Jeder eingetragene Tag macht deine Schätzungen und Muster genauer.';

  @override
  String get rcMoodBody => 'Stimmungen folgen oft deinen Hormonen im Zyklus.';

  @override
  String get rcEndT => 'Bereit für einen neuen Zyklus';

  @override
  String get rcEndB =>
      'Deine Schätzungen sind aktualisiert. Bis zum nächsten Rückblick.';

  @override
  String rcLengthT(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Dein Zyklus dauerte $days Tage',
      one: 'Dein Zyklus dauerte 1 Tag',
    );
    return '$_temp0';
  }

  @override
  String rcPeriodT(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Deine Periode dauerte $days Tage',
      one: 'Deine Periode dauerte 1 Tag',
    );
    return '$_temp0';
  }

  @override
  String rcLoggedT(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Du hast $days Tage eingetragen',
      one: 'Du hast 1 Tag eingetragen',
      zero: 'Diesmal keine Tage eingetragen',
    );
    return '$_temp0';
  }

  @override
  String rcSymptomT(String symptom) {
    return 'Am häufigsten: $symptom';
  }

  @override
  String rcSymptomB(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count-mal eingetragen. Frag Petaly, was beim nächsten Mal helfen kann.',
      one:
          'Einmal eingetragen. Frag Petaly, was beim nächsten Mal helfen kann.',
    );
    return '$_temp0';
  }

  @override
  String rcMoodT(String mood) {
    return 'Deine häufigste Stimmung: $mood';
  }

  @override
  String get setTitle => 'Einstellungen';

  @override
  String get setPremiumActive => 'Aktiv';

  @override
  String get setPremiumSoon => 'Bald verfügbar · Das Tracking bleibt kostenlos';

  @override
  String get setManageSubscription => 'Abo verwalten';

  @override
  String get setPrivacyPolicy => 'Datenschutzerklärung';

  @override
  String get setTerms => 'Nutzungsbedingungen';

  @override
  String get setDefaultCycle => 'Standard-Zykluslänge';

  @override
  String get setPeriodLength => 'Periodenlänge';

  @override
  String get setLengthsHint =>
      'Gilt, bis du 2 oder mehr Zyklen eingetragen hast. Danach zählt dein echter Durchschnitt.';

  @override
  String get setDailyPlan => 'Tagesplan';

  @override
  String get setTrackingGoal => 'Tracking-Ziel';

  @override
  String get setGoalRoutine => 'Eine tägliche Routine aufbauen';

  @override
  String get setTimeToMove => 'Zeit für Bewegung';

  @override
  String setMinutes(int minutes) {
    return '$minutes Min.';
  }

  @override
  String get setFoodPreference => 'Ernährung';

  @override
  String get setFoodEverything => 'Alles';

  @override
  String get setFoodVegetarian => 'Vegetarisch';

  @override
  String get setFoodVegan => 'Vegan';

  @override
  String get setEnergyMode => 'Energiemodus';

  @override
  String get setEnergyModeHint =>
      'Plane nach deinem täglichen Check-in und pausiere die Zyklus-Schätzungen.';

  @override
  String get setRemindersAllOff => 'Alle aus';

  @override
  String setRemindersOn(int count) {
    return '$count aktiv';
  }

  @override
  String get setUnits => 'Einheiten';

  @override
  String get setUnitsImperial => 'lb und °F';

  @override
  String get setUnitsMetric => 'kg und °C';

  @override
  String get setDataLocal => 'Deine Daten bleiben auf diesem Telefon';

  @override
  String get setDataLocalHint => 'Nichts wird hochgeladen oder geteilt.';

  @override
  String get setExport => 'Meine Daten exportieren';

  @override
  String get setExportHint =>
      'Eine Tabelle (CSV) und eine vollständige Kopie (JSON).';

  @override
  String get setExportEmpty =>
      'Noch nichts zu exportieren. Trag zuerst einen Tag ein.';

  @override
  String get setExportSubject => 'Meine Petaly-Daten';

  @override
  String get setExportFailed =>
      'Teilen konnte nicht geöffnet werden. Versuch es noch einmal.';

  @override
  String get setDeleteAll => 'Alle meine Daten löschen';

  @override
  String get setDeleteTitle => 'Alles löschen?';

  @override
  String get setDeleteBody =>
      'Damit werden alle Perioden, Einträge und Einstellungen von diesem Telefon gelöscht. Das lässt sich nicht rückgängig machen.';

  @override
  String get setDeleteConfirm => 'Alles löschen';

  @override
  String setFooter(String version) {
    return 'Petaly $version · Deine Einträge werden auf diesem Gerät gespeichert.';
  }

  @override
  String get remTitle => 'Erinnerungen';

  @override
  String get remIntro =>
      'Nur die, die du einschaltest. Keine Werbung, kein Marketing, niemals.';

  @override
  String get remBlocked =>
      'Mitteilungen für Petaly sind aus. Schalte sie in den Einstellungen deines Telefons → Petaly → Mitteilungen ein und versuch es dann noch einmal.';

  @override
  String get remSectionCycle => 'Dein Zyklus';

  @override
  String get remPregnancyPaused =>
      'Zyklus-Erinnerungen sind pausiert, solange du deine Schwangerschaft verfolgst.';

  @override
  String get remPeriodSoon => 'Periode kommt bald';

  @override
  String remPeriodSoonHint(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days Tage vor dem möglichen Beginn',
      one: '1 Tag vor dem möglichen Beginn',
    );
    return '$_temp0';
  }

  @override
  String get remPeriodStart => 'Hat deine Periode begonnen?';

  @override
  String get remPeriodStartHint => 'Am wahrscheinlichsten Tag';

  @override
  String get remFertile => 'Fruchtbares Fenster';

  @override
  String get remFertileOff => 'Braucht Schätzungen (Energiemodus ist an)';

  @override
  String get remFertileHint => 'Wenn es beginnen könnte (Schätzung)';

  @override
  String get remCycleAt => 'Zyklus-Erinnerungen um';

  @override
  String get remSectionDaily => 'Jeden Tag';

  @override
  String get remDaily => 'Täglicher Check-in';

  @override
  String remAt(String time) {
    return 'Um $time';
  }

  @override
  String get remTime => 'Uhrzeit';

  @override
  String get remPill => 'Pillen-Erinnerung';

  @override
  String get remSectionPrivacy => 'Privatsphäre';

  @override
  String get remDiscreet => 'Diskreter Text';

  @override
  String get remDiscreetHint => 'Der Sperrbildschirm zeigt nie „Periode“.';

  @override
  String get remFooter =>
      'Erinnerungen werden auf diesem Telefon geplant. Nichts wird an einen Server gesendet.';

  @override
  String get remPickTitle => 'Erinnere mich um';

  @override
  String remChangeTime(String label, String time) {
    return '$label $time. Ändern';
  }

  @override
  String get remDaysBefore => 'Tage vorher';

  @override
  String get remOneLess => 'Einen Tag weniger';

  @override
  String get remOneMore => 'Einen Tag mehr';

  @override
  String remPreviewLabel(String title, String body) {
    return 'Vorschau Sperrbildschirm: $title. $body';
  }

  @override
  String get remNow => 'jetzt';

  @override
  String get notifDailyTitle => 'Wie fühlst du dich heute?';

  @override
  String get notifDailyBody =>
      'Ein Check-in von 10 Sekunden hilft Petaly, deine Muster kennenzulernen.';

  @override
  String get notifDailyQuiet => 'Zeit für deinen Check-in.';

  @override
  String get notifPillTitle => 'Pillen-Erinnerung';

  @override
  String get notifPillBody => 'Zeit für deine Pille.';

  @override
  String get notifPillQuiet => 'Deine tägliche Erinnerung.';

  @override
  String get notifPeriodSoonTitle => 'Deine Periode könnte bald beginnen';

  @override
  String notifPeriodSoonBody(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other:
          'Sie könnte in etwa $days Tagen beginnen. Eine Schätzung auf Basis deiner Zyklen.',
      one: 'Sie könnte in etwa 1 Tag beginnen. Eine Schätzung auf Basis deiner Zyklen.',
    );
    return '$_temp0';
  }

  @override
  String get notifGentle => 'Eine sanfte Erinnerung von Petaly.';

  @override
  String get notifPeriodStartTitle => 'Hat deine Periode begonnen?';

  @override
  String get notifPeriodStartBody =>
      'Trag es in Petaly ein, dann werden deine Schätzungen sofort aktualisiert.';

  @override
  String get notifQuickCheckIn => 'Zeit für einen kurzen Check-in.';

  @override
  String get notifFertileTitle =>
      'Dein fruchtbares Fenster könnte heute beginnen';

  @override
  String get notifFertileBody => 'Eine Schätzung, keine Verhütungsmethode.';

  @override
  String get notifTrialTitle =>
      'Dein kostenloser Testzeitraum endet in 2 Tagen';

  @override
  String get notifTrialBody =>
      'Dein kostenloser Testzeitraum endet in 2 Tagen. Wenn du vorher kündigst, zahlst du nichts.';

  @override
  String get notifTrialQuiet =>
      'Eine Erinnerung zu deinem Konto. Öffne Petaly für Details.';

  @override
  String get premTitle => 'Petaly Premium';

  @override
  String get premClose => 'Premium schließen';

  @override
  String get premHeadlineActive => 'Dein Raum für mehr Einblick';

  @override
  String get premHeadline => 'Ein bisschen mehr Einblick,\nmit Petaly Premium';

  @override
  String get premFree => 'Dein Zyklus-Tracking bleibt kostenlos. Immer.';

  @override
  String get premBenefitAi => 'Mehr Raum für deine Fragen';

  @override
  String get premBenefitAiDetail => 'Viel mehr Fragen, jeden Tag';

  @override
  String get premBenefitInsights => 'Ein genauerer Blick auf deine Muster';

  @override
  String get premBenefitInsightsDetail =>
      'Dein ganzer Zyklusverlauf und deine Symptommuster';

  @override
  String get premBenefitReport => 'Zeit, auf deine Woche zu schauen';

  @override
  String get premBenefitReportDetail =>
      'Eine wöchentliche KI-Zusammenfassung und ein PDF für deine Ärztin oder deinen Arzt';

  @override
  String get premPlannedUsd => 'Geplante Tarife · USD';

  @override
  String get premPlannedTag => 'Geplant · USD';

  @override
  String get premYearly => 'Jährlich';

  @override
  String get premMonthly => 'Monatlich';

  @override
  String premPerYear(String price) {
    return '$price/Jahr';
  }

  @override
  String premPerMonth(String price) {
    return '$price/Monat';
  }

  @override
  String premAboutMonthly(String price) {
    return 'etwa $price/Monat';
  }

  @override
  String premTrialYear(int days, String price) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days Tage',
      one: '1 Tag',
    );
    return '$_temp0 kostenlos testen, danach $price/Jahr. Jederzeit in den Einstellungen kündbar. Verlängert sich automatisch, wenn du nicht mindestens 24 Stunden vor Ende des Tests kündigst.';
  }

  @override
  String premRenewYear(String price) {
    return '$price/Jahr. Verlängert sich automatisch. Jederzeit in den Einstellungen kündbar.';
  }

  @override
  String premTrialMonth(int days, String price) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days Tage',
      one: '1 Tag',
    );
    return '$_temp0 kostenlos testen, danach $price/Monat. Jederzeit in den Einstellungen kündbar. Verlängert sich automatisch, wenn du nicht mindestens 24 Stunden vor Ende des Tests kündigst.';
  }

  @override
  String premRenewMonth(String price) {
    return '$price/Monat. Verlängert sich automatisch. Jederzeit in den Einstellungen kündbar.';
  }

  @override
  String premPlannedOffer(String price) {
    return 'Geplantes Jahresangebot: 7 Tage kostenlos testen, danach $price/Jahr. Jederzeit in den Einstellungen kündbar. Die Berechtigung bestätigt der Store.';
  }

  @override
  String get premSoon =>
      'Die Tarife konnten nicht geladen werden. Prüfe deine Verbindung und versuche es erneut.';

  @override
  String get premActiveNote => 'Premium ist in deinem Konto aktiv.';

  @override
  String get premActiveButton => 'Premium aktiv';

  @override
  String get premStartTrial => 'Kostenlos testen';

  @override
  String get premContinue => 'Weiter mit Premium';

  @override
  String get premRestore => 'Käufe wiederherstellen';

  @override
  String get premRestored => 'Käufe wiederhergestellt.';

  @override
  String get premNoSubscription => 'Kein aktives Abo gefunden.';

  @override
  String get premTerms => 'Bedingungen';

  @override
  String get premPrivacy => 'Datenschutz';

  @override
  String get premLinkUnavailable =>
      'Diese Seite ist noch nicht verfügbar. Versuch es später noch einmal.';

  @override
  String get premErrProcessing =>
      'Dein Kauf wird noch verarbeitet. Versuch gleich, deine Käufe wiederherzustellen.';

  @override
  String get premErrNotFound =>
      'Für dieses Store-Konto wurde kein aktives Premium-Abo gefunden.';

  @override
  String get premErrUnreachable =>
      'Der Store ist nicht erreichbar. Prüf deine Verbindung und versuch es noch einmal.';

  @override
  String get premErrPurchaseFailed =>
      'Der Kauf konnte nicht abgeschlossen werden. Versuch es noch einmal.';

  @override
  String get premErrRestoreFailed =>
      'Käufe konnten nicht wiederhergestellt werden. Prüf deine Verbindung und versuch es noch einmal.';

  @override
  String get premErrUnavailable =>
      'Käufe sind auf diesem Gerät noch nicht verfügbar. Versuch es später noch einmal.';

  @override
  String get coreEstimate => 'Schätzung';

  @override
  String get corePhasePeriod => 'Periode';

  @override
  String get corePhaseFollicular => 'Follikelphase';

  @override
  String get corePhaseFertile => 'Fruchtbares Fenster (Schätzung)';

  @override
  String get corePhaseOvulation => 'Eisprung (Schätzung)';

  @override
  String get corePhaseLuteal => 'Lutealphase';

  @override
  String get corePeriodStartQuestion => 'Wann hat deine Periode begonnen?';

  @override
  String get coreSavedToday => 'Periodenbeginn für heute gespeichert.';

  @override
  String coreSavedOn(String date) {
    return 'Periodenbeginn für den $date gespeichert.';
  }

  @override
  String get coreSavedOnTime =>
      'Gespeichert. Genau am geschätzten Tag. Vorhersagen aktualisiert.';

  @override
  String coreSavedEarlier(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other:
          'Gespeichert. Sie kam $days Tage früher als geschätzt. Vorhersagen aktualisiert.',
      one: 'Gespeichert. Sie kam 1 Tag früher als geschätzt. Vorhersagen aktualisiert.',
    );
    return '$_temp0';
  }

  @override
  String coreSavedLater(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other:
          'Gespeichert. Sie kam $days Tage später als geschätzt. Vorhersagen aktualisiert.',
      one: 'Gespeichert. Sie kam 1 Tag später als geschätzt. Vorhersagen aktualisiert.',
    );
    return '$_temp0';
  }

  @override
  String get coreSaveFailed =>
      'Speichern fehlgeschlagen. Versuch es noch einmal.';

  @override
  String get coreChooseDate => 'Wähle ein Datum';

  @override
  String coreDateChange(String date) {
    return 'Datum, $date. Ändern';
  }

  @override
  String get corePrevMonth => 'Vorheriger Monat';

  @override
  String get coreNextMonth => 'Nächster Monat';

  @override
  String get coreProgress => 'Fortschritt';

  @override
  String coreStep(int current, int total) {
    return 'Schritt $current von $total';
  }

  @override
  String corePart(int current, int total) {
    return 'Teil $current von $total';
  }

  @override
  String coreDaysUnit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tage',
      one: 'Tag',
    );
    return '$_temp0';
  }

  @override
  String coreDaysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tage',
      one: '1 Tag',
    );
    return '$_temp0';
  }

  @override
  String get svViewProfile => 'Profil ansehen';

  @override
  String get svAddName => 'Füge deinen Namen hinzu';

  @override
  String get svExperienceTitle => 'Dein Petaly-Erlebnis';

  @override
  String svModeChanged(String mode) {
    return 'Jetzt: $mode';
  }

  @override
  String get svPremiumBody =>
      'Tiefere Einblicke und mehr Antworten. Das Tracking bleibt kostenlos.';

  @override
  String get svPremiumCta => 'Premium ansehen';

  @override
  String get svSecCycle => 'Dein Zyklus';

  @override
  String get svSecApp => 'App';

  @override
  String get svSecPrivacy => 'Datenschutz & Daten';

  @override
  String get svSecSubscription => 'Abo';

  @override
  String get svSecAbout => 'Hilfe & Info';

  @override
  String get svCycleOvulation => 'Zyklus und Eisprung';

  @override
  String svCycleSummary(int cycle, int period) {
    return 'Zyklus $cycle Tage · Periode $period Tage';
  }

  @override
  String get svPrivacyHint => 'Auf diesem Telefon · Export · Löschen';

  @override
  String get svAbout => 'Über Petaly';

  @override
  String svAboutHint(String version) {
    return 'Version $version';
  }

  @override
  String get svProtectedTitle => 'Deine Daten sind geschützt';

  @override
  String get svProtectedBody =>
      'Deine Einträge bleiben auf diesem Telefon. Keine Werbung, kein Datenverkauf, und du kannst jederzeit alles löschen.';

  @override
  String get svLearnMore => 'Mehr erfahren';

  @override
  String get svProfileTitle => 'Profil';

  @override
  String get svChooseAvatar => 'Wähle ein Bild';

  @override
  String get svAvatarInitial => 'Initiale';

  @override
  String get svNameLabel => 'Dein Name';

  @override
  String get svNameHint => 'Vorname oder Spitzname';

  @override
  String get svNameSaved => 'Name gespeichert.';

  @override
  String get svLifestyle => 'Lebensstil';

  @override
  String get svLifestyleHint => 'Für die Ideen in deinem Tagesplan.';

  @override
  String get svPrivacyTitle => 'Datenschutz & Daten';

  @override
  String get svFactPhone =>
      'Deine Einträge werden auf diesem Telefon gespeichert.';

  @override
  String get svFactNoAds => 'Keine Werbung und kein Werbe-Tracking.';

  @override
  String get svFactConsent =>
      'Nichts verlässt dein Telefon, ohne dich vorher zu fragen.';

  @override
  String get svFactDelete => 'Du kannst jederzeit alles löschen.';

  @override
  String get svLegal => 'Rechtliches';

  @override
  String get svAboutBody =>
      'Petaly hilft dir, deinen Zyklus zu verstehen. Die App gibt Schätzungen und Wissen, keinen medizinischen Rat und keine Diagnose, und sie ist keine Verhütungsmethode. Wenn dich etwas beunruhigt, sprich mit einer Ärztin oder einem Arzt.';

  @override
  String get svLicenses => 'Open-Source-Lizenzen';

  @override
  String get svCredits =>
      'Illustrationen und einige Icons: Originalwerke von Petaly. Icons: Iconsax (MIT).';

  @override
  String get svPregnancyDueTitle => 'Wann ist dein Geburtstermin?';

  @override
  String svAvatarPortrait(int n) {
    return 'Porträt $n';
  }

  @override
  String get svAiConsent => 'KI-Assistent';

  @override
  String get svAiConsentOn =>
      'An: Deine Frage und eine Zusammenfassung deiner Einträge gehen an Google, wenn du fragst';

  @override
  String get svAiConsentOff =>
      'Aus: Es wird nichts gesendet. Petaly fragt dich vor deiner nächsten Frage erneut';

  @override
  String get shellToday => 'Heute';

  @override
  String get shellCalendar => 'Kalender';

  @override
  String get shellInsights => 'Einblicke';

  @override
  String get shellAdvice => 'Ratgeber';

  @override
  String get shellMessages => 'Nachrichten';

  @override
  String get phasePeriod => 'Periode';

  @override
  String get phaseFollicular => 'Follikelphase';

  @override
  String get phaseFertile => 'Fruchtbares Fenster (Schätzung)';

  @override
  String get phaseOvulation => 'Eisprung (Schätzung)';

  @override
  String get phaseLuteal => 'Lutealphase';

  @override
  String get phaseShortFertile => 'Fruchtbares Fenster';

  @override
  String get phaseShortOvulation => 'Eisprung';

  @override
  String get phaseHintMenstruation =>
      'Während der Periode ist die Energie oft niedriger. Ruhe und Wärme können Krämpfe lindern.';

  @override
  String get phaseHintFollicular =>
      'Viele spüren jetzt mehr Energie, weil das Östrogen steigt.';

  @override
  String get phaseHintFertile =>
      'Das ist dein geschätztes fruchtbares Fenster. Keine Verhütungsmethode.';

  @override
  String get phaseHintOvulation =>
      'Der Eisprung könnte um heute herum stattfinden. Das ist eine Schätzung, keine Verhütungsmethode.';

  @override
  String get phaseHintLuteal =>
      'In den Tagen vor der Periode sinkt die Energie oft. Früher schlafen gehen kann helfen.';

  @override
  String get todayStatusEnergy => 'Plane nach deiner Energie';

  @override
  String get todayStatusNoData =>
      'Trag deine letzte Periode ein, um deinen Zyklus zu sehen';

  @override
  String todayStatusPeriodDay(int day) {
    return 'Periodentag $day';
  }

  @override
  String todayStatusRange(int from, int to) {
    String _temp0 = intl.Intl.pluralLogic(
      to,
      locale: localeName,
      other: 'Deine Periode könnte in $from–$to Tagen beginnen',
      one: 'Deine Periode könnte in $from–$to Tag beginnen',
    );
    return '$_temp0';
  }

  @override
  String todayStatusInDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Deine Periode könnte in $days Tagen beginnen',
      one: 'Deine Periode könnte in 1 Tag beginnen',
    );
    return '$_temp0';
  }

  @override
  String todaySubEstimatedFor(String date) {
    return 'Schätzung: $date';
  }

  @override
  String get todaySubVaries =>
      'Deine Zyklen schwanken, deshalb ist das ein Zeitfenster, kein Datum.';

  @override
  String get todayStatusTomorrow => 'Deine Periode könnte morgen beginnen';

  @override
  String get todayStatusToday => 'Periode heute erwartet';

  @override
  String get todaySubExpectedToday =>
      'Das ist eine Schätzung. Trag sie ein, wenn sie beginnt.';

  @override
  String get todayStatusAnyDay => 'Deine Periode kann jeden Tag beginnen';

  @override
  String todaySubPastEstimate(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days Tage nach der Schätzung, noch in deinem üblichen Fenster.',
      one: '1 Tag nach der Schätzung, noch in deinem üblichen Fenster.',
    );
    return '$_temp0';
  }

  @override
  String todayStatusLate(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Deine Periode ist $days Tage später als geschätzt',
      one: 'Deine Periode ist 1 Tag später als geschätzt',
    );
    return '$_temp0';
  }

  @override
  String get todaySubLate =>
      'Stress, Reisen oder Krankheit können die Periode verzögern. Wenn du schwanger sein könntest, gibt ein Test Klarheit.';

  @override
  String get todayEditPeriod => 'Periode bearbeiten';

  @override
  String get todayLogPeriodStart => 'Periodenbeginn eintragen';

  @override
  String get todayLogFeels => 'Befinden eintragen';

  @override
  String get todaySymptoms => 'Symptome';

  @override
  String get todayLogTest => 'Test eintragen';

  @override
  String get todayDailyInsights => 'Meine Tagesimpulse';

  @override
  String get todayDailyGuides => 'Tägliche Ratgeber';

  @override
  String get todayJournal => 'Mein Tagebuch';

  @override
  String get todayPatterns => 'Meine Muster';

  @override
  String get todayCycleHistory => 'Zyklusverlauf';

  @override
  String get todayRingDay => 'Tag';

  @override
  String get todaySettingsTooltip => 'Einstellungen';

  @override
  String get todayOpenCalendar => 'Kalender öffnen';

  @override
  String get todayEnergyToday => 'Energie heute';

  @override
  String get todayFutureSnack => 'Du kannst heute oder frühere Tage eintragen.';

  @override
  String get todayFertileEst => 'Fruchtbares Fenster (ca.)';

  @override
  String get todayOvulationEst => 'Eisprung (ca.)';

  @override
  String get todayEstimatesOnly => 'Nur Schätzungen. Keine Verhütungsmethode.';

  @override
  String todayDayCount(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days Tage',
      one: '1 Tag',
    );
    return '$_temp0';
  }

  @override
  String get todayConfLearning => 'Lernt noch';

  @override
  String get todayConfLow => 'Geringe Sicherheit';

  @override
  String get todayConfGood => 'Gute Sicherheit';

  @override
  String get todayConfHigh => 'Hohe Sicherheit';

  @override
  String get todayNextPeriod => 'Nächste Periode';

  @override
  String todayMostLikely(String date) {
    return 'Am wahrscheinlichsten: $date';
  }

  @override
  String todayNextSem(
    String from,
    String to,
    String likely,
    String confidence,
  ) {
    return 'Nächste Periode wahrscheinlich zwischen $from und $to, am wahrscheinlichsten $likely. $confidence.';
  }

  @override
  String get todayEnergyModeNote =>
      'Der Energiemodus ist an, daher zeigt Heute kein einzelnes Datum.';

  @override
  String get todayHowEstimate => 'So schätzen wir';

  @override
  String get todayHowLumaEstimates => 'So schätzt Petaly';

  @override
  String todayWhyLearning(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other:
          'Basierend auf deiner eingestellten Zykluslänge ($days Tage). Trag deine nächste Periode ein, dann lernt Petaly deinen Rhythmus.',
      one: 'Basierend auf deiner eingestellten Zykluslänge (1 Tag). Trag deine nächste Periode ein, dann lernt Petaly deinen Rhythmus.',
    );
    return '$_temp0';
  }

  @override
  String todaySpanRange(int from, int to) {
    String _temp0 = intl.Intl.pluralLogic(
      to,
      locale: localeName,
      other: '$from–$to Tage',
      one: '$from–$to Tag',
    );
    return '$_temp0';
  }

  @override
  String todayWhyVaries(int n, String span) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other:
          'Deine letzten $n Zyklen dauerten $span, deshalb ist das Fenster breiter. Das ist häufig und wird genauer, je mehr du einträgst.',
      one:
          'Dein letzter Zyklus dauerte $span, deshalb ist das Fenster breiter. Das ist häufig und wird genauer, je mehr du einträgst.',
    );
    return '$_temp0';
  }

  @override
  String todayWhyFewBased(int n, String span) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Basierend auf $n eingetragenen Zyklen ($span).',
      one: 'Basierend auf 1 eingetragenen Zyklus ($span).',
    );
    return '$_temp0';
  }

  @override
  String todayWhyFewMore(int more) {
    String _temp0 = intl.Intl.pluralLogic(
      more,
      locale: localeName,
      other: 'Trag noch $more ein, um sie zu schärfen.',
      one: 'Trag noch 1 ein, um sie zu schärfen.',
    );
    return '$_temp0';
  }

  @override
  String todayWhySteady(int n, String span) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Basierend auf deinen letzten $n Zyklen ($span).',
      one: 'Basierend auf deinem letzten Zyklus ($span).',
    );
    return '$_temp0';
  }

  @override
  String get todayExpOwnTitle => 'Aus deinen eigenen Perioden';

  @override
  String get todayExpOwnBody =>
      'Wir bilden den Durchschnitt deiner letzten 6 Zyklen. Bis dahin nutzen wir die Zykluslänge, die du gewählt hast.';

  @override
  String get todayExpWindowTitle => 'Ein Fenster, kein einzelner Tag';

  @override
  String get todayExpWindowBody =>
      'Zyklen verschieben sich um ein paar Tage, deshalb zeigen wir die Tage, an denen deine Periode wahrscheinlich beginnt. Je mehr deine Zyklen schwanken, desto breiter ist das Fenster.';

  @override
  String get todayExpSureTitle => 'Wie sicher wir sind';

  @override
  String get todayExpSureBody =>
      'Lernt noch: noch kein vollständiger Zyklus. Gering: 1–2 Zyklen oder stark schwankende Zyklen. Gut und hoch: 3 oder mehr gleichmäßige Zyklen.';

  @override
  String get todayExpLearnTitle => 'Es lernt mit jedem Eintrag';

  @override
  String get todayExpLearnBody =>
      'Jede eingetragene Periode aktualisiert das Fenster sofort.';

  @override
  String get todayExpDisclaimer =>
      'Nur Schätzungen, keine medizinische Beratung und keine Verhütungsmethode.';

  @override
  String get todayPlanTitle => 'Dein Tagesplan';

  @override
  String get todayPlanEnergyQ => 'Wie ist deine Energie?';

  @override
  String get todayPlanLow => 'Niedrig';

  @override
  String get todayPlanSteady => 'Stabil';

  @override
  String get todayPlanHigh => 'Hoch';

  @override
  String todayPlanMove(int minutes) {
    return 'Bewegung · $minutes Min.';
  }

  @override
  String get todayPlanMeal => 'Essensidee';

  @override
  String get todayPlanCare => 'Selbstfürsorge';

  @override
  String todayPlanSwap(String title) {
    return 'Tauschen: $title';
  }

  @override
  String get todayPlanStop => 'Hör auf, wenn etwas wehtut.';

  @override
  String get todayPlanUndone => 'Als offen markieren';

  @override
  String get todayPlanDone => 'Als erledigt markieren';

  @override
  String get todayIdeaMoveStrollTitle => 'Ein leichter Spaziergang draußen';

  @override
  String get todayIdeaMoveStrollSteps =>
      'Wähle eine flache Strecke. Geh in entspanntem Tempo und werde in den letzten Minuten langsamer.';

  @override
  String get todayIdeaMoveChairTitle => 'Sanfte Mobilität im Sitzen';

  @override
  String get todayIdeaMoveChairSteps =>
      'Setz dich bequem hin, kreise die Schultern und die Knöchel. Wechsle langsames Marschieren im Sitzen mit Pausen ab.';

  @override
  String get todayIdeaMoveLoopTitle => 'Deine Runde durchs Viertel';

  @override
  String get todayIdeaMoveLoopSteps =>
      'Beginne mit einem lockeren Gang. Werde schneller, bis es sich angenehm anfühlt, und lass es langsam ausklingen.';

  @override
  String get todayIdeaMoveStretchTitle => 'Eine Dehnpause im Stehen';

  @override
  String get todayIdeaMoveStretchSteps =>
      'Marschiere sanft auf der Stelle. Wechsle Seitdehnungen und sanfte Wadendehnungen ab, mit kurzen Pausen dazwischen.';

  @override
  String get todayIdeaMoveBriskTitle => 'Intervalle mit zügigem Gehen';

  @override
  String get todayIdeaMoveBriskSteps =>
      'Geh locker, um dich aufzuwärmen. Wechsle eine Minute zügiges Gehen mit einer Minute lockerem Tempo ab. Lass es langsam ausklingen.';

  @override
  String get todayIdeaMoveCircuitTitle => 'Ein Zirkel im Wohnzimmer';

  @override
  String get todayIdeaMoveCircuitSteps =>
      'Wärm dich mit lockerem Marschieren auf. Wechsle Aufstehen vom Stuhl, Liegestütze an der Wand und Seitschritte ab, mit Pausen zwischen den Runden.';

  @override
  String get todayIdeaMealChickpeaTitle => 'Zitronen-Kichererbsen-Bowl';

  @override
  String get todayIdeaMealChickpeaSteps =>
      'Spül die Kichererbsen ab und schneide die Gurke in Scheiben. Mit gekochtem Reis, Zitronensaft und Olivenöl vermengen.';

  @override
  String get todayIdeaMealOatsTitle => 'Haferflocken mit Erdnussbutter';

  @override
  String get todayIdeaMealOatsSteps =>
      'Haferflocken in Wasser köcheln lassen, bis sie weich sind. Erdnussbutter einrühren und mit Bananenscheiben belegen.';

  @override
  String get todayIdeaMealLentilTitle => 'Linsen-Tomaten-Toast';

  @override
  String get todayIdeaMealLentilSteps =>
      'Gekochte Linsen mit gehackten Tomaten erwärmen. Auf geröstetes Brot geben und frische Kräuter dazu.';

  @override
  String get todayIdeaMealAvocadoTitle => 'Avocado-Limetten-Toast';

  @override
  String get todayIdeaMealAvocadoSteps =>
      'Avocado mit Limettensaft zerdrücken. Auf Toast streichen und mit Tomatenscheiben belegen.';

  @override
  String get todayIdeaMealYogurtTitle => 'Joghurt-Beeren-Bowl';

  @override
  String get todayIdeaMealYogurtSteps =>
      'Naturjoghurt in eine Schüssel geben. Beeren, Haferflocken und etwas Zimt dazu.';

  @override
  String get todayIdeaMealTunaTitle => 'Thunfisch-Gurken-Wrap';

  @override
  String get todayIdeaMealTunaSteps =>
      'Thunfisch aus der Dose mit Zitronensaft und Olivenöl mischen. Gurkenscheiben dazu und in eine Tortilla rollen.';

  @override
  String get todayIdeaCareOutsideTitle => 'Eine ruhige Minute draußen';

  @override
  String get todayIdeaCareOutsideSteps =>
      'Geh nach draußen oder setz dich ans Fenster. Achte auf drei Geräusche um dich herum und lass die Schultern sinken.';

  @override
  String get todayIdeaCareEveningTitle => 'Plane einen erholsamen Abend';

  @override
  String get todayIdeaCareEveningSteps =>
      'Wähle eine Zeit zum Runterkommen. Leg dir etwas Wohltuendes zum Lesen bereit und dimme ein Licht in der Nähe.';

  @override
  String get todayIdeaCarePauseTitle => 'Eine Pause zwischen Aufgaben';

  @override
  String get todayIdeaCarePauseSteps =>
      'Leg dein Handy weg, setz dich bequem hin und gönn dir eine Minute, bevor du die nächste Aufgabe beginnst.';

  @override
  String get todayPregJournal => 'Dein Schwangerschaftstagebuch';

  @override
  String get todayPregDueToday => 'Dein errechneter Termin ist heute';

  @override
  String get todayPregTimeline => 'Dein Schwangerschaftsverlauf';

  @override
  String todayPregDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Noch $days Tage bis zu deinem Termin',
      one: 'Noch 1 Tag bis zu deinem Termin',
    );
    return '$_temp0';
  }

  @override
  String todayPregDueDate(String date) {
    return 'Errechneter Termin · $date';
  }

  @override
  String get todayPregDueHelp => 'Errechneter Termin';

  @override
  String get todayPregAddDue => 'Errechneten Termin hinzufügen';

  @override
  String get todayPregEditDue => 'Termin bearbeiten';

  @override
  String get todayPregClear => 'Datum löschen';

  @override
  String get calGoToday => 'Zu heute springen';

  @override
  String get calMonth => 'Monat';

  @override
  String get calYear => 'Jahr';

  @override
  String get calPrevMonth => 'Vorheriger Monat';

  @override
  String get calNextMonth => 'Nächster Monat';

  @override
  String get calPrevYear => 'Vorheriges Jahr';

  @override
  String get calNextYear => 'Nächstes Jahr';

  @override
  String get calPredictionsUpdated => 'Vorhersagen aktualisiert';

  @override
  String get calSaveError =>
      'Deine Periodentage konnten nicht gespeichert werden. Versuch es noch einmal.';

  @override
  String get calLegendPredicted => 'Erwartete Periode';

  @override
  String get calLegendPossible => 'Möglicher Beginn (breites Fenster)';

  @override
  String get calPredictedEst => 'Erwartete Periode (Schätzung)';

  @override
  String calCycleDay(int day) {
    return 'Zyklustag $day';
  }

  @override
  String get calPeriodStarted => 'Periode begonnen';

  @override
  String calFlow(String flow) {
    return 'Blutung: $flow';
  }

  @override
  String calOvulationTest(String result) {
    return 'Ovulationstest: $result';
  }

  @override
  String calPregnancyTest(String result) {
    return 'Schwangerschaftstest: $result';
  }

  @override
  String calWater(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Gläser Wasser',
      one: '1 Glas Wasser',
    );
    return '$_temp0';
  }

  @override
  String get calFutureEmpty =>
      'Du kannst diesen Tag eintragen, wenn er da ist.';

  @override
  String get calNothingLogged => 'Keine Symptome oder Aktivitäten eingetragen.';

  @override
  String get calLogDay => 'Diesen Tag eintragen';

  @override
  String get calEditDay => 'Diesen Tag bearbeiten';

  @override
  String get calStatPeriodDays => 'Eingetragene Periodentage';

  @override
  String get calStatCycles => 'Erfasste Zyklen';

  @override
  String get calNoDataBanner =>
      'Trag deine letzte Periode ein, um Vorhersagen zu sehen.';

  @override
  String get calTapDays =>
      'Tippe auf die Tage, an denen du deine Periode hattest.';

  @override
  String calDaysSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tage ausgewählt',
      one: '1 Tag ausgewählt',
    );
    return '$_temp0';
  }

  @override
  String get calSaving => 'Wird gespeichert…';

  @override
  String get calFooterHint =>
      'Tippe auf einen Tag, um ihn zu bearbeiten. Zukünftige Tage kannst du noch nicht eintragen.';

  @override
  String get calSemSeparator => ', ';

  @override
  String get calSemLogged => 'Periode eingetragen';

  @override
  String get calSemPredicted => 'erwartete Periode';

  @override
  String get calSemPossible => 'Periode kann beginnen';

  @override
  String get calSemFertile => 'geschätztes fruchtbares Fenster';

  @override
  String get calSemOvulation => 'geschätzter Eisprung';

  @override
  String get calSemToday => 'heute';

  @override
  String get calSemHasLog => 'hat einen Eintrag';

  @override
  String get calSemUnavailable => 'nicht verfügbar';

  @override
  String get insNeeds3 => 'Braucht 3 Zyklen';

  @override
  String get insVeryRegular => 'Sehr regelmäßig';

  @override
  String get insFairlyRegular => 'Ziemlich regelmäßig';

  @override
  String get insIrregular => 'Unregelmäßig';

  @override
  String get insAvgCycle => 'Ø Zykluslänge';

  @override
  String get insPeriodSetting => 'Periodenlänge (Einstellung)';

  @override
  String get insAvgPeriod => 'Ø Periodenlänge';

  @override
  String get insCyclesLogged => 'Eingetragene Zyklen';

  @override
  String get insRegularity => 'Regelmäßigkeit';

  @override
  String insUnitDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tage',
      one: 'Tag',
    );
    return '$_temp0';
  }

  @override
  String get insLog2 => 'Trag 2 Perioden ein, um deine Zykluslänge zu sehen.';

  @override
  String get insUntilThen =>
      'Bis dahin stammen die Zahlen oben aus deinen Einstellungen.';

  @override
  String get insTopSymptoms => 'Häufigste Symptome';

  @override
  String get insSymptomsEmpty =>
      'Trag ein paar Tage lang deine Symptome ein, um Muster zu sehen.';

  @override
  String get insTopMoods => 'Häufigste Stimmungen';

  @override
  String get insMoodsEmpty =>
      'Trag ein paar Tage lang deine Stimmung ein, um Muster zu sehen.';

  @override
  String insDaySoFar(int day) {
    return 'Bisher Tag $day';
  }

  @override
  String get insYourCycles => 'Deine Zyklen';

  @override
  String get insShowFewer => 'Weniger anzeigen';

  @override
  String get insSeeAll => 'Alle anzeigen';

  @override
  String get insDashHint =>
      'Jeder Strich ist ein Tag. Dunkelrosa Striche sind Periodentage.';

  @override
  String insSemPeriodDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Periodentage',
      one: '1 Periodentag',
    );
    return '$_temp0';
  }

  @override
  String get insPeriodLength => 'Periodenlänge';

  @override
  String insPeriodsLast(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Deine Periode dauert im Schnitt $days Tage',
      one: 'Deine Periode dauert im Schnitt 1 Tag',
    );
    return '$_temp0';
  }

  @override
  String get msgReview => 'Deinen Eintrag ansehen';

  @override
  String get msgReviewSub =>
      'Öffne die Stimmung und Symptome, die du heute eingetragen hast.';

  @override
  String get msgCheckin => 'Dein täglicher Check-in';

  @override
  String get msgCheckinSub => 'Trag ein, wie du dich heute fühlst.';

  @override
  String get msgCalendar => 'Dein Zykluskalender';

  @override
  String get msgCalendarSub =>
      'Sieh dir frühere Tage an und bearbeite einen Eintrag.';

  @override
  String get msgGuides => 'Ratgeber für deinen Tag';

  @override
  String get msgGuidesSub =>
      'Lies über deinen Kalender, Bewegung und Mahlzeiten.';

  @override
  String get tdAskDefault => 'Warum fühlst du dich heute so? Frag Petaly';

  @override
  String get tdAskPeriodQ =>
      'Was hilft mir, mich während meiner Periode besser zu fühlen?';

  @override
  String get tdLogSymptoms => 'Symptome eintragen';

  @override
  String get tdLoggedToday => 'Heute eingetragen';

  @override
  String get tdSymptomsToExpect => 'Mögliche Symptome';

  @override
  String get tdChanceTitle => 'Schwangerschaftschance heute';

  @override
  String get tdChanceLow => 'Niedrig';

  @override
  String get tdChanceMedium => 'Mittel';

  @override
  String get tdChanceHigh => 'Hoch';

  @override
  String get tdChanceLowBody =>
      'Du bist außerhalb deines geschätzten fruchtbaren Fensters. Die Chance ist geringer, aber nie null.';

  @override
  String get tdChanceHighBody =>
      'Du bist in deinem geschätzten fruchtbaren Fenster. Spermien leben bis zu 5 Tage, die Eizelle etwa 1 Tag nach dem Eisprung.';

  @override
  String get tdStEstimateT => 'Nur eine Schätzung';

  @override
  String get tdStEstimateB =>
      'Diese Tage werden aus deinen Einträgen geschätzt und können falsch sein. Petaly ist kein Verhütungsmittel.';

  @override
  String get tdStMen1T => 'Während deiner Periode';

  @override
  String get tdStMen1B =>
      'Krämpfe, wenig Energie und Rückenschmerzen sind in den ersten Tagen häufig, während die Gebärmutter ihre Schleimhaut abstößt.';

  @override
  String get tdStMen2T => 'Was helfen kann';

  @override
  String get tdStMen2B =>
      'Wärme auf dem Bauch, sanfte Bewegung, genug Wasser und eisenreiche Kost wie Linsen oder Spinat.';

  @override
  String get tdStMen3T => 'Wann zum Arzt';

  @override
  String get tdStMen3B =>
      'Wenn du mehrere Stunden lang jede Stunde eine Binde oder einen Tampon durchnässt, starke Schmerzen hast oder dich schwach fühlst, sprich mit einer Ärztin oder einem Arzt.';

  @override
  String get tdStFol1T => 'Die Energie kommt zurück';

  @override
  String get tdStFol1B =>
      'Nach der Periode steigt das Östrogen. Viele fühlen sich leichter, konzentrierter und geselliger.';

  @override
  String get tdStFol2T => 'Haut und Stimmung';

  @override
  String get tdStFol2B =>
      'In dieser Phase wirkt die Haut oft klarer und die Stimmung stabiler.';

  @override
  String get tdStFol3T => 'Nutze die Zeit';

  @override
  String get tdStFol3B =>
      'Eine gute Zeit für eine neue Gewohnheit oder ein intensiveres Training, wenn dir danach ist.';

  @override
  String get tdStFer1T => 'Deine fruchtbaren Tage';

  @override
  String get tdStFer1B =>
      'Der Ausfluss kann klarer und glitschiger werden, und die Lust kann steigen.';

  @override
  String get tdStFer2T => 'Kleine Zeichen';

  @override
  String get tdStFer2B =>
      'Manche spüren leichte Blähungen, empfindliche Brüste oder ein kurzes Ziehen auf einer Seite des Unterbauchs.';

  @override
  String get tdStOvu1T => 'Rund um den Eisprung';

  @override
  String get tdStOvu1B =>
      'Eine Eizelle wird freigesetzt. Manche spüren ein kurzes Ziehen auf einer Seite des Unterbauchs.';

  @override
  String get tdStOvu2T => 'Zeichen des Körpers';

  @override
  String get tdStOvu2B =>
      'Klarer, dehnbarer Ausfluss ist häufig, danach steigt die Körpertemperatur leicht an.';

  @override
  String get tdStLut1T => 'Vor deiner Periode';

  @override
  String get tdStLut1B =>
      'Progesteron steigt, dann fallen beide Hormone. Blähungen, Heißhunger, empfindliche Brüste und Stimmungsschwankungen sind häufig.';

  @override
  String get tdStLut2T => 'Was helfen kann';

  @override
  String get tdStLut2B =>
      'Regelmäßige Mahlzeiten, weniger Salz und Koffein, guter Schlaf und sanfte Bewegung können PMS lindern.';

  @override
  String get tdStLut3T => 'Wann zum Arzt';

  @override
  String get tdStLut3B =>
      'Wenn Stimmungsschwankungen sehr stark sind oder deinen Alltag stören, sprich mit einer Ärztin oder einem Arzt. Es gibt Hilfe.';

  @override
  String get tdStoryClose => 'Schließen';

  @override
  String get tdStoryNext => 'Weiter';

  @override
  String get tdStoryPrev => 'Zurück';

  @override
  String get tdStoryAsk => 'Petaly dazu fragen';

  @override
  String get tdMyCycles => 'Meine Zyklen';

  @override
  String get tdPrevCycle => 'Länge des letzten Zyklus';

  @override
  String get tdPrevPeriod => 'Länge der letzten Periode';

  @override
  String get tdNormal => 'Normal';

  @override
  String get tdOutside => 'Außerhalb des üblichen Bereichs';

  @override
  String get tdRangesNote =>
      'Übliche Bereiche: Zyklus 21–35 Tage, Periode 2–7 Tage. Nur Information, keine Diagnose.';

  @override
  String get tdCyclesEmpty =>
      'Trage zwei Perioden ein, um hier deine Zykluslänge zu sehen.';

  @override
  String get tdLogPast => 'Frühere Perioden eintragen';

  @override
  String tdAskSymptom(String symptom) {
    return '$symptom heute? Frag Petaly, warum';
  }

  @override
  String tdAskSymptomQ(String symptom) {
    return 'Ich habe heute $symptom eingetragen. Woran kann das liegen und was hilft?';
  }

  @override
  String tdAskPeriod(int day) {
    return 'Tag $day deiner Periode? Frag Petaly, was hilft';
  }

  @override
  String tdStoryOf(int index, int total) {
    return 'Story $index von $total';
  }

  @override
  String get tdGreetMorning => 'Guten Morgen';

  @override
  String get tdGreetAfternoon => 'Guten Tag';

  @override
  String get tdGreetEvening => 'Guten Abend';

  @override
  String tdGreetName(String greeting, String name) {
    return '$greeting, $name';
  }

  @override
  String get tdNoteTitle => 'Petalys Notiz';

  @override
  String get tdFeelTitle => 'Wie fühlst du dich heute?';

  @override
  String get tdFeelSaved => 'Für heute gespeichert';

  @override
  String get tdAskWhy => 'Petaly fragen, warum';

  @override
  String get tdAskPill => 'Frag Petaly, was du willst';

  @override
  String tdCycleDay(int day) {
    return 'Zyklustag $day';
  }

  @override
  String get tdPhaseTrack => 'Deine Zyklusphasen';

  @override
  String get tdPhPeriod => 'Periode';

  @override
  String get tdPhFollicular => 'Follikel';

  @override
  String get tdPhOvulation => 'Eisprung';

  @override
  String get tdPhLuteal => 'Luteal';

  @override
  String get ttcFertileTitle => 'Dein fruchtbares Fenster ist offen';

  @override
  String get ttcFertileBody =>
      'Das sind deine besten Tage. Ovulationstests zeigen den Hormonanstieg 24 bis 36 Stunden vor dem Eisprung.';

  @override
  String get ttcSoonBody =>
      'Beginne ein paar Tage vorher mit Ovulationstests, jeden Tag zur gleichen Zeit.';

  @override
  String get ttcTestInBody =>
      'Tests sind ab dem Tag, an dem deine Periode fällig ist, am zuverlässigsten, es sei denn, sie kommt vorher.';

  @override
  String get ttcTestNow => 'Du kannst jetzt einen Schwangerschaftstest machen';

  @override
  String get ttcTestNowBody =>
      'Deine Periode ist fällig. Die meisten Tests sind ab heute zuverlässig, Morgenurin gibt das klarste Ergebnis.';

  @override
  String get ttcPositiveTitle => 'Ein positiver Schwangerschaftstest?';

  @override
  String get ttcPositiveBody =>
      'Herzlichen Glückwunsch! Auch eine schwache Linie bedeutet meist schwanger. Vereinbare einen Termin zur Bestätigung und lass Petaly deine Schwangerschaft begleiten.';

  @override
  String get ttcSwitch => 'Zum Schwangerschaftsmodus wechseln';

  @override
  String get ttcLogOvu => 'Ovulationstest eintragen';

  @override
  String get ttcLogPreg => 'Schwangerschaftstest eintragen';

  @override
  String get ttcStripTitle => 'Ovulationstest ablesen';

  @override
  String get ttcStripHint =>
      'Schieb den Regler, bis die Testlinie wie auf deinem Streifen aussieht.';

  @override
  String get ttcControl => 'Kontrolllinie';

  @override
  String get ttcTestLine => 'Testlinie';

  @override
  String get ttcStripNeg => 'Heller als die Kontrolllinie: negativ.';

  @override
  String get ttcStripClose =>
      'Fast so dunkel: Dein Anstieg beginnt vielleicht. Teste heute später noch einmal.';

  @override
  String get ttcStripPos =>
      'Genauso dunkel oder dunkler: positiv. Der Eisprung ist in den nächsten 24 bis 36 Stunden wahrscheinlich.';

  @override
  String get ttcStripDone => 'Fertig';

  @override
  String get ttcReadStrip => 'Streifen ablesen';

  @override
  String ttcSoonTitle(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Fruchtbares Fenster in $days Tagen',
      one: 'Fruchtbares Fenster ab morgen',
    );
    return '$_temp0';
  }

  @override
  String ttcTestIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Schwangerschaftstest in $days Tagen',
      one: 'Schwangerschaftstest ab morgen',
    );
    return '$_temp0';
  }

  @override
  String ttcTests(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Ovulationstests in diesem Zyklus',
      one: '1 Ovulationstest in diesem Zyklus',
      zero: 'Noch kein Ovulationstest in diesem Zyklus',
    );
    return '$_temp0';
  }

  @override
  String ttcLhPositive(String date) {
    return 'Positiv am $date. Der Eisprung folgt meist innerhalb von 1 bis 2 Tagen (Schätzung).';
  }

  @override
  String get wrTitle => 'Dein Wochenbericht';

  @override
  String get wrLockedBody =>
      'Jede Woche liest Petaly deine Einträge und schreibt eine kurze, persönliche Zusammenfassung: was sich verändert hat, was auffiel, und einen Tipp für die kommende Woche.';

  @override
  String get wrCreate => 'Bericht schreiben';

  @override
  String get wrWriting => 'Petaly schreibt deinen Bericht…';

  @override
  String get wrNotEnough =>
      'Trag diese Woche mindestens 2 Tage ein, um deinen Bericht zu bekommen.';

  @override
  String get wrUpdate => 'Bericht aktualisieren';

  @override
  String get wrNote =>
      'Von einer KI aus deinen Einträgen geschrieben. Nur Information, keine medizinische Beratung.';

  @override
  String wrWeekOf(String date) {
    return 'Woche vom $date';
  }

  @override
  String get wgEmpty => 'Öffne Petaly, um deine Periode einzutragen';

  @override
  String get wgUpdate => 'Öffne Petaly zum Aktualisieren';

  @override
  String get wgPeriodToday => 'Periode kann heute beginnen';

  @override
  String get wgDiscreetToday => 'Nächstes: heute';

  @override
  String get wgEnergy => 'Plane deinen Tag nach deiner Energie';

  @override
  String get wgName => 'Dein Zyklus heute';

  @override
  String get wgDescription =>
      'Zyklustag, Phase und nächste Periode auf einen Blick.';

  @override
  String wgDay(int day) {
    return 'Tag $day';
  }

  @override
  String wgPeriodIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Periode in $days Tagen',
      one: 'Periode in 1 Tag',
    );
    return '$_temp0';
  }

  @override
  String wgDiscreetIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Nächstes in $days Tagen',
      one: 'Nächstes in 1 Tag',
    );
    return '$_temp0';
  }

  @override
  String wgPeriodDay(int day) {
    return 'Periode · Tag $day';
  }

  @override
  String wgLate(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Periode $days Tage zu spät',
      one: 'Periode 1 Tag zu spät',
    );
    return '$_temp0';
  }
}
