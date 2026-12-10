// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Norwegian Bokmål (`nb`).
class AppLocalizationsNb extends AppLocalizations {
  AppLocalizationsNb([String locale = 'nb']) : super(locale);

  @override
  String get accTitle => 'Konto og sikkerhetskopi';

  @override
  String get accRowSignedOut => 'Ta sikkerhetskopi av dataene';

  @override
  String get accHeroTitle => 'Hold dataene dine trygge';

  @override
  String get accHeroBody =>
      'Petaly fungerer uten konto, og dataene blir på denne telefonen. Logg inn for å ha en privat sikkerhetskopi og få alt tilbake på en ny telefon.';

  @override
  String get accPrivacy =>
      'Bare kontoen din kan lese sikkerhetskopien, og du kan slette den når som helst.';

  @override
  String get accApple => 'Fortsett med Apple';

  @override
  String get accGoogle => 'Fortsett med Google';

  @override
  String get accOr => 'eller';

  @override
  String get accEmailHint => 'E-posten din';

  @override
  String get accSendLink => 'Send meg en påloggingslenke';

  @override
  String get accEmailInvalid => 'Skriv inn en gyldig e-postadresse.';

  @override
  String get accSentTitle => 'Sjekk e-posten din';

  @override
  String get accResend => 'Send på nytt';

  @override
  String get accUseOther => 'Bruk en annen e-post';

  @override
  String get accBackupTitle => 'Sikkerhetskopi';

  @override
  String get accNever => 'Ikke sikkerhetskopiert ennå';

  @override
  String get accSaving => 'Tar sikkerhetskopi…';

  @override
  String get accFailed =>
      'Sikkerhetskopien mislyktes. Sjekk tilkoblingen og prøv igjen.';

  @override
  String get accAuto => 'Automatisk sikkerhetskopi';

  @override
  String get accAutoHint => 'Noen sekunder etter hver endring.';

  @override
  String get accBackUpNow => 'Ta sikkerhetskopi nå';

  @override
  String get accRestore => 'Gjenopprett fra sikkerhetskopi';

  @override
  String get accRestoreTitle => 'Gjenopprette sikkerhetskopien?';

  @override
  String get accRestoreBody =>
      'Dataene på denne telefonen erstattes av sikkerhetskopien i kontoen.';

  @override
  String get accRestoreConfirm => 'Gjenopprett';

  @override
  String get accSignOut => 'Logg ut';

  @override
  String get accSignOutHint => 'Dataene blir på denne telefonen.';

  @override
  String get accDelete => 'Slett konto';

  @override
  String get accDeleteTitle => 'Slette kontoen?';

  @override
  String get accDeleteBody =>
      'Dette sletter kontoen og sikkerhetskopien for godt. Dataene på denne telefonen blir.';

  @override
  String get accDeleted => 'Kontoen din ble slettet.';

  @override
  String get accSignedOutToast =>
      'Logget ut. Dataene er fortsatt på denne telefonen.';

  @override
  String get accRestored => 'Sikkerhetskopien er gjenopprettet.';

  @override
  String get accBackedUp => 'Sikkerhetskopiert.';

  @override
  String get accChoiceTitle => 'Fant en sikkerhetskopi';

  @override
  String get accUseBackup => 'Bruk sikkerhetskopien';

  @override
  String get accKeepPhone => 'Behold dataene på denne telefonen';

  @override
  String get accKeepPhoneHint =>
      'Sikkerhetskopien erstattes av dataene på denne telefonen.';

  @override
  String get accErrUnavailable =>
      'Kontoer er ikke tilgjengelige i denne versjonen.';

  @override
  String get accErrOffline =>
      'Får ikke kontakt. Sjekk internett og prøv igjen.';

  @override
  String get accErrFailed => 'Noe gikk galt. Prøv igjen.';

  @override
  String get accCancel => 'Avbryt';

  @override
  String accSentBody(String email) {
    return 'Vi sendte en påloggingslenke til $email. Åpne den på denne telefonen for å logge inn. Det kan ta et minutt.';
  }

  @override
  String accSignedInAs(String name) {
    return 'Logget inn som $name';
  }

  @override
  String accLast(String time) {
    return 'Siste sikkerhetskopi: $time';
  }

  @override
  String accChoiceBody(String date) {
    return 'Kontoen har en sikkerhetskopi fra $date, og denne telefonen har også data. Hvilke vil du beholde?';
  }

  @override
  String get advTitle => 'Dagens råd';

  @override
  String get advSubtitle => 'Korte, enkle tekster om syklusen og kroppen din.';

  @override
  String get advSearchHint => 'Søk i artikler';

  @override
  String get advClearSearch => 'Tøm søket';

  @override
  String get advAll => 'Alle';

  @override
  String get advSaved => 'Lagret';

  @override
  String get advGettingStarted => 'Kom i gang';

  @override
  String get advSeeAll => 'Se alle';

  @override
  String advSeeAllIn(String section) {
    return 'Se alle i $section';
  }

  @override
  String advFeatured(String category) {
    return 'Utvalgt · $category';
  }

  @override
  String advFeaturedLabel(String title) {
    return 'Utvalgt: $title';
  }

  @override
  String get advRead => 'Les';

  @override
  String advReadingTime(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes min lesing',
    );
    return '$_temp0';
  }

  @override
  String advReadingTimeLong(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minutters lesing',
      one: '1 minutts lesing',
    );
    return '$_temp0';
  }

  @override
  String advArticleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count artikler',
      one: '1 artikkel',
    );
    return '$_temp0';
  }

  @override
  String advNoMatchTitle(String query) {
    return 'Ingen artikler passer til «$query».';
  }

  @override
  String get advNoMatchHint =>
      'Prøv et annet ord, for eksempel kramper, søvn eller eggløsning.';

  @override
  String get advSavedEmptyTitle => 'Ingenting lagret ennå.';

  @override
  String get advSavedEmptyHint =>
      'Trykk på bokmerket øverst i en artikkel for å ta vare på den her til senere.';

  @override
  String get advSaveArticle => 'Lagre artikkel';

  @override
  String get advRemoveSaved => 'Fjern fra lagret';

  @override
  String get advDoctorTitle => 'Når du bør gå til lege';

  @override
  String get advSources => 'Kilder';

  @override
  String get advEducationNote =>
      'Kun til informasjon, ikke medisinske råd. Hvis noe bekymrer deg, snakk med lege eller sykepleier.';

  @override
  String get advKeepReading => 'Les videre';

  @override
  String get advCatCycle => 'Syklusen din';

  @override
  String get advCatPeriods => 'Mens';

  @override
  String get advCatSymptoms => 'Symptomer og kropp';

  @override
  String get advCatFertility => 'Fruktbarhet og barneønske';

  @override
  String get advCatPregnancy => 'Graviditet: det grunnleggende';

  @override
  String get advCatMind => 'Sinn og humør';

  @override
  String get advCatNutrition => 'Kosthold og bevegelse';

  @override
  String get advCatApp => 'Bruke Petaly';

  @override
  String get askTitle => 'Spør Petaly';

  @override
  String get askIntro =>
      'Hvorfor føler du deg slik i dag? Svar basert på dine egne registreringer.';

  @override
  String get askEducation => 'Kun kunnskap, ikke medisinske råd.';

  @override
  String get askSuggestToday => 'Hvorfor føler jeg meg slik i dag?';

  @override
  String get askSuggestTired => 'Hvorfor er jeg så sliten?';

  @override
  String get askSuggestNormal => 'Hva er normalt i syklusen min?';

  @override
  String get askSuggestCravings => 'Hvorfor får jeg søtsug før mensen?';

  @override
  String get askHint => 'Spør om kroppen eller syklusen din…';

  @override
  String get askSend => 'Send';

  @override
  String get askThinking => 'Petaly tenker … det kan ta opptil ett minutt.';

  @override
  String get askConsentTitle => 'Før det første spørsmålet ditt';

  @override
  String get askConsentBody =>
      'For å svare sender Petaly spørsmålet ditt og et sammendrag av registreringene dine (syklusdag og fase, sykluslengder og det du har registrert de siste 7 dagene, som blødning, symptomer, humør og vaner) til en KI-tjeneste drevet av Google. Aldri navnet, notatene, sex eller vekten din. Petaly lagrer ingenting. Svarene er kun kunnskap, ikke medisinske råd.';

  @override
  String get askConsentAgree => 'Jeg godtar';

  @override
  String get askConsentNotNow => 'Ikke nå';

  @override
  String get askLimit =>
      'Du har brukt dagens gratis spørsmål. Kom tilbake i morgen.';

  @override
  String get askErrNotConfigured =>
      'Assistenten er ikke klar ennå. Prøv igjen senere.';

  @override
  String get askErrBusy =>
      'Mange spørsmål akkurat nå. Prøv igjen om et minutt.';

  @override
  String get askErrOffline =>
      'Får ikke kontakt med assistenten. Sjekk tilkoblingen.';

  @override
  String get askErrFailed => 'Noe gikk galt. Prøv igjen.';

  @override
  String get askNewChat => 'Ny samtale';

  @override
  String get askNotSaved => 'Denne samtalen lagres ikke.';

  @override
  String askLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gratis spørsmål igjen i dag',
      one: '1 gratis spørsmål igjen i dag',
    );
    return '$_temp0';
  }

  @override
  String get bdEnergy => 'Energi';

  @override
  String get bdSleep => 'Søvn';

  @override
  String get bdMood => 'Humør';

  @override
  String get bdFromLog => 'Fra loggen din';

  @override
  String get bdEnergyV0 => 'Lavere';

  @override
  String get bdEnergyV1 => 'Stigende';

  @override
  String get bdEnergyV2 => 'På topp';

  @override
  String get bdEnergyV3 => 'Roligere';

  @override
  String get bdSleepV0 => 'Trenger hvile';

  @override
  String get bdSleepV1 => 'God hvile';

  @override
  String get bdSleepV2 => 'Ofte stabil';

  @override
  String get bdSleepV3 => 'Lettere';

  @override
  String get bdMoodV0 => 'Mer innadvendt';

  @override
  String get bdMoodV1 => 'Lysere';

  @override
  String get bdMoodV2 => 'Sosial';

  @override
  String get bdMoodV3 => 'Mer følsom';

  @override
  String get bdEnergyB0 =>
      'Under mensen er hormonene på sitt laveste, og mange føler seg tregere. Rolig bevegelse og jernrik mat kan hjelpe.';

  @override
  String get bdEnergyB1 =>
      'Østrogenet stiger etter mensen. Mange får mer energi og fokus: en fin tid å starte noe nytt.';

  @override
  String get bdEnergyB2 =>
      'Rundt eggløsning når østrogenet toppen. Mange føler seg ekstra energiske og sosiale.';

  @override
  String get bdEnergyB3 =>
      'Progesteronet stiger etter eggløsning. Energien blir ofte roligere, særlig de siste dagene før mensen.';

  @override
  String get bdSleepB0 =>
      'Kramper og hormonendringer kan forstyrre søvnen under mensen. Å legge seg tidligere og litt varme kan hjelpe.';

  @override
  String get bdSleepB1 =>
      'Mange sover godt i denne fasen. Faste leggetider hjelper deg å hvile godt.';

  @override
  String get bdSleepB2 =>
      'Søvnen er ofte stabil rundt eggløsning. Morgenlys hjelper deg å holde rytmen.';

  @override
  String get bdSleepB3 =>
      'Progesteron gjør kroppen litt varmere, så søvnen kan bli lettere før mensen. Et kjøligere rom kan hjelpe.';

  @override
  String get bdMoodB0 =>
      'Mange ønsker mer ro under mensen. Det er en fin tid å senke tempoet og kjenne etter.';

  @override
  String get bdMoodB1 =>
      'Stigende østrogen løfter ofte humøret og motivasjonen. Legg merke til hva som føles lett denne uken.';

  @override
  String get bdMoodB2 =>
      'Mange føler seg tryggere og mer sosiale rundt eggløsning.';

  @override
  String get bdMoodB3 =>
      'Hormonendringer kan gjøre følelser sterkere før mensen. Det er vanlig, og det går over.';

  @override
  String get bdAskEnergy => 'Hvorfor er energien min slik i dag?';

  @override
  String get bdAskSleep => 'Hvorfor endrer søvnen seg gjennom syklusen?';

  @override
  String get bdAskMood => 'Hvorfor endrer humøret seg gjennom syklusen?';

  @override
  String get cvPredicted => 'Forventet';

  @override
  String get cvFertile => 'Fruktbar';

  @override
  String get cvMayStart => 'Kan starte';

  @override
  String get cvEstimates =>
      'Forventede dager, fruktbart vindu og eggløsning er anslag.';

  @override
  String get appName => 'Petaly';

  @override
  String get commonContinue => 'Fortsett';

  @override
  String get commonDone => 'Ferdig';

  @override
  String get commonCancel => 'Avbryt';

  @override
  String get commonSave => 'Lagre';

  @override
  String get commonBack => 'Tilbake';

  @override
  String get commonClose => 'Lukk';

  @override
  String get commonSkipForNow => 'Hopp over nå';

  @override
  String get commonGotIt => 'Skjønner';

  @override
  String get commonTryAgain => 'Prøv igjen.';

  @override
  String get commonToday => 'I dag';

  @override
  String get settingsLanguage => 'Språk';

  @override
  String get settingsLanguageSystem => 'Telefonens språk';

  @override
  String get settingsLanguageSheetTitle => 'Velg språk';

  @override
  String settingsLanguageSystemHint(String language) {
    return 'Følger telefonen: $language';
  }

  @override
  String get logPrevDay => 'Forrige dag';

  @override
  String get logNextDay => 'Neste dag';

  @override
  String logCycleDay(int day) {
    return 'Syklusdag $day';
  }

  @override
  String get logSearchHint => 'Søk i symptomer, humør, tester…';

  @override
  String get logSearchClear => 'Tøm søket';

  @override
  String logNoMatch(String query) {
    return 'Ingen treff for «$query». Prøv et annet ord.';
  }

  @override
  String get logCategories => 'Kategorier';

  @override
  String get logEdit => 'Rediger';

  @override
  String get logEditCategories => 'Rediger kategorier';

  @override
  String get logSaveDay => 'Lagre dagen';

  @override
  String get logSavedToday => 'Lagret for i dag.';

  @override
  String logSavedOn(String date) {
    return 'Lagret: $date.';
  }

  @override
  String get logSaveDayError => 'Kunne ikke lagre denne dagen. Prøv igjen.';

  @override
  String get logSaveStorageError =>
      'Kunne ikke lagre. Telefonen kan være full. Frigjør litt plass og prøv igjen.';

  @override
  String get logCatPeriod => 'Mens';

  @override
  String get logCatMood => 'Humør';

  @override
  String get logCatSymptoms => 'Symptomer';

  @override
  String get logCatDischarge => 'Utflod';

  @override
  String get logCatSex => 'Sex og sexlyst';

  @override
  String get logCatActivity => 'Fysisk aktivitet';

  @override
  String get logCatTests => 'Tester';

  @override
  String get logCatPills => 'Piller';

  @override
  String get logCatWater => 'Vann';

  @override
  String get logCatWeight => 'Vekt';

  @override
  String get logCatTemperature => 'Basaltemperatur';

  @override
  String get logCatNotes => 'Notater';

  @override
  String get logKwPeriod => 'blødning startet';

  @override
  String get logKwWater => 'drikke glass';

  @override
  String get logKwWeight => 'kg lb';

  @override
  String get logKwTemperature => 'kroppstemperatur temperatur';

  @override
  String get logKwTests => 'eggløsning graviditet test';

  @override
  String get logKwPills => 'legg til p-pille';

  @override
  String get logPeriodStarted => 'Mensen startet denne dagen';

  @override
  String get logOvulationTest => 'Resultat av eggløsningstest';

  @override
  String get logPregnancyTest => 'Resultat av graviditetstest';

  @override
  String get logWaterServing => '1 glass = 250 ml';

  @override
  String get logWaterLess => 'Ett glass mindre';

  @override
  String get logWaterMore => 'Ett glass mer';

  @override
  String logWaterGoal(int goal) {
    String _temp0 = intl.Intl.pluralLogic(
      goal,
      locale: localeName,
      other: '/ $goal glass',
      one: '/ 1 glass',
    );
    return '$_temp0';
  }

  @override
  String logWaterValue(int count, int goal) {
    String _temp0 = intl.Intl.pluralLogic(
      goal,
      locale: localeName,
      other: '$count av $goal glass',
      one: '$count av 1 glass',
    );
    return '$_temp0';
  }

  @override
  String get logWeightPrompt => 'Registrer vekten din';

  @override
  String get logWeightPicker => 'Vekten din';

  @override
  String get logTempPrompt => 'Registrer temperaturen din';

  @override
  String get logClearWeight => 'Fjern vekten';

  @override
  String get logEditWeight => 'Endre vekten';

  @override
  String get logClearTemp => 'Fjern basaltemperaturen';

  @override
  String get logEditTemp => 'Endre basaltemperaturen';

  @override
  String get logUnitKg => 'kg';

  @override
  String get logUnitLb => 'lb';

  @override
  String get logBirthControl => 'P-pille';

  @override
  String get logOtherPills => 'Andre piller';

  @override
  String get logAddPill => 'Legg til pille';

  @override
  String get logEditPills => 'Rediger piller';

  @override
  String get logNotesHintToday => 'Noe mer om i dag?';

  @override
  String get logNotesHintDay => 'Noe mer om denne dagen?';

  @override
  String get logLayoutHint =>
      'Dra for å endre rekkefølgen. Slå av det du ikke følger med på.';

  @override
  String logReorder(String category) {
    return 'Flytt $category';
  }

  @override
  String get logAlwaysOn => 'Alltid på';

  @override
  String logShowCategory(String category) {
    return 'Vis $category';
  }

  @override
  String get logResetDefault => 'Tilbakestill';

  @override
  String get logPillsHint =>
      'Vitaminer, jern, smertestillende… Legg til dem du tar, og huk dem av i loggen.';

  @override
  String get logPillName => 'Navn på pillen';

  @override
  String get logPillDuplicate => 'Denne pillen er allerede i listen din.';

  @override
  String get logNoPills => 'Ingen piller ennå.';

  @override
  String logRemovePill(String pill) {
    return 'Fjern $pill';
  }

  @override
  String get remPatterns => 'Symptomvarsel';

  @override
  String get remPatternsHint =>
      'Morgenen et symptom du ofte registrerer kan komme tilbake (fra mønstrene dine).';

  @override
  String get notifPatternBody =>
      'Du registrerer det ofte på dette tidspunktet i syklusen. Planlegg noe godt for deg selv i dag.';

  @override
  String get ciGood => '😊 Bra';

  @override
  String get ciOkay => '😐 Grei';

  @override
  String get ciLow => '😔 Lav';

  @override
  String notifPatternTitle(String symptom) {
    return '$symptom kan komme tilbake i dag';
  }

  @override
  String get hlRowHint => 'Søvn, skritt og vekt';

  @override
  String get hlIntro =>
      'Koble til for å se søvn og skritt ved siden av syklusen, og legge vekten inn automatisk. Petaly bare leser disse dataene. De blir på telefonen, med mindre du slår på sikkerhetskopi i kontoen din.';

  @override
  String get hlConnect => 'Koble til';

  @override
  String get hlConnected => 'Tilkoblet';

  @override
  String get hlDisconnect => 'Koble fra';

  @override
  String get hlRevokeNote =>
      'For å fjerne tilgangen helt, åpne helseinnstillingene på telefonen.';

  @override
  String get hlDenied =>
      'Tilgang ble ikke gitt. Du kan tillate det i helseinnstillingene.';

  @override
  String get hlUnavailable =>
      'Helsedata er ikke tilgjengelig på denne telefonen. På Android: installer Health Connect.';

  @override
  String get hlCardTitle => 'Fra helsedataene dine';

  @override
  String get hlNoData => 'Ingen søvn eller skritt registrert i dag ennå.';

  @override
  String hlSleep(int hours, int minutes) {
    return '$hours t $minutes min søvn';
  }

  @override
  String hlSteps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count skritt',
      one: '1 skritt',
    );
    return '$_temp0';
  }

  @override
  String hlWeightsAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vekter lagt til',
      one: '1 vekt lagt til',
    );
    return '$_temp0';
  }

  @override
  String get ins2AvgCycle => 'Gjennomsnittlig sykluslengde';

  @override
  String get ins2AvgPeriod => 'Gjennomsnittlig menslengde';

  @override
  String get ins2Variation => 'Variasjon i sykluslengde';

  @override
  String get ins2Regular => 'Regelmessig';

  @override
  String get ins2Irregular => 'Uregelmessig';

  @override
  String get ins2NeedMore => 'Trenger 3 sykluser';

  @override
  String get ins2InfoCycle =>
      'En syklus varer fra første mensdag til dagen før neste mens. For voksne er 21 til 35 dager vanlig, og den kan endre seg litt fra måned til måned.';

  @override
  String get ins2InfoPeriod =>
      'Blødningen varer vanligvis 2 til 7 dager. Mens som varer over 7 dager, eller som er svært kraftig, er verdt å nevne for en lege.';

  @override
  String get ins2InfoVariation =>
      'Forskjellen mellom den lengste og korteste syklusen din i det siste. Opptil 7 dager regnes som regelmessig. Stress, reiser, sykdom eller vektendringer kan påvirke den.';

  @override
  String get ins2GotIt => 'Skjønner';

  @override
  String get ins2Trends => 'Syklusutvikling';

  @override
  String get ins2TrendEmpty =>
      'Registrer 2 menstruasjoner for å se hvordan sykluslengden endrer seg.';

  @override
  String get ins2Band => 'Vanlig område (21–35 dager)';

  @override
  String get ins2LegOvulation => 'Eggløsning';

  @override
  String get ins2Last3 => 'Siste 3';

  @override
  String get ins2All => 'Alle';

  @override
  String get ins2History => 'Sykluslogg';

  @override
  String get ins2Report => 'Rapport til legen';

  @override
  String get ins2ReportBody =>
      'En tydelig oversikt over syklusene og symptomene dine til neste legetime.';

  @override
  String get ins2ReportCta => 'Lag rapport';

  @override
  String get ins2AskTitle => 'Spørsmål om syklusen din?';

  @override
  String get ins2AskBody => 'Petaly forklarer dine egne mønstre med enkle ord.';

  @override
  String get repPreview => 'Forhåndsvisning';

  @override
  String get repShare => 'Del PDF';

  @override
  String get repTitle => 'Syklusrapport';

  @override
  String get repSummary => 'Sammendrag';

  @override
  String get repCycles => 'Sykluser';

  @override
  String get repColStart => 'Start';

  @override
  String get repColCycle => 'Syklus';

  @override
  String get repColPeriod => 'Mens';

  @override
  String get repInProgress => 'pågår';

  @override
  String get repSymptoms => 'Mest registrerte symptomer';

  @override
  String get repMoods => 'Mest registrerte humør';

  @override
  String get repNone => 'Ingenting registrert ennå.';

  @override
  String get repDisclaimer =>
      'Laget med Petaly fra brukerens egne registreringer. Prognoser er anslag. Denne rapporten er ikke en diagnose.';

  @override
  String get repNoData => 'Registrer minst én mens for å lage en rapport.';

  @override
  String get repError => 'Kunne ikke lage rapporten. Prøv igjen.';

  @override
  String ins2Based(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Basert på $count registrerte sykluser',
      one: 'Basert på 1 registrert syklus',
      zero: 'Registrer mensen for å se innsikt',
    );
    return '$_temp0';
  }

  @override
  String ins2VarDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dager',
      one: '1 dag',
      zero: 'Ingen variasjon',
    );
    return '$_temp0';
  }

  @override
  String ins2TrendAllIn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'De siste $count hele syklusene dine var innenfor vanlig område.',
      one: 'Den siste hele syklusen din var innenfor vanlig område.',
    );
    return '$_temp0';
  }

  @override
  String ins2TrendSomeOut(int out, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      out,
      locale: localeName,
      other:
          '$out av de siste $total syklusene var utenfor vanlig område. Hvis det gjentar seg, snakk med en lege.',
      one:
          '1 av de siste $total syklusene var utenfor vanlig område. Det kan skje; hvis det gjentar seg, snakk med en lege.',
    );
    return '$_temp0';
  }

  @override
  String repCoverage(String from, String to) {
    return 'Periode: $from – $to';
  }

  @override
  String repCreated(String date) {
    return 'Laget $date';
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
      other: '$count ganger · syklusdag $from–$to',
      one: '1 gang · syklusdag $from',
    );
    return '$_temp0';
  }

  @override
  String get insCycleSetting => 'Sykluslengde (innstilling)';

  @override
  String get iv3Typical => 'Din typiske syklus';

  @override
  String get iv3Cycle => 'Syklus';

  @override
  String get iv3Period => 'Mens';

  @override
  String get iv3Variation => 'Variasjon';

  @override
  String get iv3Glance => 'Syklusen din med ett blikk';

  @override
  String get iv3GlanceNote =>
      'Ut fra gjennomsnittssyklusen din. Fruktbare dager og eggløsning er anslag.';

  @override
  String get iv3ByPhase => 'Hvordan du har det gjennom syklusen';

  @override
  String get iv3ByPhaseSub =>
      'Humøret og symptomet du logger mest i hver fase, fra dine egne registreringer.';

  @override
  String get iv3ByPhaseEmpty =>
      'Logg humør eller symptomer noen dager i hver fase for å se ditt eget mønster her.';

  @override
  String get iv3NothingYet => 'Ingenting logget ennå';

  @override
  String get iv3AskPattern => 'Spør Petaly om mønsteret mitt';

  @override
  String get iv3AskPatternQ =>
      'Hvorfor føler jeg meg annerledes i hver fase av syklusen?';

  @override
  String get iv3MostLogged => 'Mest logget';

  @override
  String get iv3Symptoms => 'Symptomer';

  @override
  String get iv3Moods => 'Humør';

  @override
  String get iv3More => 'Gå videre';

  @override
  String get iv3TodayPin => 'I dag';

  @override
  String iv3DaysUnit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'dager',
      one: 'dag',
    );
    return '$_temp0';
  }

  @override
  String get iv4Unlock => 'Se med Premium';

  @override
  String get iv4MoodTitle => 'Humøret ditt over tid';

  @override
  String get iv4Last30 => 'Siste 30 dager';

  @override
  String get iv4MoodEmpty =>
      'Logg humøret ditt noen dager for å se kurven din her.';

  @override
  String get iv4FeelTitle => 'Når følelsene dine dukker opp';

  @override
  String get iv4FeelSub =>
      'Hvor ofte du logget hver av dem på hver dag i syklusen.';

  @override
  String get iv4Often => 'Ofte';

  @override
  String get iv4Rarely => 'Sjelden';

  @override
  String get iv4FeelEmpty =>
      'Logg humør eller symptomer gjennom en syklus for å se dette diagrammet.';

  @override
  String get iv4TimeTitle => 'Symptomene dine, syklus for syklus';

  @override
  String get iv4TimeSub =>
      'Hver strek er en dag du logget det, over de siste syklusene.';

  @override
  String get iv4TimeEmpty =>
      'Logg symptomer gjennom en syklus for å se dette diagrammet.';

  @override
  String get iv4CycleDay => 'Syklusdag';

  @override
  String get iv4Now => 'Nå';

  @override
  String iv4Logs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ganger',
      one: '1 gang',
    );
    return '$_temp0';
  }

  @override
  String get lblMoodCalm => 'Rolig';

  @override
  String get lblMoodHappy => 'Glad';

  @override
  String get lblMoodEnergetic => 'Energisk';

  @override
  String get lblMoodLow => 'Nedfor';

  @override
  String get lblMoodIrritable => 'Irritabel';

  @override
  String get lblMoodAnxious => 'Engstelig';

  @override
  String get lblMoodSensitive => 'Sårbar';

  @override
  String get lblMoodSwings => 'Humørsvingninger';

  @override
  String get lblSymNone => 'Alt er fint';

  @override
  String get lblSymCramps => 'Kramper';

  @override
  String get lblSymHeadache => 'Hodepine';

  @override
  String get lblSymBloating => 'Oppblåsthet';

  @override
  String get lblSymFatigue => 'Tretthet';

  @override
  String get lblSymAcne => 'Akne';

  @override
  String get lblSymBackPain => 'Ryggsmerter';

  @override
  String get lblSymNausea => 'Kvalme';

  @override
  String get lblSymCravings => 'Søtsug';

  @override
  String get lblSymTenderBreasts => 'Ømme bryster';

  @override
  String get lblSymAbdominalPain => 'Magesmerter';

  @override
  String get lblSymInsomnia => 'Søvnløshet';

  @override
  String get lblSymDizziness => 'Svimmelhet';

  @override
  String get lblSymDiarrhea => 'Diaré';

  @override
  String get lblSymConstipation => 'Forstoppelse';

  @override
  String get lblSymJointPain => 'Leddsmerter';

  @override
  String get lblFlowNone => 'Ingen';

  @override
  String get lblFlowLight => 'Lett';

  @override
  String get lblFlowMedium => 'Middels';

  @override
  String get lblFlowHeavy => 'Kraftig';

  @override
  String get lblDisNone => 'Ingen utflod';

  @override
  String get lblDisCreamy => 'Kremet';

  @override
  String get lblDisWatery => 'Vannaktig';

  @override
  String get lblDisSticky => 'Klissete';

  @override
  String get lblDisEggWhite => 'Eggehvite';

  @override
  String get lblDisSpotting => 'Sporblødning';

  @override
  String get lblDisUnusual => 'Uvanlig';

  @override
  String get lblSexNone => 'Ingen sex';

  @override
  String get lblSexProtected => 'Beskyttet sex';

  @override
  String get lblSexUnprotected => 'Ubeskyttet sex';

  @override
  String get lblSexMasturbation => 'Onani';

  @override
  String get lblSexHighDrive => 'Høy sexlyst';

  @override
  String get lblSexNeutralDrive => 'Normal sexlyst';

  @override
  String get lblSexLowDrive => 'Lav sexlyst';

  @override
  String get lblActNone => 'Ingen trening';

  @override
  String get lblActWalking => 'Gåtur';

  @override
  String get lblActYoga => 'Yoga';

  @override
  String get lblActGym => 'Treningssenter';

  @override
  String get lblActRunning => 'Løping';

  @override
  String get lblActCycling => 'Sykling';

  @override
  String get lblActSwimming => 'Svømming';

  @override
  String get lblActDancing => 'Dans';

  @override
  String get lblActTeamSports => 'Lagidrett';

  @override
  String get lblPillOnTime => 'Tatt i tide';

  @override
  String get lblPillLate => 'Tatt sent';

  @override
  String get lblPillMissed => 'Glemt';

  @override
  String get lblTestPositive => 'Positiv';

  @override
  String get lblTestNegative => 'Negativ';

  @override
  String get lblTestUnclear => 'Uklart';

  @override
  String get lblTestFaintLine => 'Svak strek';

  @override
  String get lblGoalTrack => 'Følge syklusen min';

  @override
  String get lblGoalBody => 'Forstå energien min';

  @override
  String get lblGoalTrying => 'Prøver å bli gravid';

  @override
  String get lblGoalPregnancy => 'Følge svangerskapet';

  @override
  String get lblHealthTrack => 'Følge syklusen min';

  @override
  String get lblHealthSymptoms => 'Forstå symptomene mine';

  @override
  String get lblHealthLearn => 'Lære om helsen min';

  @override
  String get lblHealthPregnancy => 'Planlegge graviditet';

  @override
  String get lblFocusCycle => 'Syklussporing';

  @override
  String get lblFocusSymptoms => 'Innsikt i symptomer';

  @override
  String get lblFocusPregnancy => 'Svangerskapet mitt';

  @override
  String get lblPatternRegular => 'Regelmessig';

  @override
  String get lblPatternIrregular => 'Uregelmessig';

  @override
  String get lblPatternNone => 'Ingen mens nå';

  @override
  String get logCatOther => 'Annet';

  @override
  String get lblOthStress => 'Stress';

  @override
  String get lblOthTravel => 'Reise';

  @override
  String get lblOthMeditation => 'Meditasjon';

  @override
  String get lblOthJournaling => 'Dagbok';

  @override
  String get lblOthPelvic => 'Bekkenbunnsøvelser';

  @override
  String get lblOthBreathing => 'Pusteøvelser';

  @override
  String get lblOthIllness => 'Sykdom eller skade';

  @override
  String get lblOthAlcohol => 'Alkohol';

  @override
  String get lblOthPoorSleep => 'Dårlig søvn';

  @override
  String get logKwOther => 'vaner livsstil';

  @override
  String get logViewChart => 'Se diagram';

  @override
  String get chartLast90 => 'Siste 90 dager';

  @override
  String get chartEmpty => 'Registrer minst 2 dager for å se diagrammet.';

  @override
  String get chartTempNote =>
      'Etter eggløsning stiger temperaturen ofte med omtrent 0,2–0,5 °C og holder seg oppe til neste mens. Mål hver morgen til samme tid, før du står opp. Dette er ikke prevensjon.';

  @override
  String get chartWeightNote =>
      'Vekten kan gå litt opp før og under mensen, mest på grunn av væske. Se på utviklingen, ikke én dag.';

  @override
  String get chartPeriodBand => 'Mensdager';

  @override
  String get patTitle => 'Symptommønstrene mine';

  @override
  String get patCurrent => 'Nå';

  @override
  String get patLegPeriod => 'Mens';

  @override
  String get patLegFertile => 'Fruktbare dager';

  @override
  String get patLegLogged => 'Registrert';

  @override
  String get patAsk => 'Spør Petaly om dette';

  @override
  String get patEmptyTitle => 'Registrer symptomene dine for å:';

  @override
  String get patEmpty1 => 'se dem på tvers av syklusene';

  @override
  String get patEmpty2 => 'se når de kommer tilbake';

  @override
  String get patEmpty3 => 'forstå dem med Petaly';

  @override
  String patPeriod(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'Registrert under mensen i $count av de siste $total syklusene.',
    );
    return '$_temp0';
  }

  @override
  String patAfter(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other:
          'Registrert i dagene etter mensen i $count av de siste $total syklusene.',
    );
    return '$_temp0';
  }

  @override
  String patFertile(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other:
          'Registrert rundt det fruktbare vinduet i $count av de siste $total syklusene.',
    );
    return '$_temp0';
  }

  @override
  String patBefore(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other:
          'Registrert mellom det fruktbare vinduet og neste mens i $count av de siste $total syklusene.',
    );
    return '$_temp0';
  }

  @override
  String patNotYet(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Registrert $count ganger så langt. Registrer det i 2 sykluser for å se et mønster.',
      one: 'Registrert 1 gang så langt. Registrer det i 2 sykluser for å se et mønster.',
    );
    return '$_temp0';
  }

  @override
  String patQuestion(String symptom) {
    return 'Jeg registrerer ofte «$symptom» på samme tid i syklusen. Hvorfor, og hva kan hjelpe?';
  }

  @override
  String patPage(int index, int total) {
    return '$index av $total';
  }

  @override
  String get msgFromLuma => 'Fra Petaly';

  @override
  String get msgEmpty =>
      'Petaly skriver til deg her gjennom syklusen og når du registrerer symptomer.';

  @override
  String get msgToday => 'I dag';

  @override
  String get msgYesterday => 'I går';

  @override
  String get msgUnread => 'Ulest';

  @override
  String get msgThPeriod => 'Mensen er her';

  @override
  String get msgThFollicular => 'Energien kommer tilbake';

  @override
  String get msgThFertile => 'Det fruktbare vinduet ditt';

  @override
  String get msgThOvulation => 'Det er tid for eggløsning';

  @override
  String get msgThLuteal => 'Lutealfasen din';

  @override
  String get msgSymAsk => 'Hvor sterkt er det i dag?';

  @override
  String get msgMild => 'Mildt';

  @override
  String get msgStrong => 'Sterkt';

  @override
  String get msgSevere => 'Veldig sterkt';

  @override
  String get msgRespMild => 'Fint at det er mildt. Dette hjelper ofte:';

  @override
  String get msgRespStrong =>
      'Leit at det er sterkt i dag. Hvil hvis du kan. Apoteket kan gi råd om smertelindring som passer deg. Dette hjelper ofte også:';

  @override
  String get msgRespSevere =>
      'Hvis det er veldig sterkt, plutselig eller ulikt det vanlige, kontakt lege. Få akutt hjelp ved sterke smerter med feber, besvimelse eller svært kraftig blødning.';

  @override
  String get msgSymPreview => 'En rask sjekk, og noen ting som kan hjelpe.';

  @override
  String get msgAskMore => 'Spør Petaly mer';

  @override
  String get msgThanks => 'Takk';

  @override
  String get msgTyping => 'Petaly skriver…';

  @override
  String get msgTipCramps =>
      'Varme på nedre del av magen, rolig tøying eller en kort tur kan lindre kramper.';

  @override
  String get msgTipHeadache =>
      'Drikk vann, hvil i et stille, mørkt rom, og hold jevne måltider og søvn.';

  @override
  String get msgTipBloating =>
      'Mindre salt, små måltider, mye vann og en rolig tur hjelper ofte mot oppblåsthet.';

  @override
  String get msgTipFatigue =>
      'Legg deg litt tidligere, spis jernrik mat som linser eller spinat, og få litt dagslys.';

  @override
  String get msgTipAcne =>
      'Vask huden forsiktig to ganger om dagen, unngå å klemme, og velg produkter som ikke tetter porene.';

  @override
  String get msgTipBackPain =>
      'Varme, rolig tøying og hyppig bytte av stilling kan lindre ryggsmerter.';

  @override
  String get msgTipNausea =>
      'Små, hyppige måltider, ingefær og frisk luft kan hjelpe. Søk hjelp hvis du ikke får beholdt væske.';

  @override
  String get msgTipCravings =>
      'Jevne måltider med protein og fiber holder energien jevnere; en liten godbit er også greit.';

  @override
  String msgSymTitle(String symptom) {
    return '$symptom: en rask sjekk';
  }

  @override
  String msgSymIntro(String symptom) {
    return 'Hei! Du registrerte $symptom. La oss se på det sammen.';
  }

  @override
  String get ncTitle => 'Varsler';

  @override
  String get ncNew => 'Nye';

  @override
  String get ncEarlier => 'Tidligere';

  @override
  String get ncUpcoming => 'Kommer';

  @override
  String get ncEmpty => 'Du er helt oppdatert.';

  @override
  String get ncReminderSettings => 'Innstillinger for påminnelser';

  @override
  String get ncNoUpcoming =>
      'Slå på påminnelser for å planlegge sjekk-inn og syklusvarsler.';

  @override
  String ncNextPeriod(String date) {
    return 'Neste mens (anslag): $date';
  }

  @override
  String ncNextFertile(String date) {
    return 'Fruktbart vindu fra $date (anslag)';
  }

  @override
  String ncDailyAt(String time) {
    return 'Daglig påminnelse kl. $time';
  }

  @override
  String ncPillAt(String time) {
    return 'P-pillepåminnelse kl. $time';
  }

  @override
  String ncBellNew(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Varsler, $count nye',
      one: 'Varsler, 1 ny',
      zero: 'Varsler',
    );
    return '$_temp0';
  }

  @override
  String get onbGetStarted => 'Kom i gang';

  @override
  String get onbIAgree => 'Jeg godtar';

  @override
  String get onbGoToDashboard => 'Gå til oversikten min';

  @override
  String get onbSkipDontRemember => 'Jeg husker ikke';

  @override
  String get onbSkipNotSure => 'Jeg er usikker';

  @override
  String get onbSkipFeelGood => 'Jeg har det bra i dag';

  @override
  String get onbSaveError => 'Kunne ikke lagre svarene dine. Prøv igjen.';

  @override
  String get onbWelcomeTagline => 'Kjenn kroppen din.\nElsk reisen din.';

  @override
  String get onbWelcomeSubtitle =>
      'Følg syklusen din, forstå\nhelsen din og kjenn deg vel.';

  @override
  String get onbPrivacyTitle => 'Din kropp.\nDine data.';

  @override
  String get onbPrivacySubtitle => 'Petaly er laget med personvern i fokus.';

  @override
  String get onbPrivacyFactPhone =>
      'Det du registrerer, lagres på denne telefonen.';

  @override
  String get onbPrivacyFactShare =>
      'Ingenting deles med mindre du spør assistenten, og vi spør deg først.';

  @override
  String get onbPrivacyFactDelete => 'Slett alt når som helst i Innstillinger.';

  @override
  String get onbPrivacyData =>
      'Jeg godtar at Petaly behandler helsedataene mine (mens, symptomer og notater) for at appen skal fungere for meg.';

  @override
  String get onbPrivacyEstimates =>
      'Jeg forstår at prognosene er anslag, ikke medisinske råd eller en prevensjonsmetode.';

  @override
  String get onbAcceptAll => 'Godta alt';

  @override
  String get onbNameTitle => 'Hva skal vi\nkalle deg?';

  @override
  String get onbNameSubtitle => 'Valgfritt. Navnet ditt blir i appen.';

  @override
  String get onbNameHint => 'Fornavn eller kallenavn';

  @override
  String onbGreet(String name) {
    return 'Hyggelig å møte deg,\n$name!';
  }

  @override
  String get onbFocusTitle => 'Hva vil du\nfokusere på?';

  @override
  String get onbFocusSubtitle => 'Du kan alltid endre dette senere.';

  @override
  String get onbFocusCycle => 'Syklus-\nsporing';

  @override
  String get onbFocusSymptoms => 'Symptom-\ninnsikt';

  @override
  String get onbFocusPregnancy => 'Svanger-\nskap';

  @override
  String get onbGoalsTitle => 'Hva er\nhelsemålene dine?';

  @override
  String get onbGoalsSubtitle => 'Velg det som betyr noe for deg.';

  @override
  String get onbGoalTrack => 'Følge\nsyklusen min';

  @override
  String get onbGoalSymptoms => 'Forstå\nsymptomene mine';

  @override
  String get onbGoalLearn => 'Lære om\nhelsen min';

  @override
  String get onbGoalPregnancy => 'Planlegge\ngraviditet';

  @override
  String get onbFeelingTitle => 'Hvordan har du det\nmed å prøve?';

  @override
  String get onbFeelingSubtitle =>
      'Alle svar er greit. Det hjelper oss å velge riktig tone.';

  @override
  String get onbFeelingExcited => 'Spent og glad';

  @override
  String get onbFeelingExcitedDetail =>
      'Så fint. Vi viser anslag for det fruktbare vinduet ditt og forklarer hver fase underveis.';

  @override
  String get onbFeelingUnsure => 'Litt usikker';

  @override
  String get onbFeelingUnsureDetail =>
      'Det er helt vanlig. Vi holder det enkelt og forklarer hva hver dag i syklusen betyr.';

  @override
  String get onbFeelingWorried => 'Bekymret eller stresset';

  @override
  String get onbFeelingWorriedDetail =>
      'Du er ikke alene. Stress er vanlig når man prøver. Petaly holder fokus på rolig og tydelig informasjon.';

  @override
  String get onbFeelingMixed => 'Blandede følelser';

  @override
  String get onbFeelingMixedDetail =>
      'Alt sammen er gyldig. Du kan registrere hvordan du har det hver dag og se hvordan det endrer seg med syklusen.';

  @override
  String get onbTimingTitle => 'Når vil du\nbli gravid?';

  @override
  String get onbTimingAsap => 'Så snart som mulig';

  @override
  String get onbTimingNoRush => 'Ingen hast, jeg vil bare lære';

  @override
  String get onbDurationTitle => 'Hvor lenge har\ndu prøvd?';

  @override
  String get onbDurationStarting => 'Har akkurat begynt';

  @override
  String get onbDurationUnder3 => 'Under 3 måneder';

  @override
  String get onbDuration3to6 => '3 til 6 måneder';

  @override
  String get onbDuration6to12 => '6 til 12 måneder';

  @override
  String get onbDurationOverYear => 'Over ett år';

  @override
  String get onbDueTitle => 'Når er\ntermindatoen din?';

  @override
  String get onbDueSubtitle => 'Datoen du har fått\nav lege eller jordmor.';

  @override
  String get onbDuePlaceholder => 'Velg termindato';

  @override
  String get onbDueSheetTitle => 'Termindatoen din';

  @override
  String get onbRegularTitle => 'Er syklusen din\nregelmessig?';

  @override
  String get onbRegularSubtitle =>
      'Dette avgjør hvor mye\nvi stoler på anslagene.';

  @override
  String get onbRegularRegularHint => 'Omtrent like lang hver gang';

  @override
  String get onbRegularRegularDetail =>
      'Flott. Vi kan anslå neste mens ut fra sykluslengden din, og anslaget blir bedre jo mer du registrerer.';

  @override
  String get onbRegularIrregularHint =>
      'Lengden varierer med mer enn noen dager';

  @override
  String get onbRegularIrregularDetail =>
      'Vi venter litt med prognoser i starten og lærer rytmen din fra mensen du registrerer.';

  @override
  String get onbRegularNoneHint =>
      'For eksempel etter fødsel eller med enkelte medisiner';

  @override
  String get onbRegularNoneDetail =>
      'Helt i orden. Du kan fortsatt registrere hvordan du har det og legge til mens når den kommer.';

  @override
  String get onbLastTitle => 'Når begynte\nforrige mens?';

  @override
  String get onbLastSubtitle => 'Det hjelper oss å anslå\nneste mens.';

  @override
  String get onbLastPlaceholder => 'Velg en dato';

  @override
  String get onbLastSheetTitle => 'Første dag av forrige mens';

  @override
  String get onbPeriodLengthTitle => 'Hvor lenge varer\nmensen din?';

  @override
  String get onbPeriodLengthSubtitle =>
      'Tell dagene med blødning, uansett mengde.';

  @override
  String get onbCycleLengthTitle => 'Hvor lang er\nsyklusen din?';

  @override
  String get onbCycleLengthSubtitle =>
      'En syklus varer i snitt\nmellom 21 og 35 dager.';

  @override
  String get onbFeelTitle => 'Hvordan har du\ndet i dag?';

  @override
  String onbFeelTitleNamed(String name) {
    return '$name, hvordan har\ndu det i dag?';
  }

  @override
  String get onbFeelSubtitle =>
      'Velg så mange du vil. Dette blir din første logg.';

  @override
  String get onbRemindersTitle => 'Vil du ha vennlige\npåminnelser?';

  @override
  String get onbRemindersSubtitle =>
      'Hold deg oppdatert om syklusen\nog den daglige trivselen din.';

  @override
  String get onbRemindersToggle => 'Slå på varsler';

  @override
  String get onbRemindersFooter =>
      'Du kan endre dette når som helst\ni Innstillinger.';

  @override
  String get onbAssistantTitle =>
      'Helsespørsmålene dine,\nbesvart med omtanke.';

  @override
  String get onbAssistantSubtitle =>
      'Få personlig innsikt\nog pålitelig informasjon.';

  @override
  String get onbAskTry => 'Prøv å spørre:';

  @override
  String get onbAskTired => '«Hvorfor er jeg så sliten?»';

  @override
  String get onbAskNormal => '«Hva er normalt i løpet av syklusen?»';

  @override
  String get onbAllSetTitle => 'Alt er klart!';

  @override
  String get onbAllSetBody =>
      'Velkommen til Petaly.\nLa oss ta vare på helsen din\nsammen.';

  @override
  String onbStepOf(int step, int total) {
    return 'Steg $step av $total';
  }

  @override
  String get onbFewerDays => 'Færre dager';

  @override
  String get onbMoreDays => 'Flere dager';

  @override
  String onbDaysUnit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'dager',
      one: 'dag',
    );
    return '$_temp0';
  }

  @override
  String onbDaysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dager',
      one: '1 dag',
    );
    return '$_temp0';
  }

  @override
  String get onbSplashOpening => 'Petaly åpnes';

  @override
  String get onbSplashTagline => 'Syklusen din, forklart.';

  @override
  String get onbSplashErrorTitle => 'Kunne ikke åpne Petaly';

  @override
  String get onbSplashErrorBody =>
      'Det du har registrert, er fortsatt lagret på denne telefonen. Prøv igjen, og start telefonen på nytt hvis det fortsetter.';

  @override
  String get onbSplashTryAgain => 'Prøv igjen';

  @override
  String pwHeadlineTrial(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dager',
      one: '1 dag',
    );
    return 'Prøv Petaly Premium gratis i $_temp0';
  }

  @override
  String get pwNoPaymentToday => 'Ingen betaling i dag';

  @override
  String get pwTodayTitle => 'I dag';

  @override
  String get pwTodayBody => 'Full tilgang til Premium starter, gratis.';

  @override
  String get pwAnytimeTitle => 'Når som helst';

  @override
  String get pwAnytimeBody =>
      'Avslutt i App Store-innstillingene. Ingenting belastes før prøveperioden er over.';

  @override
  String pwChargeTitle(int day) {
    return 'Dag $day';
  }

  @override
  String pwChargeBody(String rate) {
    return 'Abonnementet starter til $rate og fornyes automatisk, med mindre du avslutter minst 24 timer før prøveperioden slutter.';
  }

  @override
  String get pwIncluded => 'Dette får du';

  @override
  String get pwBestValue => 'Beste pris';

  @override
  String get pwPatternsLocked =>
      'Premium viser når i syklusen symptomene dine pleier å komme tilbake.';

  @override
  String get pwPatternsUnlock => 'Se mønstrene mine';

  @override
  String get pgTri1 => 'Første trimester';

  @override
  String get pgTri2 => 'Andre trimester';

  @override
  String get pgTri3 => 'Tredje trimester';

  @override
  String get pgThisWeek => 'Denne uken';

  @override
  String get pgYourBaby => 'Babyen din';

  @override
  String get pgYourBody => 'Kroppen din';

  @override
  String get pgTip => 'Ukens tips';

  @override
  String get pgWarnTitle => 'Når du bør ringe etter hjelp';

  @override
  String get pgWarn =>
      'Ring lege eller fødeavdelingen med en gang ved blødning, sterke magesmerter, væske som lekker, kraftig hodepine eller tåkesyn, feber, eller hvis babyen beveger seg mindre enn vanlig.';

  @override
  String get pgPickWeek => 'Velg svangerskapsuken din';

  @override
  String get pgPickWeekHint =>
      'Vi regner ut termindatoen. Du kan endre den når som helst.';

  @override
  String get pgUseDueDate => 'Jeg vet termindatoen';

  @override
  String get pgSave => 'Lagre';

  @override
  String get pgEmptyTitle => 'Følg svangerskapet uke for uke';

  @override
  String get pgEmptyBody =>
      'Legg inn uken du er i eller termindatoen for å se hvordan babyen vokser.';

  @override
  String get pgAdd => 'Legg til uke eller termin';

  @override
  String get pgChange => 'Endre uke eller termin';

  @override
  String get pgDetails => 'Se denne uken';

  @override
  String get pgPast =>
      'Termindatoen er passert. Hvis babyen er kommet: gratulerer! Du kan endre målet ditt i Innstillinger.';

  @override
  String get pgUnitCm => 'cm';

  @override
  String get pgUnitG => 'g';

  @override
  String get pgUnitKg => 'kg';

  @override
  String get pgAbout => 'omtrent';

  @override
  String get pgFruitPoppySeed => 'et valmuefrø';

  @override
  String get pgFruitSesameSeed => 'et sesamfrø';

  @override
  String get pgFruitLentil => 'en linse';

  @override
  String get pgFruitBlueberry => 'et blåbær';

  @override
  String get pgFruitOlive => 'en oliven';

  @override
  String get pgFruitCherry => 'et kirsebær';

  @override
  String get pgFruitStrawberry => 'et jordbær';

  @override
  String get pgFruitChestnut => 'en kastanje';

  @override
  String get pgFruitKiwi => 'en kiwi';

  @override
  String get pgFruitLemon => 'en sitron';

  @override
  String get pgFruitPeach => 'en fersken';

  @override
  String get pgFruitApple => 'et eple';

  @override
  String get pgFruitAvocado => 'en avokado';

  @override
  String get pgFruitPear => 'en pære';

  @override
  String get pgFruitBellPepper => 'en paprika';

  @override
  String get pgFruitMango => 'en mango';

  @override
  String get pgFruitBanana => 'en banan';

  @override
  String get pgFruitCarrot => 'en gulrot';

  @override
  String get pgFruitSweetPotato => 'en søtpotet';

  @override
  String get pgFruitGrapefruit => 'en grapefrukt';

  @override
  String get pgFruitCorn => 'en maiskolbe';

  @override
  String get pgFruitBroccoli => 'en brokkoli';

  @override
  String get pgFruitLettuce => 'et salathode';

  @override
  String get pgFruitCucumber => 'en agurk';

  @override
  String get pgFruitEggplant => 'en aubergine';

  @override
  String get pgFruitSquash => 'en butternutsquash';

  @override
  String get pgFruitCoconut => 'en kokosnøtt';

  @override
  String get pgFruitPineapple => 'en ananas';

  @override
  String get pgFruitCantaloupe => 'en cantaloupmelon';

  @override
  String get pgFruitCabbage => 'et kålhode';

  @override
  String get pgFruitPumpkin => 'et lite gresskar';

  @override
  String get pgFruitHoneydew => 'en honningmelon';

  @override
  String get pgFruitRomaine => 'et hode romanosalat';

  @override
  String get pgFruitWatermelon => 'en liten vannmelon';

  @override
  String get pgS0Baby =>
      'Det lille embryoet fester seg i livmorslimhinnen. Nevralrøret, som blir hjernen og ryggmargen, begynner å dannes.';

  @override
  String get pgS0Body =>
      'Du merker kanskje at mensen uteblir, ømme bryster, tretthet eller lette kramper. En graviditetstest kan vanligvis påvise hormonet nå.';

  @override
  String get pgS0Tip =>
      'Hvis du ikke allerede har gjort det: begynn med daglig folsyretilskudd og bestill en første time hos lege eller jordmor.';

  @override
  String get pgS1Baby =>
      'Hjertet begynner å slå, og små knopper som blir armer og bein dukker opp. Ansiktet begynner å ta form.';

  @override
  String get pgS1Body =>
      'Kvalme, ofte kalt morgenkvalme, kan komme når som helst på dagen. Tretthet og hyppig vannlating er også vanlig.';

  @override
  String get pgS1Tip =>
      'Små, hyppige måltider og tørre snacks kan lindre kvalmen. Søk medisinsk hjelp hvis du ikke får beholdt væske.';

  @override
  String get pgS2Baby =>
      'Alle de viktigste organene dannes. Fingre og tær skilles, og babyen gjør små bevegelser du ikke kjenner ennå.';

  @override
  String get pgS2Body =>
      'Midjen kan begynne å bli bredere. Kvalmen avtar ofte mot slutten av første trimester.';

  @override
  String get pgS2Tip =>
      'Spør om undersøkelser i første trimester og ultralyd for termin.';

  @override
  String get pgS3Baby =>
      'Skjelettet blir hardere, og babyen kan lage ansiktsuttrykk.';

  @override
  String get pgS3Body =>
      'Mange får mer energi i andre trimester, og magen kan begynne å synes.';

  @override
  String get pgS3Tip =>
      'Rolig, jevn trening som gåturer eller svømming er vanligvis bra for deg og babyen.';

  @override
  String get pgS4Baby =>
      'Babyen kan nå høre lyder. Fint hår og et beskyttende lag dekker huden.';

  @override
  String get pgS4Body =>
      'Du kjenner kanskje de første bevegelsene, ofte mellom uke 16 og 22.';

  @override
  String get pgS4Tip =>
      'Den store ultralyden midt i svangerskapet skjer vanligvis rundt uke 18 til 22.';

  @override
  String get pgS5Baby =>
      'Babyen legger på seg, sover og våkner i perioder, og bevegelsene blir sterkere.';

  @override
  String get pgS5Body =>
      'Ryggsmerter, leggkramper og halsbrann kan dukke opp når magen vokser.';

  @override
  String get pgS5Tip =>
      'Å sove på siden med en pute mellom knærne kan være mer behagelig.';

  @override
  String get pgS6Baby =>
      'Lungene fortsetter å utvikle seg, og øynene kan åpnes og lukkes. Babyen reagerer på lys og lyd.';

  @override
  String get pgS6Body =>
      'Du kan bli andpusten eller få hovne føtter. En sukkerbelastningstest tilbys ofte rundt nå.';

  @override
  String get pgS6Tip =>
      'Fra uke 28: bli kjent med babyens vanlige bevegelsesmønster.';

  @override
  String get pgS7Baby =>
      'Babyen legger på seg fett, som hjelper med å holde temperaturen etter fødselen.';

  @override
  String get pgS7Body =>
      'Kynnere kan få magen til å stramme seg av og til, og det kan bli vanskeligere å sove.';

  @override
  String get pgS7Tip =>
      'Begynn å tenke på ønskene dine for fødselen og hvem som skal støtte deg.';

  @override
  String get pgS8Baby =>
      'De fleste organene er modne; lungene er blant de siste. Mange babyer snur seg med hodet ned.';

  @override
  String get pgS8Body =>
      'Trykk nederst i magen og hyppig vannlating er vanlig når babyen synker ned.';

  @override
  String get pgS8Tip =>
      'Pakk fødebagen og ha viktige telefonnumre lett tilgjengelig.';

  @override
  String get pgS9Baby =>
      'Fra uke 37 regnes babyen som fullbåren og klar for livet utenfor livmoren.';

  @override
  String get pgS9Body =>
      'Følg med på tegn på fødsel: regelmessige rier som blir sterkere, eller at vannet går.';

  @override
  String get pgS9Tip =>
      'Hvil når du kan, og ring fødeavdelingen hvis du tror fødselen har startet.';

  @override
  String get pgS10Baby =>
      'Det er vanlig å gå over termin. Babyen fortsetter å vokse og følges tettere opp.';

  @override
  String get pgS10Body =>
      'Teamet som følger deg kan snakke med deg om ekstra kontroller og når det kan være aktuelt å sette i gang fødselen.';

  @override
  String get pgS10Tip =>
      'Følg med på bevegelsene, og ring fødeavdelingen med en gang hvis de blir færre.';

  @override
  String pgWeek(int week) {
    return 'Uke $week';
  }

  @override
  String pgWeekDay(int week, int day) {
    String _temp0 = intl.Intl.pluralLogic(
      day,
      locale: localeName,
      other: 'Uke $week, dag $day',
      zero: 'Uke $week',
    );
    return '$_temp0';
  }

  @override
  String pgSizeOf(String fruit) {
    return 'Omtrent så stor som $fruit';
  }

  @override
  String pgDaysToGo(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dager igjen',
      one: '1 dag igjen',
      zero: 'Termin i dag',
    );
    return '$_temp0';
  }

  @override
  String pgDue(String date) {
    return 'Termin $date';
  }

  @override
  String pgProgress(int week) {
    return '$week av 40 uker';
  }

  @override
  String pgAskQ(int week) {
    return 'Jeg er i uke $week av svangerskapet. Hva er normalt å kjenne denne uken, og hva kan hjelpe?';
  }

  @override
  String get progSection => '7-dagersprogrammer';

  @override
  String get progStart => 'Start programmet';

  @override
  String get progDoneButton => 'Merk i dag som gjort';

  @override
  String get progDoneToday => 'Ferdig for i dag. Vi ses i morgen!';

  @override
  String get progComplete => 'Programmet er fullført! 🎉';

  @override
  String get progCompleteBody =>
      'Du holdt det gående i 7 dager. Behold det som hjalp mest.';

  @override
  String get progStop => 'Avslutt programmet';

  @override
  String get progAgain => 'Start på nytt';

  @override
  String get progSleepName => 'Sov bedre før mensen';

  @override
  String get progSleepDesc => '7 små steg for roligere kvelder og dypere søvn.';

  @override
  String get progSleepD1T => 'Sett av tid til å roe ned';

  @override
  String get progSleepD1B =>
      'Velg et tidspunkt 30 minutter før leggetid for å dempe lyset og legge bort skjermer.';

  @override
  String get progSleepD2T => 'Kjølig, mørkt, stille';

  @override
  String get progSleepD2B =>
      'Gjør rommet litt kjøligere og mørkere i kveld. Kroppstemperaturen stiger ofte før mensen.';

  @override
  String get progSleepD3T => 'Koffeinstopp';

  @override
  String get progSleepD3B =>
      'Ingen koffein etter kl. 14 i dag, og legg merke til hvordan du sovner.';

  @override
  String get progSleepD4T => 'En kort kveldstur';

  @override
  String get progSleepD4B =>
      'Ti minutter rolig gange tidlig på kvelden kan hjelpe deg å sove dypere.';

  @override
  String get progSleepD5T => 'En magnesiumrik middag';

  @override
  String get progSleepD5B =>
      'Legg til grønne bladgrønnsaker, nøtter eller belgfrukter til middag. Mange synes det er beroligende.';

  @override
  String get progSleepD6T => 'Skriv det ned';

  @override
  String get progSleepD6B =>
      'Bruk fem minutter på å skrive morgendagens gjøremål, så hodet kan hvile.';

  @override
  String get progSleepD7T => 'Hold rytmen';

  @override
  String get progSleepD7B =>
      'Legg deg og stå opp til samme tid, også i helgen. Du har bygget en rutine!';

  @override
  String get progPmsName => 'Lindre PMS naturlig';

  @override
  String get progPmsDesc => '7 dager med små vaner for uken før mensen.';

  @override
  String get progPmsD1T => 'Legg merke til tegnene';

  @override
  String get progPmsD1B =>
      'Registrer hvordan du har det i dag. Å kjenne tegnene dine er første steg.';

  @override
  String get progPmsD2T => 'Mindre salt, mer vann';

  @override
  String get progPmsD2B =>
      'Velg fersk mat fremfor salt snacks, og drikk vann gjennom dagen mot oppblåsthet.';

  @override
  String get progPmsD3T => 'Beveg deg rolig';

  @override
  String get progPmsD3B =>
      'Tjue minutter med gange, yoga eller dans kan løfte humøret og lindre kramper.';

  @override
  String get progPmsD4T => 'Jevne måltider';

  @override
  String get progPmsD4B =>
      'Spis jevne måltider med protein og fiber for jevnere energi og mindre søtsug.';

  @override
  String get progPmsD5T => 'Pust ut stress';

  @override
  String get progPmsD5B =>
      'Prøv 4-7-8-pusting i to minutter: inn på 4, hold i 7, ut på 8.';

  @override
  String get progPmsD6T => 'Varme og hvile';

  @override
  String get progPmsD6B =>
      'Planlegg en koselig kveld: en varm drikke, en varmepute og tidlig i seng.';

  @override
  String get progPmsD7T => 'Planlegg fremover';

  @override
  String get progPmsD7B =>
      'Noter hva som hjalp mest denne uken, og planlegg det til dagene før neste mens.';

  @override
  String progDayOf(int day) {
    return 'Dag $day av 7';
  }

  @override
  String get rcCard => 'Den siste syklusen din oppsummert';

  @override
  String get rcInRange => 'Det er innenfor vanlig område på 21 til 35 dager.';

  @override
  String get rcOutRange =>
      'Det er utenfor de vanlige 21 til 35 dagene. Det kan skje; hvis det gjentar seg, snakk med en lege.';

  @override
  String get rcPeriodBody => 'Mensen varer vanligvis 2 til 7 dager.';

  @override
  String get rcLoggedBody =>
      'Hver dag du registrerer gjør anslagene og mønstrene mer presise.';

  @override
  String get rcMoodBody => 'Humøret følger ofte hormonene gjennom syklusen.';

  @override
  String get rcEndT => 'Klar for en ny syklus';

  @override
  String get rcEndB => 'Anslagene er oppdatert. Vi ses ved neste oppsummering.';

  @override
  String rcLengthT(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Syklusen varte $days dager',
      one: 'Syklusen varte 1 dag',
    );
    return '$_temp0';
  }

  @override
  String rcPeriodT(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Mensen varte $days dager',
      one: 'Mensen varte 1 dag',
    );
    return '$_temp0';
  }

  @override
  String rcLoggedT(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Du registrerte $days dager',
      one: 'Du registrerte 1 dag',
      zero: 'Ingen dager registrert denne gangen',
    );
    return '$_temp0';
  }

  @override
  String rcSymptomT(String symptom) {
    return 'Mest registrert: $symptom';
  }

  @override
  String rcSymptomB(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Registrert $count ganger. Spør Petaly hva som kan hjelpe neste gang.',
      one: 'Registrert én gang. Spør Petaly hva som kan hjelpe neste gang.',
    );
    return '$_temp0';
  }

  @override
  String rcMoodT(String mood) {
    return 'Det vanligste humøret ditt: $mood';
  }

  @override
  String get setTitle => 'Innstillinger';

  @override
  String get setPremiumActive => 'Aktiv';

  @override
  String get setPremiumSoon => 'Kommer snart · Sporingen er fortsatt gratis';

  @override
  String get setManageSubscription => 'Administrer abonnement';

  @override
  String get setPrivacyPolicy => 'Personvernerklæring';

  @override
  String get setTerms => 'Vilkår for bruk';

  @override
  String get setDefaultCycle => 'Standard sykluslengde';

  @override
  String get setPeriodLength => 'Menslengde';

  @override
  String get setLengthsHint =>
      'Brukes til du har registrert 2 eller flere sykluser. Deretter brukes ditt faktiske snitt.';

  @override
  String get setDailyPlan => 'Dagsplan';

  @override
  String get setTrackingGoal => 'Mål med sporingen';

  @override
  String get setGoalRoutine => 'Bygge en daglig rutine';

  @override
  String get setTimeToMove => 'Tid til bevegelse';

  @override
  String setMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String get setFoodPreference => 'Kosthold';

  @override
  String get setFoodEverything => 'Alt';

  @override
  String get setFoodVegetarian => 'Vegetar';

  @override
  String get setFoodVegan => 'Vegan';

  @override
  String get setEnergyMode => 'Energimodus';

  @override
  String get setEnergyModeHint =>
      'Planlegg etter den daglige innsjekken og sett syklusanslagene på pause.';

  @override
  String get setRemindersAllOff => 'Alle av';

  @override
  String setRemindersOn(int count) {
    return '$count på';
  }

  @override
  String get setUnits => 'Enheter';

  @override
  String get setUnitsImperial => 'lb og °F';

  @override
  String get setUnitsMetric => 'kg og °C';

  @override
  String get setDataLocal => 'Dataene dine blir på denne telefonen';

  @override
  String get setDataLocalHint => 'Ingenting lastes opp eller deles.';

  @override
  String get setExport => 'Eksporter dataene mine';

  @override
  String get setExportHint => 'Et regneark (CSV) og en full kopi (JSON).';

  @override
  String get setExportEmpty =>
      'Ingenting å eksportere ennå. Registrer en dag først.';

  @override
  String get setExportSubject => 'Mine Petaly-data';

  @override
  String get setExportFailed => 'Kunne ikke åpne deling. Prøv igjen.';

  @override
  String get setDeleteAll => 'Slett alle dataene mine';

  @override
  String get setDeleteTitle => 'Slette alt?';

  @override
  String get setDeleteBody =>
      'Dette fjerner alle mensdata, logger og innstillinger fra denne telefonen. Det kan ikke angres.';

  @override
  String get setDeleteConfirm => 'Slett alt';

  @override
  String setFooter(String version) {
    return 'Petaly $version · Oppføringene dine lagres på denne enheten.';
  }

  @override
  String get remTitle => 'Påminnelser';

  @override
  String get remIntro =>
      'Bare de du slår på. Aldri reklame eller markedsføring.';

  @override
  String get remBlocked =>
      'Varsler er slått av for Petaly. Slå dem på i telefonens Innstillinger → Petaly → Varsler, og prøv igjen.';

  @override
  String get remSectionCycle => 'Syklusen din';

  @override
  String get remPregnancyPaused =>
      'Syklusvarsler er satt på pause mens du følger svangerskapet.';

  @override
  String get remPeriodSoon => 'Mens snart';

  @override
  String remPeriodSoonHint(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dager før den kan starte',
      one: '1 dag før den kan starte',
    );
    return '$_temp0';
  }

  @override
  String get remPeriodStart => 'Har mensen startet?';

  @override
  String get remPeriodStartHint => 'På den mest sannsynlige dagen';

  @override
  String get remFertile => 'Fruktbart vindu';

  @override
  String get remFertileOff => 'Krever anslag (energimodus er på)';

  @override
  String get remFertileHint => 'Når det kan starte (anslag)';

  @override
  String get remCycleAt => 'Syklusvarsler kl.';

  @override
  String get remSectionDaily => 'Hver dag';

  @override
  String get remDaily => 'Daglig innsjekk';

  @override
  String remAt(String time) {
    return 'Kl. $time';
  }

  @override
  String get remTime => 'Tid';

  @override
  String get remPill => 'Pillepåminnelse';

  @override
  String get remSectionPrivacy => 'Personvern';

  @override
  String get remDiscreet => 'Diskret tekst';

  @override
  String get remDiscreetHint => 'Låseskjermen sier aldri «mens».';

  @override
  String get remFooter =>
      'Påminnelsene planlegges på denne telefonen. Ingenting sendes til en server.';

  @override
  String get remPickTitle => 'Minn meg på kl.';

  @override
  String remChangeTime(String label, String time) {
    return '$label $time. Endre';
  }

  @override
  String get remDaysBefore => 'Dager før';

  @override
  String get remOneLess => 'Én dag mindre';

  @override
  String get remOneMore => 'Én dag mer';

  @override
  String remPreviewLabel(String title, String body) {
    return 'Forhåndsvisning av låseskjermen: $title. $body';
  }

  @override
  String get remNow => 'nå';

  @override
  String get notifDailyTitle => 'Hvordan har du det i dag?';

  @override
  String get notifDailyBody =>
      'En innsjekk på 10 sekunder hjelper Petaly å lære mønstrene dine.';

  @override
  String get notifDailyQuiet => 'Tid for innsjekk.';

  @override
  String get notifPillTitle => 'Pillepåminnelse';

  @override
  String get notifPillBody => 'På tide å ta p-pillen.';

  @override
  String get notifPillQuiet => 'Din daglige påminnelse.';

  @override
  String get notifPeriodSoonTitle => 'Mensen kan starte snart';

  @override
  String notifPeriodSoonBody(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other:
          'Den kan starte om omtrent $days dager. Et anslag basert på syklusene dine.',
      one: 'Den kan starte om omtrent 1 dag. Et anslag basert på syklusene dine.',
    );
    return '$_temp0';
  }

  @override
  String get notifGentle => 'En vennlig påminnelse fra Petaly.';

  @override
  String get notifPeriodStartTitle => 'Har mensen startet?';

  @override
  String get notifPeriodStartBody =>
      'Registrer det i Petaly, så oppdateres anslagene med en gang.';

  @override
  String get notifQuickCheckIn => 'Tid for en rask innsjekk.';

  @override
  String get notifFertileTitle => 'Det fruktbare vinduet ditt kan starte i dag';

  @override
  String get notifFertileBody => 'Et anslag, ikke en prevensjonsmetode.';

  @override
  String get notifTrialTitle =>
      'Den gratis prøveperioden din slutter om 2 dager';

  @override
  String get notifTrialBody =>
      'Den gratis prøveperioden din slutter om 2 dager. Du blir ikke belastet hvis du avslutter før.';

  @override
  String get notifTrialQuiet =>
      'En påminnelse om kontoen din. Åpne Petaly for detaljer.';

  @override
  String get premTitle => 'Petaly Premium';

  @override
  String get premClose => 'Lukk Premium';

  @override
  String get premHeadlineActive => 'Ditt rom for mer innsikt';

  @override
  String get premHeadline => 'Litt mer innsikt,\nmed Petaly Premium';

  @override
  String get premFree => 'Sporingen av syklusen din er gratis. Alltid.';

  @override
  String get premBenefitAi => 'Mer rom for spørsmålene dine';

  @override
  String get premBenefitAiDetail => 'Mange flere spørsmål, hver dag';

  @override
  String get premBenefitInsights => 'Et nærmere blikk på mønstrene dine';

  @override
  String get premBenefitInsightsDetail =>
      'Hele syklushistorikken og symptommønstrene dine';

  @override
  String get premBenefitReport => 'Tid til å se tilbake på uken';

  @override
  String get premBenefitReportDetail =>
      'Et ukentlig KI-sammendrag og en PDF til legen din';

  @override
  String get premPlannedUsd => 'Planlagte abonnementer · USD';

  @override
  String get premPlannedTag => 'Planlagt · USD';

  @override
  String get premYearly => 'Årlig';

  @override
  String get premMonthly => 'Månedlig';

  @override
  String premPerYear(String price) {
    return '$price/år';
  }

  @override
  String premPerMonth(String price) {
    return '$price/mnd.';
  }

  @override
  String premAboutMonthly(String price) {
    return 'omtrent $price/mnd.';
  }

  @override
  String premTrialYear(int days, String price) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dager',
      one: '1 dag',
    );
    return '$_temp0 gratis prøveperiode, deretter $price/år. Avslutt når som helst i Innstillinger. Fornyes automatisk med mindre du avslutter minst 24 timer før prøveperioden slutter.';
  }

  @override
  String premRenewYear(String price) {
    return '$price/år. Fornyes automatisk. Avslutt når som helst i Innstillinger.';
  }

  @override
  String premTrialMonth(int days, String price) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dager',
      one: '1 dag',
    );
    return '$_temp0 gratis prøveperiode, deretter $price/mnd. Avslutt når som helst i Innstillinger. Fornyes automatisk med mindre du avslutter minst 24 timer før prøveperioden slutter.';
  }

  @override
  String premRenewMonth(String price) {
    return '$price/mnd.. Fornyes automatisk. Avslutt når som helst i Innstillinger.';
  }

  @override
  String premPlannedOffer(String price) {
    return 'Planlagt årstilbud: 7 dager gratis prøveperiode, deretter $price/år. Avslutt når som helst i Innstillinger. Butikken bekrefter om du har rett på tilbudet.';
  }

  @override
  String get premSoon =>
      'Kunne ikke laste abonnementene. Sjekk tilkoblingen og prøv igjen.';

  @override
  String get premActiveNote => 'Premium er aktivt på kontoen din.';

  @override
  String get premActiveButton => 'Premium aktivt';

  @override
  String get premStartTrial => 'Start gratis prøveperiode';

  @override
  String get premContinue => 'Fortsett med Premium';

  @override
  String get premRestore => 'Gjenopprett kjøp';

  @override
  String get premRestored => 'Kjøp gjenopprettet.';

  @override
  String get premNoSubscription => 'Fant ingen aktive abonnementer.';

  @override
  String get premTerms => 'Vilkår';

  @override
  String get premPrivacy => 'Personvern';

  @override
  String get premLinkUnavailable =>
      'Denne siden er ikke tilgjengelig ennå. Prøv igjen senere.';

  @override
  String get premErrProcessing =>
      'Kjøpet ditt behandles fortsatt. Prøv å gjenopprette kjøp om litt.';

  @override
  String get premErrNotFound =>
      'Fant ikke noe aktivt Premium-abonnement for denne butikkontoen.';

  @override
  String get premErrUnreachable =>
      'Fikk ikke kontakt med butikken. Sjekk tilkoblingen og prøv igjen.';

  @override
  String get premErrPurchaseFailed => 'Kunne ikke fullføre kjøpet. Prøv igjen.';

  @override
  String get premErrRestoreFailed =>
      'Kunne ikke gjenopprette kjøp. Sjekk tilkoblingen og prøv igjen.';

  @override
  String get premErrUnavailable =>
      'Kjøp er ikke tilgjengelig på denne enheten ennå. Prøv igjen senere.';

  @override
  String get coreEstimate => 'Anslag';

  @override
  String get corePhasePeriod => 'Mens';

  @override
  String get corePhaseFollicular => 'Follikkelfase';

  @override
  String get corePhaseFertile => 'Fruktbart vindu (anslag)';

  @override
  String get corePhaseOvulation => 'Eggløsning (anslag)';

  @override
  String get corePhaseLuteal => 'Lutealfase';

  @override
  String get corePeriodStartQuestion => 'Når startet mensen?';

  @override
  String get coreSavedToday => 'Mensstart lagret for i dag.';

  @override
  String coreSavedOn(String date) {
    return 'Mensstart lagret for $date.';
  }

  @override
  String get coreSavedOnTime =>
      'Lagret. Akkurat på den anslåtte dagen. Prognosene er oppdatert.';

  @override
  String coreSavedEarlier(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other:
          'Lagret. Den kom $days dager tidligere enn anslått. Prognosene er oppdatert.',
      one: 'Lagret. Den kom 1 dag tidligere enn anslått. Prognosene er oppdatert.',
    );
    return '$_temp0';
  }

  @override
  String coreSavedLater(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other:
          'Lagret. Den kom $days dager senere enn anslått. Prognosene er oppdatert.',
      one: 'Lagret. Den kom 1 dag senere enn anslått. Prognosene er oppdatert.',
    );
    return '$_temp0';
  }

  @override
  String get coreSaveFailed => 'Kunne ikke lagre. Prøv igjen.';

  @override
  String get coreChooseDate => 'Velg en dato';

  @override
  String coreDateChange(String date) {
    return 'Dato, $date. Endre';
  }

  @override
  String get corePrevMonth => 'Forrige måned';

  @override
  String get coreNextMonth => 'Neste måned';

  @override
  String get coreProgress => 'Fremdrift';

  @override
  String coreStep(int current, int total) {
    return 'Steg $current av $total';
  }

  @override
  String corePart(int current, int total) {
    return 'Del $current av $total';
  }

  @override
  String coreDaysUnit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'dager',
      one: 'dag',
    );
    return '$_temp0';
  }

  @override
  String coreDaysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dager',
      one: '1 dag',
    );
    return '$_temp0';
  }

  @override
  String get svViewProfile => 'Se profil';

  @override
  String get svAddName => 'Legg til navnet ditt';

  @override
  String get svExperienceTitle => 'Din Petaly-opplevelse';

  @override
  String svModeChanged(String mode) {
    return 'Nå: $mode';
  }

  @override
  String get svPremiumBody =>
      'Dypere innsikt og flere svar. Sporingen er fortsatt gratis.';

  @override
  String get svPremiumCta => 'Se Premium';

  @override
  String get svSecCycle => 'Syklusen din';

  @override
  String get svSecApp => 'App';

  @override
  String get svSecPrivacy => 'Personvern og data';

  @override
  String get svSecSubscription => 'Abonnement';

  @override
  String get svSecAbout => 'Hjelp og om';

  @override
  String get svCycleOvulation => 'Syklus og eggløsning';

  @override
  String svCycleSummary(int cycle, int period) {
    return 'Syklus $cycle dager · mens $period dager';
  }

  @override
  String get svPrivacyHint => 'På denne telefonen · eksport · sletting';

  @override
  String get svAbout => 'Om Petaly';

  @override
  String svAboutHint(String version) {
    return 'Versjon $version';
  }

  @override
  String get svProtectedTitle => 'Dataene dine er beskyttet';

  @override
  String get svProtectedBody =>
      'Oppføringene dine blir på denne telefonen. Ingen reklame, ikke noe salg av data, og du kan slette alt når som helst.';

  @override
  String get svLearnMore => 'Les mer';

  @override
  String get svProfileTitle => 'Profil';

  @override
  String get svChooseAvatar => 'Velg et bilde';

  @override
  String get svAvatarInitial => 'Forbokstav';

  @override
  String get svNameLabel => 'Navnet ditt';

  @override
  String get svNameHint => 'Fornavn eller kallenavn';

  @override
  String get svNameSaved => 'Navnet er lagret.';

  @override
  String get svLifestyle => 'Livsstil';

  @override
  String get svLifestyleHint => 'Brukes til forslagene i dagsplanen din.';

  @override
  String get svPrivacyTitle => 'Personvern og data';

  @override
  String get svFactPhone => 'Oppføringene dine lagres på denne telefonen.';

  @override
  String get svFactNoAds => 'Ingen reklame og ingen sporing for annonser.';

  @override
  String get svFactConsent =>
      'Ingenting forlater telefonen uten at du blir spurt først.';

  @override
  String get svFactDelete => 'Du kan slette alt når som helst.';

  @override
  String get svLegal => 'Juridisk';

  @override
  String get svAboutBody =>
      'Petaly hjelper deg å forstå syklusen din. Appen gir anslag og kunnskap, ikke medisinske råd eller diagnoser, og den er ikke en prevensjonsmetode. Hvis noe bekymrer deg, snakk med en lege eller jordmor.';

  @override
  String get svLicenses => 'Åpen kildekode-lisenser';

  @override
  String get svCredits =>
      'Illustrasjoner og noen ikoner: originale Petaly-verk. Ikoner: Iconsax (MIT).';

  @override
  String get svPregnancyDueTitle => 'Når har du termin?';

  @override
  String svAvatarPortrait(int n) {
    return 'Portrett $n';
  }

  @override
  String get svAiConsent => 'KI-assistent';

  @override
  String get svAiConsentOn =>
      'På: spørsmålet ditt og et sammendrag av registreringene dine sendes til Google når du spør';

  @override
  String get svAiConsentOff =>
      'Av: ingenting sendes. Petaly spør igjen før neste spørsmål';

  @override
  String get shellToday => 'I dag';

  @override
  String get shellCalendar => 'Kalender';

  @override
  String get shellInsights => 'Innsikt';

  @override
  String get shellAdvice => 'Råd';

  @override
  String get shellMessages => 'Meldinger';

  @override
  String get phasePeriod => 'Mens';

  @override
  String get phaseFollicular => 'Follikkelfase';

  @override
  String get phaseFertile => 'Fruktbart vindu (anslag)';

  @override
  String get phaseOvulation => 'Eggløsning (anslag)';

  @override
  String get phaseLuteal => 'Lutealfase';

  @override
  String get phaseShortFertile => 'Fruktbart vindu';

  @override
  String get phaseShortOvulation => 'Eggløsning';

  @override
  String get phaseHintMenstruation =>
      'Energien er ofte lavere under mensen. Hvile og varme kan lindre kramper.';

  @override
  String get phaseHintFollicular =>
      'Mange kjenner mer energi nå som østrogenet stiger.';

  @override
  String get phaseHintFertile =>
      'Dette er ditt anslåtte fruktbare vindu. Ikke en prevensjonsmetode.';

  @override
  String get phaseHintOvulation =>
      'Eggløsningen kan skje rundt i dag. Dette er et anslag, ikke en prevensjonsmetode.';

  @override
  String get phaseHintLuteal =>
      'Energien faller ofte i dagene før mensen. Å legge seg tidligere kan hjelpe.';

  @override
  String get todayStatusEnergy => 'Planlegg etter energien din';

  @override
  String get todayStatusNoData => 'Legg inn siste mens for å se syklusen din';

  @override
  String todayStatusPeriodDay(int day) {
    return 'Mensdag $day';
  }

  @override
  String todayStatusRange(int from, int to) {
    String _temp0 = intl.Intl.pluralLogic(
      to,
      locale: localeName,
      other: 'Mensen kan starte om $from–$to dager',
      one: 'Mensen kan starte om $from–$to dag',
    );
    return '$_temp0';
  }

  @override
  String todayStatusInDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Mensen kan starte om $days dager',
      one: 'Mensen kan starte om 1 dag',
    );
    return '$_temp0';
  }

  @override
  String todaySubEstimatedFor(String date) {
    return 'Anslag: $date';
  }

  @override
  String get todaySubVaries =>
      'Syklusene dine varierer, så dette er et vindu, ikke en dato.';

  @override
  String get todayStatusTomorrow => 'Mensen kan starte i morgen';

  @override
  String get todayStatusToday => 'Mensen ventes i dag';

  @override
  String get todaySubExpectedToday =>
      'Dette er et anslag. Registrer den når den starter.';

  @override
  String get todayStatusAnyDay => 'Mensen kan komme når som helst nå';

  @override
  String todaySubPastEstimate(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other:
          '$days dager etter anslaget, fortsatt innenfor ditt vanlige vindu.',
      one: '1 dag etter anslaget, fortsatt innenfor ditt vanlige vindu.',
    );
    return '$_temp0';
  }

  @override
  String todayStatusLate(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Mensen er $days dager senere enn anslått',
      one: 'Mensen er 1 dag senere enn anslått',
    );
    return '$_temp0';
  }

  @override
  String get todaySubLate =>
      'Stress, reiser eller sykdom kan forsinke mensen. Hvis du kan være gravid, kan en test gi svar.';

  @override
  String get todayEditPeriod => 'Endre mens';

  @override
  String get todayLogPeriodStart => 'Registrer mensstart';

  @override
  String get todayLogFeels => 'Registrer hvordan du har det';

  @override
  String get todaySymptoms => 'Symptomer';

  @override
  String get todayLogTest => 'Registrer test';

  @override
  String get todayDailyInsights => 'Mine daglige innsikter';

  @override
  String get todayDailyGuides => 'Daglige guider';

  @override
  String get todayJournal => 'Min dagbok';

  @override
  String get todayPatterns => 'Mine mønstre';

  @override
  String get todayCycleHistory => 'Syklushistorikk';

  @override
  String get todayRingDay => 'Dag';

  @override
  String get todaySettingsTooltip => 'Innstillinger';

  @override
  String get todayOpenCalendar => 'Åpne kalender';

  @override
  String get todayEnergyToday => 'Energi i dag';

  @override
  String get todayFutureSnack =>
      'Du kan registrere i dag eller tidligere dager.';

  @override
  String get todayFertileEst => 'Fruktbart vindu (anslag)';

  @override
  String get todayOvulationEst => 'Eggløsning (anslag)';

  @override
  String get todayEstimatesOnly => 'Kun anslag. Ikke en prevensjonsmetode.';

  @override
  String todayDayCount(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dager',
      one: '1 dag',
    );
    return '$_temp0';
  }

  @override
  String get todayConfLearning => 'Lærer';

  @override
  String get todayConfLow => 'Lav sikkerhet';

  @override
  String get todayConfGood => 'God sikkerhet';

  @override
  String get todayConfHigh => 'Høy sikkerhet';

  @override
  String get todayNextPeriod => 'Neste mens';

  @override
  String todayMostLikely(String date) {
    return 'Mest sannsynlig: $date';
  }

  @override
  String todayNextSem(
    String from,
    String to,
    String likely,
    String confidence,
  ) {
    return 'Neste mens sannsynligvis mellom $from og $to, mest sannsynlig $likely. $confidence.';
  }

  @override
  String get todayEnergyModeNote =>
      'Energimodus er på, så I dag viser ingen enkelt dato.';

  @override
  String get todayHowEstimate => 'Slik anslår vi';

  @override
  String get todayHowLumaEstimates => 'Slik anslår Petaly';

  @override
  String todayWhyLearning(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other:
          'Basert på sykluslengden du har valgt ($days dager). Registrer neste mens, så begynner Petaly å lære rytmen din.',
      one: 'Basert på sykluslengden du har valgt (1 dag). Registrer neste mens, så begynner Petaly å lære rytmen din.',
    );
    return '$_temp0';
  }

  @override
  String todaySpanRange(int from, int to) {
    String _temp0 = intl.Intl.pluralLogic(
      to,
      locale: localeName,
      other: '$from–$to dager',
      one: '$from–$to dag',
    );
    return '$_temp0';
  }

  @override
  String todayWhyVaries(int n, String span) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other:
          'De siste $n syklusene dine varte $span, så vinduet er bredere. Det er vanlig, og det blir skarpere jo mer du registrerer.',
      one:
          'Den siste syklusen din varte $span, så vinduet er bredere. Det er vanlig, og det blir skarpere jo mer du registrerer.',
    );
    return '$_temp0';
  }

  @override
  String todayWhyFewBased(int n, String span) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Basert på $n registrerte sykluser ($span).',
      one: 'Basert på 1 registrert syklus ($span).',
    );
    return '$_temp0';
  }

  @override
  String todayWhyFewMore(int more) {
    String _temp0 = intl.Intl.pluralLogic(
      more,
      locale: localeName,
      other: 'Registrer $more til for å gjøre den skarpere.',
      one: 'Registrer 1 til for å gjøre den skarpere.',
    );
    return '$_temp0';
  }

  @override
  String todayWhySteady(int n, String span) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Basert på de siste $n syklusene dine ($span).',
      one: 'Basert på den siste syklusen din ($span).',
    );
    return '$_temp0';
  }

  @override
  String get todayExpOwnTitle => 'Fra din egen mens';

  @override
  String get todayExpOwnBody =>
      'Vi tar snittet av de siste 6 syklusene dine. Før det bruker vi sykluslengden du valgte.';

  @override
  String get todayExpWindowTitle => 'Et vindu, ikke én dag';

  @override
  String get todayExpWindowBody =>
      'Sykluser flytter seg noen dager, så vi viser dagene mensen sannsynligvis starter. Jo mer syklusene varierer, desto bredere blir vinduet.';

  @override
  String get todayExpSureTitle => 'Hvor sikre vi er';

  @override
  String get todayExpSureBody =>
      'Lærer: ingen hel syklus ennå. Lav: 1–2 sykluser eller sykluser som varierer mye. God og høy: 3 eller flere jevne sykluser.';

  @override
  String get todayExpLearnTitle => 'Den lærer mens du registrerer';

  @override
  String get todayExpLearnBody =>
      'Hver mens du registrerer oppdaterer vinduet med en gang.';

  @override
  String get todayExpDisclaimer =>
      'Kun anslag, ikke medisinske råd eller en prevensjonsmetode.';

  @override
  String get todayPlanTitle => 'Dagsplanen din';

  @override
  String get todayPlanEnergyQ => 'Hvordan er energien din?';

  @override
  String get todayPlanLow => 'Lav';

  @override
  String get todayPlanSteady => 'Jevn';

  @override
  String get todayPlanHigh => 'Høy';

  @override
  String todayPlanMove(int minutes) {
    return 'Bevegelse · $minutes min';
  }

  @override
  String get todayPlanMeal => 'Måltidsidé';

  @override
  String get todayPlanCare => 'Egenomsorg';

  @override
  String todayPlanSwap(String title) {
    return 'Bytt: $title';
  }

  @override
  String get todayPlanStop => 'Stopp hvis noe gjør vondt.';

  @override
  String get todayPlanUndone => 'Merk som ikke ferdig';

  @override
  String get todayPlanDone => 'Merk som ferdig';

  @override
  String get todayIdeaMoveStrollTitle => 'En rolig tur ute';

  @override
  String get todayIdeaMoveStrollSteps =>
      'Velg en flat rute. Gå i rolig tempo, og senk farten de siste minuttene.';

  @override
  String get todayIdeaMoveChairTitle => 'Rolig bevegelse på stol';

  @override
  String get todayIdeaMoveChairSteps =>
      'Sitt godt, rull skuldrene og drei anklene. Veksle mellom rolig marsj sittende og pauser.';

  @override
  String get todayIdeaMoveLoopTitle => 'En runde i nabolaget';

  @override
  String get todayIdeaMoveLoopSteps =>
      'Start med en rolig gåtur. Øk tempoet til det kjennes behagelig, og avslutt rolig.';

  @override
  String get todayIdeaMoveStretchTitle => 'En strekkpause stående';

  @override
  String get todayIdeaMoveStretchSteps =>
      'Marsjer rolig på stedet. Veksle mellom sidestrekk og rolige leggstrekk, med pauser mellom bevegelsene.';

  @override
  String get todayIdeaMoveBriskTitle => 'Intervaller med rask gange';

  @override
  String get todayIdeaMoveBriskSteps =>
      'Gå rolig for å varme opp. Veksle mellom ett minutt rask gange og ett minutt rolig tempo. Ro ned sakte.';

  @override
  String get todayIdeaMoveCircuitTitle => 'En runde i stua';

  @override
  String get todayIdeaMoveCircuitSteps =>
      'Varm opp med rolig marsj. Veksle mellom å reise deg fra stolen, push-ups mot veggen og sidesteg, med hvile mellom rundene.';

  @override
  String get todayIdeaMealChickpeaTitle => 'Kikertbolle med sitron';

  @override
  String get todayIdeaMealChickpeaSteps =>
      'Skyll kikertene og skjær agurk i skiver. Bland med kokt ris, sitronsaft og olivenolje.';

  @override
  String get todayIdeaMealOatsTitle => 'Havregrøt med peanøttsmør';

  @override
  String get todayIdeaMealOatsSteps =>
      'Kok havregryn i vann til de er myke. Rør inn peanøttsmør og topp med bananskiver.';

  @override
  String get todayIdeaMealLentilTitle => 'Toast med linser og tomat';

  @override
  String get todayIdeaMealLentilSteps =>
      'Varm kokte linser med hakkede tomater. Legg over ristet brød og strø over friske urter.';

  @override
  String get todayIdeaMealAvocadoTitle => 'Avokadotoast med lime';

  @override
  String get todayIdeaMealAvocadoSteps =>
      'Mos avokado med limesaft. Smør på toast og topp med tomatskiver.';

  @override
  String get todayIdeaMealYogurtTitle => 'Yoghurtbolle med bær';

  @override
  String get todayIdeaMealYogurtSteps =>
      'Ha naturell yoghurt i en bolle. Tilsett bær, havregryn og litt kanel.';

  @override
  String get todayIdeaMealTunaTitle => 'Wrap med tunfisk og agurk';

  @override
  String get todayIdeaMealTunaSteps =>
      'Bland hermetisk tunfisk med sitronsaft og olivenolje. Legg på agurkskiver og rull inn i en tortilla.';

  @override
  String get todayIdeaCareOutsideTitle => 'Et rolig minutt ute';

  @override
  String get todayIdeaCareOutsideSteps =>
      'Gå ut eller sett deg ved et vindu. Legg merke til tre lyder rundt deg og la skuldrene slappe av.';

  @override
  String get todayIdeaCareEveningTitle => 'Legg til rette for en rolig kveld';

  @override
  String get todayIdeaCareEveningSteps =>
      'Velg et tidspunkt for å roe ned. Finn frem noe koselig å lese og demp et lys i nærheten.';

  @override
  String get todayIdeaCarePauseTitle => 'En pause mellom oppgaver';

  @override
  String get todayIdeaCarePauseSteps =>
      'Legg bort telefonen, sett deg godt til rette og gi deg selv et minutt før neste oppgave.';

  @override
  String get todayPregJournal => 'Svangerskapsdagboken din';

  @override
  String get todayPregDueToday => 'Termindatoen din er i dag';

  @override
  String get todayPregTimeline => 'Svangerskapet ditt over tid';

  @override
  String todayPregDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dager til termin',
      one: '1 dag til termin',
    );
    return '$_temp0';
  }

  @override
  String todayPregDueDate(String date) {
    return 'Anslått termin · $date';
  }

  @override
  String get todayPregDueHelp => 'Anslått termin';

  @override
  String get todayPregAddDue => 'Legg til anslått termin';

  @override
  String get todayPregEditDue => 'Endre termin';

  @override
  String get todayPregClear => 'Fjern dato';

  @override
  String get calGoToday => 'Gå til i dag';

  @override
  String get calMonth => 'Måned';

  @override
  String get calYear => 'År';

  @override
  String get calPrevMonth => 'Forrige måned';

  @override
  String get calNextMonth => 'Neste måned';

  @override
  String get calPrevYear => 'Forrige år';

  @override
  String get calNextYear => 'Neste år';

  @override
  String get calPredictionsUpdated => 'Prognosene er oppdatert';

  @override
  String get calSaveError => 'Kunne ikke lagre mensdagene dine. Prøv igjen.';

  @override
  String get calLegendPredicted => 'Forventet mens';

  @override
  String get calLegendPossible => 'Kan starte (bredt vindu)';

  @override
  String get calPredictedEst => 'Forventet mens (anslag)';

  @override
  String calCycleDay(int day) {
    return 'Syklusdag $day';
  }

  @override
  String get calPeriodStarted => 'Mensen startet';

  @override
  String calFlow(String flow) {
    return 'Blødning: $flow';
  }

  @override
  String calOvulationTest(String result) {
    return 'Eggløsningstest: $result';
  }

  @override
  String calPregnancyTest(String result) {
    return 'Graviditetstest: $result';
  }

  @override
  String calWater(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count glass vann',
      one: '1 glass vann',
    );
    return '$_temp0';
  }

  @override
  String get calFutureEmpty => 'Du kan registrere denne dagen når den kommer.';

  @override
  String get calNothingLogged =>
      'Ingen symptomer eller aktiviteter registrert.';

  @override
  String get calLogDay => 'Registrer denne dagen';

  @override
  String get calEditDay => 'Endre denne dagen';

  @override
  String get calStatPeriodDays => 'Registrerte mensdager';

  @override
  String get calStatCycles => 'Sykluser fulgt';

  @override
  String get calNoDataBanner => 'Registrer siste mens for å se prognoser.';

  @override
  String get calTapDays => 'Trykk på dagene du hadde mens.';

  @override
  String calDaysSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dager valgt',
      one: '1 dag valgt',
    );
    return '$_temp0';
  }

  @override
  String get calSaving => 'Lagrer…';

  @override
  String get calFooterHint =>
      'Trykk på en dag for å endre den. Fremtidige dager kan ikke registreres ennå.';

  @override
  String get calSemSeparator => ', ';

  @override
  String get calSemLogged => 'registrert mens';

  @override
  String get calSemPredicted => 'forventet mens';

  @override
  String get calSemPossible => 'mensen kan starte';

  @override
  String get calSemFertile => 'anslått fruktbart vindu';

  @override
  String get calSemOvulation => 'anslått eggløsning';

  @override
  String get calSemToday => 'i dag';

  @override
  String get calSemHasLog => 'har en registrering';

  @override
  String get calSemUnavailable => 'ikke tilgjengelig';

  @override
  String get insNeeds3 => 'Trenger 3 sykluser';

  @override
  String get insVeryRegular => 'Svært regelmessig';

  @override
  String get insFairlyRegular => 'Ganske regelmessig';

  @override
  String get insIrregular => 'Uregelmessig';

  @override
  String get insAvgCycle => 'Snitt syklus';

  @override
  String get insPeriodSetting => 'Menslengde (innstilling)';

  @override
  String get insAvgPeriod => 'Snitt menslengde';

  @override
  String get insCyclesLogged => 'Registrerte sykluser';

  @override
  String get insRegularity => 'Regelmessighet';

  @override
  String insUnitDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'dager',
      one: 'dag',
    );
    return '$_temp0';
  }

  @override
  String get insLog2 => 'Registrer 2 menser for å se sykluslengden din.';

  @override
  String get insUntilThen =>
      'Inntil da kommer tallene over fra innstillingene dine.';

  @override
  String get insTopSymptoms => 'Mest registrerte symptomer';

  @override
  String get insSymptomsEmpty =>
      'Registrer symptomene dine i noen dager for å se mønstre.';

  @override
  String get insTopMoods => 'Mest registrerte humør';

  @override
  String get insMoodsEmpty =>
      'Registrer humøret ditt i noen dager for å se mønstre.';

  @override
  String insDaySoFar(int day) {
    return 'Dag $day så langt';
  }

  @override
  String get insYourCycles => 'Syklusene dine';

  @override
  String get insShowFewer => 'Vis færre';

  @override
  String get insSeeAll => 'Se alle';

  @override
  String get insDashHint =>
      'Hver strek er én dag. Mørkerosa streker er mensdager.';

  @override
  String insSemPeriodDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mensdager',
      one: '1 mensdag',
    );
    return '$_temp0';
  }

  @override
  String get insPeriodLength => 'Menslengde';

  @override
  String insPeriodsLast(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Mensen din varer i snitt $days dager',
      one: 'Mensen din varer i snitt 1 dag',
    );
    return '$_temp0';
  }

  @override
  String get msgReview => 'Se registreringen din';

  @override
  String get msgReviewSub => 'Åpne humøret og symptomene du registrerte i dag.';

  @override
  String get msgCheckin => 'Din daglige innsjekk';

  @override
  String get msgCheckinSub => 'Registrer hvordan du har det i dag.';

  @override
  String get msgCalendar => 'Sykluskalenderen din';

  @override
  String get msgCalendarSub =>
      'Bla gjennom tidligere dager og endre en registrering.';

  @override
  String get msgGuides => 'Guider for dagen din';

  @override
  String get msgGuidesSub => 'Les om kalenderen, bevegelse og måltider.';

  @override
  String get tdAskDefault => 'Hvorfor føler du deg slik i dag? Spør Petaly';

  @override
  String get tdAskPeriodQ =>
      'Hva kan hjelpe meg å føle meg bedre under mensen?';

  @override
  String get tdLogSymptoms => 'Registrer symptomer';

  @override
  String get tdLoggedToday => 'Registrert i dag';

  @override
  String get tdSymptomsToExpect => 'Symptomer du kan merke';

  @override
  String get tdChanceTitle => 'Sjanse for graviditet i dag';

  @override
  String get tdChanceLow => 'Lav';

  @override
  String get tdChanceMedium => 'Middels';

  @override
  String get tdChanceHigh => 'Høy';

  @override
  String get tdChanceLowBody =>
      'Du er utenfor det beregnede fruktbare vinduet ditt. Sjansen er lavere, men aldri null.';

  @override
  String get tdChanceHighBody =>
      'Du er i det beregnede fruktbare vinduet ditt. Sædceller kan leve opptil 5 dager, og egget omtrent 1 dag etter eggløsning.';

  @override
  String get tdStEstimateT => 'Bare et anslag';

  @override
  String get tdStEstimateB =>
      'Disse dagene er beregnet ut fra registreringene dine og kan være feil. Petaly er ikke et prevensjonsmiddel.';

  @override
  String get tdStMen1T => 'Under mensen';

  @override
  String get tdStMen1B =>
      'Kramper, lite energi og vondt i korsryggen er vanlig de første dagene, mens livmoren støter ut slimhinnen.';

  @override
  String get tdStMen2T => 'Dette kan hjelpe';

  @override
  String get tdStMen2B =>
      'Varme på magen, rolig bevegelse, nok vann og jernrik mat som linser eller spinat.';

  @override
  String get tdStMen3T => 'Når du bør gå til lege';

  @override
  String get tdStMen3B =>
      'Hvis du fyller et bind eller en tampong hver time i flere timer, har sterke smerter eller føler deg svimmel, snakk med en lege.';

  @override
  String get tdStFol1T => 'Energien kommer tilbake';

  @override
  String get tdStFol1B =>
      'Østrogenet stiger etter mensen. Mange føler seg lettere, mer fokusert og mer sosial.';

  @override
  String get tdStFol2T => 'Hud og humør';

  @override
  String get tdStFol2B =>
      'I denne fasen er huden ofte klarere og humøret jevnere.';

  @override
  String get tdStFol3T => 'Utnytt det';

  @override
  String get tdStFol3B =>
      'En fin tid for en ny vane eller en tøffere økt, hvis du har lyst.';

  @override
  String get tdStFer1T => 'Dine fruktbare dager';

  @override
  String get tdStFer1B =>
      'Utflod kan bli klarere og glattere, og lysten kan øke.';

  @override
  String get tdStFer2T => 'Små tegn';

  @override
  String get tdStFer2B =>
      'Noen kjenner litt oppblåsthet, ømme bryster eller et kort stikk på den ene siden nederst i magen.';

  @override
  String get tdStOvu1T => 'Rundt eggløsning';

  @override
  String get tdStOvu1B =>
      'Et egg slippes ut. Noen kjenner et kort stikk på den ene siden nederst i magen.';

  @override
  String get tdStOvu2T => 'Kroppens tegn';

  @override
  String get tdStOvu2B =>
      'Klar, tøyelig utflod er vanlig, og kroppstemperaturen stiger litt etterpå.';

  @override
  String get tdStLut1T => 'Før mensen';

  @override
  String get tdStLut1B =>
      'Progesteronet stiger, så faller begge hormonene. Oppblåsthet, søtsug, ømme bryster og humørsvingninger er vanlig.';

  @override
  String get tdStLut2T => 'Dette kan hjelpe';

  @override
  String get tdStLut2B =>
      'Jevne måltider, mindre salt og koffein, god søvn og rolig bevegelse kan lindre PMS.';

  @override
  String get tdStLut3T => 'Når du bør gå til lege';

  @override
  String get tdStLut3B =>
      'Hvis humørsvingningene er veldig sterke eller går ut over hverdagen, snakk med en lege. Det finnes hjelp.';

  @override
  String get tdStoryClose => 'Lukk';

  @override
  String get tdStoryNext => 'Neste';

  @override
  String get tdStoryPrev => 'Forrige';

  @override
  String get tdStoryAsk => 'Spør Petaly om dette';

  @override
  String get tdMyCycles => 'Syklusene mine';

  @override
  String get tdPrevCycle => 'Lengde på forrige syklus';

  @override
  String get tdPrevPeriod => 'Lengde på forrige mens';

  @override
  String get tdNormal => 'Normal';

  @override
  String get tdOutside => 'Utenfor vanlig område';

  @override
  String get tdRangesNote =>
      'Vanlige områder: syklus 21–35 dager, mens 2–7 dager. Kun kunnskap, ikke en diagnose.';

  @override
  String get tdCyclesEmpty =>
      'Registrer to menstruasjoner for å se sykluslengden her.';

  @override
  String get tdLogPast => 'Registrer tidligere mens';

  @override
  String tdAskSymptom(String symptom) {
    return '$symptom i dag? Spør Petaly hvorfor';
  }

  @override
  String tdAskSymptomQ(String symptom) {
    return 'Jeg registrerte $symptom i dag. Hvorfor kan det være, og hva kan hjelpe?';
  }

  @override
  String tdAskPeriod(int day) {
    return 'Dag $day av mensen? Spør Petaly hva som hjelper';
  }

  @override
  String tdStoryOf(int index, int total) {
    return 'Historie $index av $total';
  }

  @override
  String get tdGreetMorning => 'God morgen';

  @override
  String get tdGreetAfternoon => 'God ettermiddag';

  @override
  String get tdGreetEvening => 'God kveld';

  @override
  String tdGreetName(String greeting, String name) {
    return '$greeting, $name';
  }

  @override
  String get tdNoteTitle => 'Petalys notat';

  @override
  String get tdFeelTitle => 'Hvordan har du det i dag?';

  @override
  String get tdFeelSaved => 'Lagret for i dag';

  @override
  String get tdAskWhy => 'Spør Petaly hvorfor';

  @override
  String get tdAskPill => 'Spør Petaly om hva som helst';

  @override
  String tdCycleDay(int day) {
    return 'Syklusdag $day';
  }

  @override
  String get tdPhaseTrack => 'Syklusfasene dine';

  @override
  String get tdPhPeriod => 'Mens';

  @override
  String get tdPhFollicular => 'Follikkel';

  @override
  String get tdPhOvulation => 'Eggløsning';

  @override
  String get tdPhLuteal => 'Luteal';

  @override
  String get ttcFertileTitle => 'Det fruktbare vinduet er åpent';

  @override
  String get ttcFertileBody =>
      'Dette er de beste dagene å prøve. Eggløsningstester kan vise hormontoppen 24 til 36 timer før eggløsning.';

  @override
  String get ttcSoonBody =>
      'Begynn med eggløsningstester noen dager før, til samme tid hver dag.';

  @override
  String get ttcTestInBody =>
      'Testene er mest pålitelige fra dagen mensen skulle komme, med mindre den kommer før.';

  @override
  String get ttcTestNow => 'Du kan ta en graviditetstest nå';

  @override
  String get ttcTestNowBody =>
      'Mensen skulle kommet nå. De fleste tester er pålitelige fra i dag, og morgenurin gir tydeligst svar.';

  @override
  String get ttcPositiveTitle => 'En positiv graviditetstest?';

  @override
  String get ttcPositiveBody =>
      'Gratulerer! Selv en svak strek betyr vanligvis graviditet. Bestill time for å bekrefte, og la Petaly følge svangerskapet.';

  @override
  String get ttcSwitch => 'Bytt til graviditetsmodus';

  @override
  String get ttcLogOvu => 'Registrer eggløsningstest';

  @override
  String get ttcLogPreg => 'Registrer graviditetstest';

  @override
  String get ttcStripTitle => 'Les av eggløsningstesten';

  @override
  String get ttcStripHint =>
      'Skyv til testlinjen ligner den på strimmelen din.';

  @override
  String get ttcControl => 'Kontrollinje';

  @override
  String get ttcTestLine => 'Testlinje';

  @override
  String get ttcStripNeg => 'Lysere enn kontrollinjen: negativ.';

  @override
  String get ttcStripClose =>
      'Nesten like mørk: toppen kan være på vei. Test igjen senere i dag.';

  @override
  String get ttcStripPos =>
      'Like mørk eller mørkere: positiv. Eggløsning er sannsynlig de neste 24 til 36 timene.';

  @override
  String get ttcStripDone => 'Ferdig';

  @override
  String get ttcReadStrip => 'Les av strimmelen';

  @override
  String ttcSoonTitle(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Fruktbart vindu om $days dager',
      one: 'Fruktbart vindu i morgen',
    );
    return '$_temp0';
  }

  @override
  String ttcTestIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Graviditetstest om $days dager',
      one: 'Graviditetstest i morgen',
    );
    return '$_temp0';
  }

  @override
  String ttcTests(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count eggløsningstester denne syklusen',
      one: '1 eggløsningstest denne syklusen',
      zero: 'Ingen eggløsningstest denne syklusen ennå',
    );
    return '$_temp0';
  }

  @override
  String ttcLhPositive(String date) {
    return 'Positiv $date. Eggløsning følger vanligvis innen 1 til 2 dager (anslag).';
  }

  @override
  String get wrTitle => 'Ukesrapporten din';

  @override
  String get wrLockedBody =>
      'Hver uke leser Petaly registreringene dine og skriver et kort, personlig sammendrag: hva som endret seg, hva som skilte seg ut, og ett tips for uken som kommer.';

  @override
  String get wrCreate => 'Skriv rapporten min';

  @override
  String get wrWriting => 'Petaly skriver rapporten din…';

  @override
  String get wrNotEnough =>
      'Registrer minst 2 dager denne uken for å få rapporten.';

  @override
  String get wrUpdate => 'Oppdater rapporten';

  @override
  String get wrNote =>
      'Skrevet av KI ut fra registreringene dine. Kun kunnskap, ikke medisinske råd.';

  @override
  String wrWeekOf(String date) {
    return 'Uken fra $date';
  }

  @override
  String get wgEmpty => 'Åpne Petaly for å registrere mensen';

  @override
  String get wgUpdate => 'Åpne Petaly for å oppdatere';

  @override
  String get wgPeriodToday => 'Mensen kan starte i dag';

  @override
  String get wgDiscreetToday => 'Neste: i dag';

  @override
  String get wgEnergy => 'Planlegg dagen etter energien din';

  @override
  String get wgName => 'Syklusen din i dag';

  @override
  String get wgDescription => 'Syklusdag, fase og neste mens med ett blikk.';

  @override
  String wgDay(int day) {
    return 'Dag $day';
  }

  @override
  String wgPeriodIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Mens om $days dager',
      one: 'Mens om 1 dag',
    );
    return '$_temp0';
  }

  @override
  String wgDiscreetIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Neste om $days dager',
      one: 'Neste om 1 dag',
    );
    return '$_temp0';
  }

  @override
  String wgPeriodDay(int day) {
    return 'Mens · dag $day';
  }

  @override
  String wgLate(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Mensen $days dager forsinket',
      one: 'Mensen 1 dag forsinket',
    );
    return '$_temp0';
  }
}
