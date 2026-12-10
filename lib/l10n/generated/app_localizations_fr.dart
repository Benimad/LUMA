// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get accTitle => 'Compte et sauvegarde';

  @override
  String get accRowSignedOut => 'Sauvegardez vos données';

  @override
  String get accHeroTitle => 'Gardez vos données en sécurité';

  @override
  String get accHeroBody =>
      'Petaly fonctionne sans compte et vos données restent sur ce téléphone. Connectez-vous pour garder une sauvegarde privée et tout retrouver sur un nouveau téléphone.';

  @override
  String get accPrivacy =>
      'Seul votre compte peut lire votre sauvegarde, et vous pouvez la supprimer à tout moment.';

  @override
  String get accApple => 'Continuer avec Apple';

  @override
  String get accGoogle => 'Continuer avec Google';

  @override
  String get accOr => 'ou';

  @override
  String get accEmailHint => 'Votre e-mail';

  @override
  String get accSendLink => 'M’envoyer un lien de connexion';

  @override
  String get accEmailInvalid => 'Saisissez une adresse e-mail valide.';

  @override
  String get accSentTitle => 'Consultez vos e-mails';

  @override
  String get accResend => 'Renvoyer';

  @override
  String get accUseOther => 'Utiliser une autre adresse';

  @override
  String get accBackupTitle => 'Sauvegarde';

  @override
  String get accNever => 'Pas encore sauvegardé';

  @override
  String get accSaving => 'Sauvegarde…';

  @override
  String get accFailed =>
      'Échec de la sauvegarde. Vérifiez votre connexion et réessayez.';

  @override
  String get accAuto => 'Sauvegarde automatique';

  @override
  String get accAutoHint => 'Quelques secondes après chaque modification.';

  @override
  String get accBackUpNow => 'Sauvegarder maintenant';

  @override
  String get accRestore => 'Restaurer la sauvegarde';

  @override
  String get accRestoreTitle => 'Restaurer votre sauvegarde ?';

  @override
  String get accRestoreBody =>
      'Les données de ce téléphone seront remplacées par la sauvegarde de votre compte.';

  @override
  String get accRestoreConfirm => 'Restaurer';

  @override
  String get accSignOut => 'Se déconnecter';

  @override
  String get accSignOutHint => 'Vos données restent sur ce téléphone.';

  @override
  String get accDelete => 'Supprimer le compte';

  @override
  String get accDeleteTitle => 'Supprimer votre compte ?';

  @override
  String get accDeleteBody =>
      'Cela supprime définitivement votre compte et sa sauvegarde. Les données de ce téléphone restent.';

  @override
  String get accDeleted => 'Votre compte a été supprimé.';

  @override
  String get accSignedOutToast =>
      'Déconnectée. Vos données sont toujours sur ce téléphone.';

  @override
  String get accRestored => 'Votre sauvegarde est restaurée.';

  @override
  String get accBackedUp => 'Sauvegardé.';

  @override
  String get accChoiceTitle => 'Une sauvegarde a été trouvée';

  @override
  String get accUseBackup => 'Utiliser la sauvegarde';

  @override
  String get accKeepPhone => 'Garder les données de ce téléphone';

  @override
  String get accKeepPhoneHint =>
      'La sauvegarde sera remplacée par les données de ce téléphone.';

  @override
  String get accErrUnavailable =>
      'Les comptes ne sont pas disponibles dans cette version.';

  @override
  String get accErrOffline =>
      'Connexion impossible. Vérifiez votre connexion internet et réessayez.';

  @override
  String get accErrFailed => 'Un problème est survenu. Réessayez.';

  @override
  String get accCancel => 'Annuler';

  @override
  String accSentBody(String email) {
    return 'Nous avons envoyé un lien de connexion à $email. Ouvrez-le sur ce téléphone pour vous connecter. Cela peut prendre une minute.';
  }

  @override
  String accSignedInAs(String name) {
    return 'Connectée en tant que $name';
  }

  @override
  String accLast(String time) {
    return 'Dernière sauvegarde : $time';
  }

  @override
  String accChoiceBody(String date) {
    return 'Votre compte a une sauvegarde du $date, et ce téléphone contient aussi des données. Lesquelles voulez-vous garder ?';
  }

  @override
  String get advTitle => 'Conseils du jour';

  @override
  String get advSubtitle =>
      'Des lectures courtes et claires sur votre cycle et votre corps.';

  @override
  String get advSearchHint => 'Rechercher un article';

  @override
  String get advClearSearch => 'Effacer la recherche';

  @override
  String get advAll => 'Tous';

  @override
  String get advSaved => 'Enregistrés';

  @override
  String get advGettingStarted => 'Pour bien commencer';

  @override
  String get advSeeAll => 'Tout voir';

  @override
  String advSeeAllIn(String section) {
    return 'Tout voir dans $section';
  }

  @override
  String advFeatured(String category) {
    return 'À la une · $category';
  }

  @override
  String advFeaturedLabel(String title) {
    return 'À la une : $title';
  }

  @override
  String get advRead => 'Lire';

  @override
  String advReadingTime(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes min de lecture',
    );
    return '$_temp0';
  }

  @override
  String advReadingTimeLong(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minutes de lecture',
      one: '1 minute de lecture',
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
      zero: '0 article',
    );
    return '$_temp0';
  }

  @override
  String advNoMatchTitle(String query) {
    return 'Aucun article ne correspond à « $query ».';
  }

  @override
  String get advNoMatchHint =>
      'Essayez un autre mot, comme crampes, sommeil ou ovulation.';

  @override
  String get advSavedEmptyTitle => 'Rien d’enregistré pour l’instant.';

  @override
  String get advSavedEmptyHint =>
      'Touchez le marque-page en haut d’un article pour le garder ici et le lire plus tard.';

  @override
  String get advSaveArticle => 'Enregistrer l’article';

  @override
  String get advRemoveSaved => 'Retirer des enregistrés';

  @override
  String get advDoctorTitle => 'Quand consulter un médecin';

  @override
  String get advSources => 'Sources';

  @override
  String get advEducationNote =>
      'Information uniquement, pas un avis médical. Si quelque chose vous inquiète, parlez-en à un médecin ou à une infirmière.';

  @override
  String get advKeepReading => 'À lire aussi';

  @override
  String get advCatCycle => 'Votre cycle';

  @override
  String get advCatPeriods => 'Règles';

  @override
  String get advCatSymptoms => 'Symptômes et corps';

  @override
  String get advCatFertility => 'Fertilité et projet bébé';

  @override
  String get advCatPregnancy => 'Grossesse : l’essentiel';

  @override
  String get advCatMind => 'Esprit et humeur';

  @override
  String get advCatNutrition => 'Alimentation et mouvement';

  @override
  String get advCatApp => 'Utiliser Petaly';

  @override
  String get askTitle => 'Demandez à Petaly';

  @override
  String get askIntro =>
      'Pourquoi vous sentez-vous ainsi aujourd’hui ? Des réponses basées sur vos propres données.';

  @override
  String get askEducation => 'Information uniquement, pas un avis médical.';

  @override
  String get askSuggestToday => 'Pourquoi je me sens comme ça aujourd’hui ?';

  @override
  String get askSuggestTired => 'Pourquoi suis-je si fatiguée ?';

  @override
  String get askSuggestNormal => 'Qu’est-ce qui est normal pendant mon cycle ?';

  @override
  String get askSuggestCravings =>
      'Pourquoi ai-je des fringales avant mes règles ?';

  @override
  String get askHint => 'Une question sur votre corps ou votre cycle…';

  @override
  String get askSend => 'Envoyer';

  @override
  String get askThinking =>
      'Petaly réfléchit… cela peut prendre jusqu’à une minute.';

  @override
  String get askConsentTitle => 'Avant votre première question';

  @override
  String get askConsentBody =>
      'Pour répondre, Petaly envoie votre question et un résumé de vos données (jour et phase du cycle, durée de vos cycles, et ce que vous avez noté ces 7 derniers jours : flux, symptômes, humeurs, habitudes) à un service d’IA géré par Google. Jamais votre prénom, vos notes, vos rapports ni votre poids. Petaly ne conserve rien. Les réponses sont informatives, pas un avis médical.';

  @override
  String get askConsentAgree => 'J’accepte';

  @override
  String get askConsentNotNow => 'Pas maintenant';

  @override
  String get askLimit =>
      'Vous avez utilisé les questions gratuites du jour. Revenez demain.';

  @override
  String get askErrNotConfigured =>
      'L’assistant n’est pas encore prêt. Réessayez plus tard.';

  @override
  String get askErrBusy =>
      'Beaucoup de questions en ce moment. Réessayez dans une minute.';

  @override
  String get askErrOffline =>
      'Impossible de joindre l’assistant. Vérifiez votre connexion.';

  @override
  String get askErrFailed => 'Un problème est survenu. Réessayez.';

  @override
  String get askNewChat => 'Nouvelle conversation';

  @override
  String get askNotSaved => 'Cette conversation n’est pas enregistrée.';

  @override
  String askLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count questions gratuites restantes aujourd’hui',
      one: '1 question gratuite restante aujourd’hui',
    );
    return '$_temp0';
  }

  @override
  String get bdEnergy => 'Énergie';

  @override
  String get bdSleep => 'Sommeil';

  @override
  String get bdMood => 'Humeur';

  @override
  String get bdFromLog => 'D\'après votre journal';

  @override
  String get bdEnergyV0 => 'Plus basse';

  @override
  String get bdEnergyV1 => 'En hausse';

  @override
  String get bdEnergyV2 => 'Au top';

  @override
  String get bdEnergyV3 => 'Plus douce';

  @override
  String get bdSleepV0 => 'Besoin de repos';

  @override
  String get bdSleepV1 => 'Réparateur';

  @override
  String get bdSleepV2 => 'Plutôt stable';

  @override
  String get bdSleepV3 => 'Plus léger';

  @override
  String get bdMoodV0 => 'Tournée vers soi';

  @override
  String get bdMoodV1 => 'Plus légère';

  @override
  String get bdMoodV2 => 'Sociable';

  @override
  String get bdMoodV3 => 'Plus sensible';

  @override
  String get bdEnergyB0 =>
      'Les hormones sont au plus bas pendant les règles, beaucoup de personnes se sentent plus lentes. Bouger en douceur et manger des aliments riches en fer peut aider.';

  @override
  String get bdEnergyB1 =>
      'L\'œstrogène remonte après les règles. Beaucoup de personnes ont plus d\'énergie et de concentration : un bon moment pour lancer de nouvelles choses.';

  @override
  String get bdEnergyB2 =>
      'Autour de l\'ovulation, l\'œstrogène atteint son pic. Beaucoup de personnes se sentent au maximum de leur énergie et plus sociables.';

  @override
  String get bdEnergyB3 =>
      'La progestérone monte après l\'ovulation. L\'énergie baisse souvent un peu, surtout les derniers jours avant les règles.';

  @override
  String get bdSleepB0 =>
      'Les crampes et les variations hormonales peuvent perturber le sommeil pendant les règles. Se coucher plus tôt et un peu de chaleur peuvent aider.';

  @override
  String get bdSleepB1 =>
      'Beaucoup de personnes dorment bien dans cette phase. Une heure de coucher régulière aide à faire le plein de repos.';

  @override
  String get bdSleepB2 =>
      'Le sommeil est souvent stable autour de l\'ovulation. La lumière du matin aide à garder votre rythme.';

  @override
  String get bdSleepB3 =>
      'La progestérone réchauffe un peu le corps, le sommeil peut donc être plus léger avant les règles. Une chambre plus fraîche peut aider.';

  @override
  String get bdMoodB0 =>
      'Beaucoup de personnes ont besoin de calme pendant les règles. C\'est un bon moment pour ralentir et prendre soin de soi.';

  @override
  String get bdMoodB1 =>
      'L\'œstrogène qui remonte améliore souvent l\'humeur et la motivation. Remarquez ce qui vous semble facile cette semaine.';

  @override
  String get bdMoodB2 =>
      'Beaucoup de personnes se sentent plus confiantes et sociables autour de l\'ovulation.';

  @override
  String get bdMoodB3 =>
      'Les variations hormonales peuvent rendre les émotions plus fortes avant les règles. C\'est fréquent, et ça passe.';

  @override
  String get bdAskEnergy =>
      'Pourquoi mon énergie est-elle comme ça aujourd\'hui ?';

  @override
  String get bdAskSleep =>
      'Pourquoi mon sommeil change-t-il pendant mon cycle ?';

  @override
  String get bdAskMood =>
      'Pourquoi mon humeur change-t-elle pendant mon cycle ?';

  @override
  String get cvPredicted => 'Prévues';

  @override
  String get cvFertile => 'Fertile';

  @override
  String get cvMayStart => 'Début possible';

  @override
  String get cvEstimates =>
      'Les jours prévus, la fenêtre fertile et l\'ovulation sont des estimations.';

  @override
  String get appName => 'Petaly';

  @override
  String get commonContinue => 'Continuer';

  @override
  String get commonDone => 'Terminé';

  @override
  String get commonCancel => 'Annuler';

  @override
  String get commonSave => 'Enregistrer';

  @override
  String get commonBack => 'Retour';

  @override
  String get commonClose => 'Fermer';

  @override
  String get commonSkipForNow => 'Passer pour l’instant';

  @override
  String get commonGotIt => 'Compris';

  @override
  String get commonTryAgain => 'Réessayez.';

  @override
  String get commonToday => 'Aujourd’hui';

  @override
  String get settingsLanguage => 'Langue';

  @override
  String get settingsLanguageSystem => 'Langue du téléphone';

  @override
  String get settingsLanguageSheetTitle => 'Choisissez votre langue';

  @override
  String settingsLanguageSystemHint(String language) {
    return 'Suit votre téléphone : $language';
  }

  @override
  String get logPrevDay => 'Jour précédent';

  @override
  String get logNextDay => 'Jour suivant';

  @override
  String logCycleDay(int day) {
    return 'Jour $day du cycle';
  }

  @override
  String get logSearchHint => 'Rechercher symptômes, humeur, tests…';

  @override
  String get logSearchClear => 'Effacer la recherche';

  @override
  String logNoMatch(String query) {
    return 'Aucun résultat pour « $query ». Essayez un autre mot.';
  }

  @override
  String get logCategories => 'Catégories';

  @override
  String get logEdit => 'Modifier';

  @override
  String get logEditCategories => 'Modifier les catégories';

  @override
  String get logSaveDay => 'Enregistrer la journée';

  @override
  String get logSavedToday => 'Enregistré pour aujourd’hui.';

  @override
  String logSavedOn(String date) {
    return 'Enregistré : $date.';
  }

  @override
  String get logSaveDayError =>
      'Impossible d’enregistrer cette journée. Réessayez.';

  @override
  String get logSaveStorageError =>
      'Impossible d’enregistrer. Votre téléphone manque peut-être d’espace. Libérez de la place et réessayez.';

  @override
  String get logCatPeriod => 'Règles';

  @override
  String get logCatMood => 'Humeur';

  @override
  String get logCatSymptoms => 'Symptômes';

  @override
  String get logCatDischarge => 'Pertes vaginales';

  @override
  String get logCatSex => 'Sexualité et libido';

  @override
  String get logCatActivity => 'Activité physique';

  @override
  String get logCatTests => 'Tests';

  @override
  String get logCatPills => 'Pilules';

  @override
  String get logCatWater => 'Eau';

  @override
  String get logCatWeight => 'Poids';

  @override
  String get logCatTemperature => 'Température basale';

  @override
  String get logCatNotes => 'Notes';

  @override
  String get logKwPeriod => 'flux début saignement';

  @override
  String get logKwWater => 'boire verres';

  @override
  String get logKwWeight => 'kg lb';

  @override
  String get logKwTemperature => 'température corporelle';

  @override
  String get logKwTests => 'ovulation grossesse test';

  @override
  String get logKwPills => 'ajouter pilule contraceptive';

  @override
  String get logPeriodStarted => 'Les règles ont commencé ce jour';

  @override
  String get logOvulationTest => 'Résultat du test d’ovulation';

  @override
  String get logPregnancyTest => 'Résultat du test de grossesse';

  @override
  String get logWaterServing => '1 verre = 250 ml';

  @override
  String get logWaterLess => 'Un verre de moins';

  @override
  String get logWaterMore => 'Un verre de plus';

  @override
  String logWaterGoal(int goal) {
    String _temp0 = intl.Intl.pluralLogic(
      goal,
      locale: localeName,
      other: '/ $goal verres',
      one: '/ 1 verre',
    );
    return '$_temp0';
  }

  @override
  String logWaterValue(int count, int goal) {
    String _temp0 = intl.Intl.pluralLogic(
      goal,
      locale: localeName,
      other: '$count sur $goal verres',
      one: '$count sur 1 verre',
    );
    return '$_temp0';
  }

  @override
  String get logWeightPrompt => 'Noter votre poids';

  @override
  String get logWeightPicker => 'Votre poids';

  @override
  String get logTempPrompt => 'Noter votre température';

  @override
  String get logClearWeight => 'Effacer le poids';

  @override
  String get logEditWeight => 'Modifier le poids';

  @override
  String get logClearTemp => 'Effacer la température basale';

  @override
  String get logEditTemp => 'Modifier la température basale';

  @override
  String get logUnitKg => 'kg';

  @override
  String get logUnitLb => 'lb';

  @override
  String get logBirthControl => 'Pilule contraceptive';

  @override
  String get logOtherPills => 'Autres pilules';

  @override
  String get logAddPill => 'Ajouter une pilule';

  @override
  String get logEditPills => 'Modifier les pilules';

  @override
  String get logNotesHintToday => 'Autre chose à noter aujourd’hui ?';

  @override
  String get logNotesHintDay => 'Autre chose à noter sur ce jour ?';

  @override
  String get logLayoutHint =>
      'Faites glisser pour réorganiser. Désactivez ce que vous ne suivez pas.';

  @override
  String logReorder(String category) {
    return 'Déplacer $category';
  }

  @override
  String get logAlwaysOn => 'Toujours affiché';

  @override
  String logShowCategory(String category) {
    return 'Afficher $category';
  }

  @override
  String get logResetDefault => 'Rétablir l’ordre par défaut';

  @override
  String get logPillsHint =>
      'Vitamines, fer, antidouleurs… Ajoutez ce que vous prenez, puis cochez-le dans votre journal.';

  @override
  String get logPillName => 'Nom de la pilule';

  @override
  String get logPillDuplicate => 'Cette pilule est déjà dans votre liste.';

  @override
  String get logNoPills => 'Aucune pilule pour l’instant.';

  @override
  String logRemovePill(String pill) {
    return 'Retirer $pill';
  }

  @override
  String get remPatterns => 'Alerte symptômes';

  @override
  String get remPatternsHint =>
      'Le matin où un symptôme fréquent pourrait revenir (selon vos schémas).';

  @override
  String get notifPatternBody =>
      'Vous le notez souvent à ce moment du cycle. Prévoyez quelque chose de doux pour vous aujourd’hui.';

  @override
  String get ciGood => '😊 Bien';

  @override
  String get ciOkay => '😐 Ça va';

  @override
  String get ciLow => '😔 Bas';

  @override
  String notifPatternTitle(String symptom) {
    return '$symptom : retour possible aujourd’hui';
  }

  @override
  String get hlRowHint => 'Sommeil, pas et poids';

  @override
  String get hlIntro =>
      'Connectez-vous pour voir votre sommeil et vos pas à côté de votre cycle, et ajouter votre poids à vos notes automatiquement. Petaly lit seulement ces données. Elles restent sur votre téléphone, sauf si vous activez la sauvegarde de votre compte.';

  @override
  String get hlConnect => 'Connecter';

  @override
  String get hlConnected => 'Connecté';

  @override
  String get hlDisconnect => 'Déconnecter';

  @override
  String get hlRevokeNote =>
      'Pour retirer complètement l’accès, ouvrez les réglages Santé du téléphone.';

  @override
  String get hlDenied =>
      'L’accès n’a pas été accordé. Vous pouvez l’autoriser dans les réglages Santé du téléphone.';

  @override
  String get hlUnavailable =>
      'Les données de santé ne sont pas disponibles sur ce téléphone. Sur Android, installez Health Connect.';

  @override
  String get hlCardTitle => 'Depuis vos données santé';

  @override
  String get hlNoData =>
      'Pas encore de sommeil ni de pas enregistrés aujourd’hui.';

  @override
  String hlSleep(int hours, int minutes) {
    return '$hours h $minutes min de sommeil';
  }

  @override
  String hlSteps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pas',
      one: '1 pas',
    );
    return '$_temp0';
  }

  @override
  String hlWeightsAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count poids ajoutés à vos notes',
      one: '1 poids ajouté à vos notes',
    );
    return '$_temp0';
  }

  @override
  String get ins2AvgCycle => 'Durée moyenne du cycle';

  @override
  String get ins2AvgPeriod => 'Durée moyenne des règles';

  @override
  String get ins2Variation => 'Variation de la durée du cycle';

  @override
  String get ins2Regular => 'Régulier';

  @override
  String get ins2Irregular => 'Irrégulier';

  @override
  String get ins2NeedMore => 'Il faut 3 cycles';

  @override
  String get ins2InfoCycle =>
      'Un cycle va du premier jour des règles à la veille des suivantes. Chez l’adulte, 21 à 35 jours est habituel, avec de petites variations d’un mois à l’autre.';

  @override
  String get ins2InfoPeriod =>
      'Les saignements durent en général de 2 à 7 jours. Des règles de plus de 7 jours, ou très abondantes, méritent d’en parler à un médecin.';

  @override
  String get ins2InfoVariation =>
      'L’écart entre votre cycle le plus long et le plus court récemment. Jusqu’à 7 jours, le cycle est considéré comme régulier. Stress, voyages, maladie ou changement de poids peuvent le faire varier.';

  @override
  String get ins2GotIt => 'Compris';

  @override
  String get ins2Trends => 'Tendance des cycles';

  @override
  String get ins2TrendEmpty =>
      'Notez 2 règles pour voir l’évolution de la durée de votre cycle.';

  @override
  String get ins2Band => 'Plage habituelle (21–35 jours)';

  @override
  String get ins2LegOvulation => 'Ovulation';

  @override
  String get ins2Last3 => '3 derniers';

  @override
  String get ins2All => 'Tous';

  @override
  String get ins2History => 'Historique des cycles';

  @override
  String get ins2Report => 'Rapport pour un médecin';

  @override
  String get ins2ReportBody =>
      'Un résumé clair de vos cycles et symptômes à partager lors de votre prochain rendez-vous.';

  @override
  String get ins2ReportCta => 'Créer le rapport';

  @override
  String get ins2AskTitle => 'Des questions sur votre cycle ?';

  @override
  String get ins2AskBody =>
      'Petaly explique vos propres données avec des mots simples.';

  @override
  String get repPreview => 'Aperçu du rapport';

  @override
  String get repShare => 'Partager le PDF';

  @override
  String get repTitle => 'Rapport de cycle';

  @override
  String get repSummary => 'Résumé';

  @override
  String get repCycles => 'Cycles';

  @override
  String get repColStart => 'Début';

  @override
  String get repColCycle => 'Cycle';

  @override
  String get repColPeriod => 'Règles';

  @override
  String get repInProgress => 'en cours';

  @override
  String get repSymptoms => 'Symptômes les plus notés';

  @override
  String get repMoods => 'Humeurs les plus notées';

  @override
  String get repNone => 'Rien de noté pour l’instant.';

  @override
  String get repDisclaimer =>
      'Réalisé avec Petaly à partir des données de l’utilisatrice. Les prévisions sont des estimations. Ce rapport n’est pas un diagnostic.';

  @override
  String get repNoData =>
      'Notez au moins une période de règles pour créer un rapport.';

  @override
  String get repError => 'Impossible de créer le rapport. Réessayez.';

  @override
  String ins2Based(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Basé sur $count cycles notés',
      one: 'Basé sur 1 cycle noté',
      zero: 'Notez vos règles pour voir vos analyses',
    );
    return '$_temp0';
  }

  @override
  String ins2VarDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days jours',
      one: '1 jour',
      zero: 'Aucune variation',
    );
    return '$_temp0';
  }

  @override
  String ins2TrendAllIn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Vos $count derniers cycles complets étaient dans la plage habituelle.',
      one: 'Votre dernier cycle complet était dans la plage habituelle.',
    );
    return '$_temp0';
  }

  @override
  String ins2TrendSomeOut(int out, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      out,
      locale: localeName,
      other:
          '$out de vos $total derniers cycles étaient hors de la plage habituelle. Si cela se répète, parlez-en à un médecin.',
      one:
          '1 de vos $total derniers cycles était hors de la plage habituelle. Cela arrive ; si cela se répète, parlez-en à un médecin.',
    );
    return '$_temp0';
  }

  @override
  String repCoverage(String from, String to) {
    return 'Période : $from – $to';
  }

  @override
  String repCreated(String date) {
    return 'Créé le $date';
  }

  @override
  String repFor(String name) {
    return 'Pour $name';
  }

  @override
  String repTimesDays(int count, int from, int to) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fois · jours $from à $to du cycle',
      one: '1 fois · jour $from du cycle',
    );
    return '$_temp0';
  }

  @override
  String get insCycleSetting => 'Durée du cycle (réglage)';

  @override
  String get iv3Typical => 'Votre cycle type';

  @override
  String get iv3Cycle => 'Cycle';

  @override
  String get iv3Period => 'Règles';

  @override
  String get iv3Variation => 'Variation';

  @override
  String get iv3Glance => 'Votre cycle en un coup d\'œil';

  @override
  String get iv3GlanceNote =>
      'D\'après votre cycle moyen. Les jours fertiles et l\'ovulation sont des estimations.';

  @override
  String get iv3ByPhase => 'Votre ressenti au fil du cycle';

  @override
  String get iv3ByPhaseSub =>
      'L\'humeur et le symptôme que vous notez le plus dans chaque phase, d\'après vos propres données.';

  @override
  String get iv3ByPhaseEmpty =>
      'Notez votre humeur ou vos symptômes quelques jours dans chaque phase pour voir ici votre propre tendance.';

  @override
  String get iv3NothingYet => 'Rien de noté pour l\'instant';

  @override
  String get iv3AskPattern => 'Interroger Petaly sur ma tendance';

  @override
  String get iv3AskPatternQ =>
      'Pourquoi est-ce que je me sens différente à chaque phase de mon cycle ?';

  @override
  String get iv3MostLogged => 'Les plus notés';

  @override
  String get iv3Symptoms => 'Symptômes';

  @override
  String get iv3Moods => 'Humeurs';

  @override
  String get iv3More => 'Aller plus loin';

  @override
  String get iv3TodayPin => 'Aujourd\'hui';

  @override
  String iv3DaysUnit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'jours',
      one: 'jour',
    );
    return '$_temp0';
  }

  @override
  String get iv4Unlock => 'Voir avec Premium';

  @override
  String get iv4MoodTitle => 'Votre humeur dans le temps';

  @override
  String get iv4Last30 => '30 derniers jours';

  @override
  String get iv4MoodEmpty =>
      'Notez votre humeur quelques jours pour voir votre courbe ici.';

  @override
  String get iv4FeelTitle => 'Quand vos ressentis apparaissent';

  @override
  String get iv4FeelSub =>
      'À quelle fréquence vous avez noté chacun, jour par jour dans votre cycle.';

  @override
  String get iv4Often => 'Souvent';

  @override
  String get iv4Rarely => 'Rarement';

  @override
  String get iv4FeelEmpty =>
      'Notez humeurs ou symptômes pendant un cycle pour voir ce graphique.';

  @override
  String get iv4TimeTitle => 'Vos symptômes, cycle après cycle';

  @override
  String get iv4TimeSub =>
      'Chaque trait est un jour où vous l\'avez noté, sur vos derniers cycles.';

  @override
  String get iv4TimeEmpty =>
      'Notez vos symptômes pendant un cycle pour voir ce graphique.';

  @override
  String get iv4CycleDay => 'Jour du cycle';

  @override
  String get iv4Now => 'Maintenant';

  @override
  String iv4Logs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fois',
      one: '1 fois',
    );
    return '$_temp0';
  }

  @override
  String get lblMoodCalm => 'Calme';

  @override
  String get lblMoodHappy => 'Heureuse';

  @override
  String get lblMoodEnergetic => 'Pleine d’énergie';

  @override
  String get lblMoodLow => 'Déprimée';

  @override
  String get lblMoodIrritable => 'Irritable';

  @override
  String get lblMoodAnxious => 'Anxieuse';

  @override
  String get lblMoodSensitive => 'Sensible';

  @override
  String get lblMoodSwings => 'Sautes d’humeur';

  @override
  String get lblSymNone => 'Tout va bien';

  @override
  String get lblSymCramps => 'Crampes';

  @override
  String get lblSymHeadache => 'Mal de tête';

  @override
  String get lblSymBloating => 'Ballonnements';

  @override
  String get lblSymFatigue => 'Fatigue';

  @override
  String get lblSymAcne => 'Acné';

  @override
  String get lblSymBackPain => 'Mal de dos';

  @override
  String get lblSymNausea => 'Nausées';

  @override
  String get lblSymCravings => 'Fringales';

  @override
  String get lblSymTenderBreasts => 'Seins sensibles';

  @override
  String get lblSymAbdominalPain => 'Douleur abdominale';

  @override
  String get lblSymInsomnia => 'Insomnie';

  @override
  String get lblSymDizziness => 'Vertiges';

  @override
  String get lblSymDiarrhea => 'Diarrhée';

  @override
  String get lblSymConstipation => 'Constipation';

  @override
  String get lblSymJointPain => 'Douleurs articulaires';

  @override
  String get lblFlowNone => 'Aucun';

  @override
  String get lblFlowLight => 'Léger';

  @override
  String get lblFlowMedium => 'Moyen';

  @override
  String get lblFlowHeavy => 'Abondant';

  @override
  String get lblDisNone => 'Pas de pertes';

  @override
  String get lblDisCreamy => 'Crémeuses';

  @override
  String get lblDisWatery => 'Aqueuses';

  @override
  String get lblDisSticky => 'Collantes';

  @override
  String get lblDisEggWhite => 'Blanc d’œuf';

  @override
  String get lblDisSpotting => 'Spotting';

  @override
  String get lblDisUnusual => 'Inhabituelles';

  @override
  String get lblSexNone => 'Pas de rapport';

  @override
  String get lblSexProtected => 'Rapport protégé';

  @override
  String get lblSexUnprotected => 'Rapport non protégé';

  @override
  String get lblSexMasturbation => 'Masturbation';

  @override
  String get lblSexHighDrive => 'Libido élevée';

  @override
  String get lblSexNeutralDrive => 'Libido normale';

  @override
  String get lblSexLowDrive => 'Libido faible';

  @override
  String get lblActNone => 'Pas de sport';

  @override
  String get lblActWalking => 'Marche';

  @override
  String get lblActYoga => 'Yoga';

  @override
  String get lblActGym => 'Salle de sport';

  @override
  String get lblActRunning => 'Course';

  @override
  String get lblActCycling => 'Vélo';

  @override
  String get lblActSwimming => 'Natation';

  @override
  String get lblActDancing => 'Danse';

  @override
  String get lblActTeamSports => 'Sports collectifs';

  @override
  String get lblPillOnTime => 'Prise à l’heure';

  @override
  String get lblPillLate => 'Prise en retard';

  @override
  String get lblPillMissed => 'Oubliée';

  @override
  String get lblTestPositive => 'Positif';

  @override
  String get lblTestNegative => 'Négatif';

  @override
  String get lblTestUnclear => 'Incertain';

  @override
  String get lblTestFaintLine => 'Ligne pâle';

  @override
  String get lblGoalTrack => 'Suivre mon cycle';

  @override
  String get lblGoalBody => 'Comprendre mon énergie';

  @override
  String get lblGoalTrying => 'Essayer de concevoir';

  @override
  String get lblGoalPregnancy => 'Suivre ma grossesse';

  @override
  String get lblHealthTrack => 'Suivre mon cycle';

  @override
  String get lblHealthSymptoms => 'Comprendre mes symptômes';

  @override
  String get lblHealthLearn => 'En savoir plus sur ma santé';

  @override
  String get lblHealthPregnancy => 'Projet de grossesse';

  @override
  String get lblFocusCycle => 'Suivi du cycle';

  @override
  String get lblFocusSymptoms => 'Comprendre mes symptômes';

  @override
  String get lblFocusPregnancy => 'Ma grossesse';

  @override
  String get lblPatternRegular => 'Régulier';

  @override
  String get lblPatternIrregular => 'Irrégulier';

  @override
  String get lblPatternNone => 'Pas de règles en ce moment';

  @override
  String get logCatOther => 'Autre';

  @override
  String get lblOthStress => 'Stress';

  @override
  String get lblOthTravel => 'Voyage';

  @override
  String get lblOthMeditation => 'Méditation';

  @override
  String get lblOthJournaling => 'Écriture de journal';

  @override
  String get lblOthPelvic => 'Exercices du périnée';

  @override
  String get lblOthBreathing => 'Exercices de respiration';

  @override
  String get lblOthIllness => 'Maladie ou blessure';

  @override
  String get lblOthAlcohol => 'Alcool';

  @override
  String get lblOthPoorSleep => 'Mauvais sommeil';

  @override
  String get logKwOther => 'mode de vie habitudes';

  @override
  String get logViewChart => 'Voir le graphique';

  @override
  String get chartLast90 => '90 derniers jours';

  @override
  String get chartEmpty => 'Notez au moins 2 jours pour voir votre graphique.';

  @override
  String get chartTempNote =>
      'Après l’ovulation, la température monte souvent d’environ 0,2 à 0,5 °C et reste haute jusqu’aux règles suivantes. Mesurez-la chaque matin à la même heure, avant de vous lever. Ce n’est pas un moyen de contraception.';

  @override
  String get chartWeightNote =>
      'Le poids peut augmenter un peu avant et pendant les règles, surtout à cause de l’eau. Regardez la tendance, pas un seul jour.';

  @override
  String get chartPeriodBand => 'Jours de règles';

  @override
  String get patTitle => 'Mes schémas de symptômes';

  @override
  String get patCurrent => 'En cours';

  @override
  String get patLegPeriod => 'Règles';

  @override
  String get patLegFertile => 'Jours fertiles';

  @override
  String get patLegLogged => 'Noté';

  @override
  String get patAsk => 'Demander à Petaly';

  @override
  String get patEmptyTitle => 'Suivez vos symptômes pour :';

  @override
  String get patEmpty1 => 'Les voir sur plusieurs cycles';

  @override
  String get patEmpty2 => 'Repérer quand ils reviennent';

  @override
  String get patEmpty3 => 'Les comprendre avec Petaly';

  @override
  String patPeriod(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other:
          'Noté pendant vos règles dans $count de vos $total derniers cycles.',
    );
    return '$_temp0';
  }

  @override
  String patAfter(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other:
          'Noté dans les jours après vos règles dans $count de vos $total derniers cycles.',
    );
    return '$_temp0';
  }

  @override
  String patFertile(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other:
          'Noté autour de votre fenêtre fertile dans $count de vos $total derniers cycles.',
    );
    return '$_temp0';
  }

  @override
  String patBefore(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other:
          'Noté entre votre fenêtre fertile et vos règles suivantes dans $count de vos $total derniers cycles.',
    );
    return '$_temp0';
  }

  @override
  String patNotYet(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Noté $count fois pour l’instant. Notez-le sur 2 cycles pour repérer un schéma.',
      one: 'Noté une fois pour l’instant. Notez-le sur 2 cycles pour repérer un schéma.',
    );
    return '$_temp0';
  }

  @override
  String patQuestion(String symptom) {
    return 'Je note souvent « $symptom » au même moment de mon cycle. Pourquoi, et qu’est-ce qui peut aider ?';
  }

  @override
  String patPage(int index, int total) {
    return '$index sur $total';
  }

  @override
  String get msgFromLuma => 'De la part de Petaly';

  @override
  String get msgEmpty =>
      'Petaly vous écrira ici au fil de votre cycle et quand vous noterez des symptômes.';

  @override
  String get msgToday => 'Aujourd’hui';

  @override
  String get msgYesterday => 'Hier';

  @override
  String get msgUnread => 'Non lu';

  @override
  String get msgThPeriod => 'Vos règles sont là';

  @override
  String get msgThFollicular => 'L’énergie revient';

  @override
  String get msgThFertile => 'C’est votre fenêtre fertile';

  @override
  String get msgThOvulation => 'C’est le moment de l’ovulation';

  @override
  String get msgThLuteal => 'Votre phase lutéale';

  @override
  String get msgSymAsk => 'Quelle est son intensité aujourd’hui ?';

  @override
  String get msgMild => 'Léger';

  @override
  String get msgStrong => 'Fort';

  @override
  String get msgSevere => 'Très fort';

  @override
  String get msgRespMild =>
      'Contente que ce soit léger. Voici ce qui aide souvent :';

  @override
  String get msgRespStrong =>
      'Désolée que ce soit fort aujourd’hui. Reposez-vous si possible. Un pharmacien peut vous conseiller un antidouleur adapté. Ceci aide souvent aussi :';

  @override
  String get msgRespSevere =>
      'Si c’est très fort, soudain ou inhabituel pour vous, contactez un médecin. Demandez une aide urgente en cas de forte douleur avec fièvre, malaise ou saignement très abondant.';

  @override
  String get msgSymPreview =>
      'Un petit point, et quelques idées qui peuvent aider.';

  @override
  String get msgAskMore => 'Poser une question à Petaly';

  @override
  String get msgThanks => 'Merci';

  @override
  String get msgTyping => 'Petaly écrit…';

  @override
  String get msgTipCramps =>
      'De la chaleur sur le bas du ventre, des étirements doux ou une courte marche peuvent soulager les crampes.';

  @override
  String get msgTipHeadache =>
      'Buvez de l’eau, reposez-vous dans une pièce calme et sombre, et gardez des repas et un sommeil réguliers.';

  @override
  String get msgTipBloating =>
      'Moins de sel, des petits repas, beaucoup d’eau et une marche douce aident souvent contre les ballonnements.';

  @override
  String get msgTipFatigue =>
      'Couchez-vous un peu plus tôt, mangez des aliments riches en fer comme les lentilles ou les épinards, et prenez la lumière du jour.';

  @override
  String get msgTipAcne =>
      'Lavez votre peau doucement deux fois par jour, évitez de toucher les boutons et choisissez des produits non comédogènes.';

  @override
  String get msgTipBackPain =>
      'La chaleur, des étirements doux et changer souvent de position peuvent soulager le mal de dos.';

  @override
  String get msgTipNausea =>
      'Des petits repas fréquents, du gingembre et de l’air frais peuvent aider. Consultez si vous ne gardez pas les liquides.';

  @override
  String get msgTipCravings =>
      'Des repas réguliers avec des protéines et des fibres stabilisent l’énergie ; une petite douceur, c’est bien aussi.';

  @override
  String msgSymTitle(String symptom) {
    return '$symptom : petit point';
  }

  @override
  String msgSymIntro(String symptom) {
    return 'Bonjour ! Vous avez noté : $symptom. Regardons cela ensemble.';
  }

  @override
  String get ncTitle => 'Notifications';

  @override
  String get ncNew => 'Nouveau';

  @override
  String get ncEarlier => 'Plus tôt';

  @override
  String get ncUpcoming => 'À venir';

  @override
  String get ncEmpty => 'Vous êtes à jour.';

  @override
  String get ncReminderSettings => 'Réglages des rappels';

  @override
  String get ncNoUpcoming =>
      'Activez les rappels pour prévoir vos bilans et alertes de cycle.';

  @override
  String ncNextPeriod(String date) {
    return 'Prochaines règles (estimation) : $date';
  }

  @override
  String ncNextFertile(String date) {
    return 'Fenêtre fertile à partir du $date (estimation)';
  }

  @override
  String ncDailyAt(String time) {
    return 'Rappel du bilan quotidien à $time';
  }

  @override
  String ncPillAt(String time) {
    return 'Rappel de pilule à $time';
  }

  @override
  String ncBellNew(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Notifications, $count nouvelles',
      one: 'Notifications, 1 nouvelle',
      zero: 'Notifications',
    );
    return '$_temp0';
  }

  @override
  String get onbGetStarted => 'Commencer';

  @override
  String get onbIAgree => 'J’accepte';

  @override
  String get onbGoToDashboard => 'Voir mon tableau de bord';

  @override
  String get onbSkipDontRemember => 'Je ne m’en souviens pas';

  @override
  String get onbSkipNotSure => 'Je ne suis pas sûre';

  @override
  String get onbSkipFeelGood => 'Je me sens bien aujourd’hui';

  @override
  String get onbSaveError =>
      'Impossible d’enregistrer vos réponses. Réessayez.';

  @override
  String get onbWelcomeTagline =>
      'Connaissez votre corps.\nAimez votre parcours.';

  @override
  String get onbWelcomeSubtitle =>
      'Suivez votre cycle, comprenez\nvotre santé et sentez-vous au mieux.';

  @override
  String get onbPrivacyTitle => 'Votre corps.\nVos données.';

  @override
  String get onbPrivacySubtitle =>
      'Petaly est conçue pour protéger votre vie privée.';

  @override
  String get onbPrivacyFactPhone =>
      'Vos saisies sont enregistrées sur ce téléphone.';

  @override
  String get onbPrivacyFactShare =>
      'Rien n’est partagé, sauf si vous interrogez l’assistant, et nous vous le demandons d’abord.';

  @override
  String get onbPrivacyFactDelete =>
      'Supprimez tout, à tout moment, dans Réglages.';

  @override
  String get onbPrivacyData =>
      'J’accepte que Petaly traite mes données de santé (règles, symptômes et notes) pour faire fonctionner l’application pour moi.';

  @override
  String get onbPrivacyEstimates =>
      'Je comprends que les prévisions sont des estimations, et non un avis médical ni une méthode de contraception.';

  @override
  String get onbAcceptAll => 'Tout accepter';

  @override
  String get onbNameTitle => 'Comment souhaitez-vous\nqu’on vous appelle ?';

  @override
  String get onbNameSubtitle =>
      'Facultatif. Votre prénom reste dans l’application.';

  @override
  String get onbNameHint => 'Prénom ou surnom';

  @override
  String onbGreet(String name) {
    return 'Ravis de vous rencontrer,\n$name !';
  }

  @override
  String get onbFocusTitle => 'Votre priorité\nen ce moment ?';

  @override
  String get onbFocusSubtitle => 'Vous pourrez changer plus tard.';

  @override
  String get onbFocusCycle => 'Suivi\ndu cycle';

  @override
  String get onbFocusSymptoms => 'Mes\nsymptômes';

  @override
  String get onbFocusPregnancy => 'Ma\ngrossesse';

  @override
  String get onbGoalsTitle => 'Quels sont vos\nobjectifs santé ?';

  @override
  String get onbGoalsSubtitle => 'Choisissez ce qui compte pour vous.';

  @override
  String get onbGoalTrack => 'Suivre\nmon cycle';

  @override
  String get onbGoalSymptoms => 'Comprendre\nmes symptômes';

  @override
  String get onbGoalLearn => 'Mieux connaître\nma santé';

  @override
  String get onbGoalPregnancy => 'Projet\nde grossesse';

  @override
  String get onbFeelingTitle => 'Comment vivez-vous\nce projet bébé ?';

  @override
  String get onbFeelingSubtitle =>
      'Toutes les réponses sont valables. Elles nous aident à trouver le bon ton.';

  @override
  String get onbFeelingExcited => 'Enthousiaste';

  @override
  String get onbFeelingExcitedDetail =>
      'Très bien. Nous afficherons les estimations de votre fenêtre fertile et vous expliquerons chaque phase au fil du temps.';

  @override
  String get onbFeelingUnsure => 'Un peu incertaine';

  @override
  String get onbFeelingUnsureDetail =>
      'C’est très courant. Nous resterons simples et vous expliquerons ce que signifie chaque jour de votre cycle.';

  @override
  String get onbFeelingWorried => 'Inquiète ou stressée';

  @override
  String get onbFeelingWorriedDetail =>
      'Vous n’êtes pas seule. Le stress est fréquent quand on essaie. Petaly mise sur des informations claires et apaisantes.';

  @override
  String get onbFeelingMixed => 'Un mélange d’émotions';

  @override
  String get onbFeelingMixedDetail =>
      'Tout cela est légitime. Vous pouvez noter votre ressenti chaque jour et voir comment il évolue avec votre cycle.';

  @override
  String get onbTimingTitle => 'Quand souhaitez-vous\ntomber enceinte ?';

  @override
  String get onbTimingAsap => 'Dès que possible';

  @override
  String get onbTimingNoRush => 'Rien ne presse, je m’informe';

  @override
  String get onbDurationTitle => 'Depuis quand\nessayez-vous ?';

  @override
  String get onbDurationStarting => 'Je commence tout juste';

  @override
  String get onbDurationUnder3 => 'Moins de 3 mois';

  @override
  String get onbDuration3to6 => '3 à 6 mois';

  @override
  String get onbDuration6to12 => '6 à 12 mois';

  @override
  String get onbDurationOverYear => 'Plus d’un an';

  @override
  String get onbDueTitle => 'Quand est prévu\nl’accouchement ?';

  @override
  String get onbDueSubtitle =>
      'La date donnée par votre médecin\nou votre sage-femme.';

  @override
  String get onbDuePlaceholder => 'Choisir la date prévue';

  @override
  String get onbDueSheetTitle => 'Votre date prévue';

  @override
  String get onbRegularTitle => 'Votre cycle est-il\nrégulier ?';

  @override
  String get onbRegularSubtitle =>
      'Cela change la confiance que nous\naccordons aux estimations.';

  @override
  String get onbRegularRegularHint => 'À peu près la même durée à chaque fois';

  @override
  String get onbRegularRegularDetail =>
      'Parfait. Nous pouvons estimer vos prochaines règles à partir de la durée de votre cycle, et l’estimation s’affine à mesure que vous notez.';

  @override
  String get onbRegularIrregularHint =>
      'La durée varie de plus de quelques jours';

  @override
  String get onbRegularIrregularDetail =>
      'Nous resterons prudents avec les prévisions au début et apprendrons votre rythme grâce aux règles que vous notez.';

  @override
  String get onbRegularNoneHint =>
      'Par exemple après un accouchement ou avec certains médicaments';

  @override
  String get onbRegularNoneDetail =>
      'Pas de souci. Vous pouvez quand même noter votre ressenti et ajouter des règles dès qu’elles arrivent.';

  @override
  String get onbLastTitle => 'Quand ont commencé\nvos dernières règles ?';

  @override
  String get onbLastSubtitle =>
      'Cela nous aide à estimer\nvos prochaines règles.';

  @override
  String get onbLastPlaceholder => 'Choisir une date';

  @override
  String get onbLastSheetTitle => 'Premier jour de vos dernières règles';

  @override
  String get onbPeriodLengthTitle => 'Combien de temps\ndurent vos règles ?';

  @override
  String get onbPeriodLengthSubtitle =>
      'Comptez les jours avec des saignements, même légers.';

  @override
  String get onbCycleLengthTitle => 'Quelle est la durée\nde votre cycle ?';

  @override
  String get onbCycleLengthSubtitle =>
      'En moyenne, un cycle dure\nentre 21 et 35 jours.';

  @override
  String get onbFeelTitle => 'Comment allez-vous\naujourd’hui ?';

  @override
  String onbFeelTitleNamed(String name) {
    return '$name, comment\nallez-vous aujourd’hui ?';
  }

  @override
  String get onbFeelSubtitle =>
      'Choisissez librement. Ce sera votre premier journal.';

  @override
  String get onbRemindersTitle => 'Souhaitez-vous\nde doux rappels ?';

  @override
  String get onbRemindersSubtitle =>
      'Restez informée sur votre cycle\net votre bien-être au quotidien.';

  @override
  String get onbRemindersToggle => 'Activer les notifications';

  @override
  String get onbRemindersFooter =>
      'Vous pourrez modifier ce choix\nà tout moment dans les réglages.';

  @override
  String get onbAssistantTitle =>
      'Vos questions santé,\ndes réponses bienveillantes.';

  @override
  String get onbAssistantSubtitle =>
      'Des explications personnalisées\net des informations fiables.';

  @override
  String get onbAskTry => 'Essayez de demander :';

  @override
  String get onbAskTired => '« Pourquoi suis-je fatiguée ? »';

  @override
  String get onbAskNormal => '« Qu’est-ce qui est normal pendant mon cycle ? »';

  @override
  String get onbAllSetTitle => 'Tout est prêt !';

  @override
  String get onbAllSetBody =>
      'Bienvenue sur Petaly.\nPrenons soin de votre santé,\nensemble.';

  @override
  String onbStepOf(int step, int total) {
    return 'Étape $step sur $total';
  }

  @override
  String get onbFewerDays => 'Moins de jours';

  @override
  String get onbMoreDays => 'Plus de jours';

  @override
  String onbDaysUnit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'jours',
      one: 'jour',
    );
    return '$_temp0';
  }

  @override
  String onbDaysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jours',
      one: '1 jour',
    );
    return '$_temp0';
  }

  @override
  String get onbSplashOpening => 'Petaly s’ouvre';

  @override
  String get onbSplashTagline => 'Votre cycle, expliqué.';

  @override
  String get onbSplashErrorTitle => 'Impossible d’ouvrir Petaly';

  @override
  String get onbSplashErrorBody =>
      'Vos saisies sont toujours enregistrées sur ce téléphone. Réessayez et, si le problème persiste, redémarrez votre téléphone.';

  @override
  String get onbSplashTryAgain => 'Réessayer';

  @override
  String pwHeadlineTrial(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days jours',
      one: '$days jour',
    );
    return 'Essayez Petaly Premium gratuitement pendant $_temp0';
  }

  @override
  String get pwNoPaymentToday => 'Aucun paiement aujourd’hui';

  @override
  String get pwTodayTitle => 'Aujourd’hui';

  @override
  String get pwTodayBody => 'L’accès complet à Premium commence, gratuitement.';

  @override
  String get pwAnytimeTitle => 'À tout moment';

  @override
  String get pwAnytimeBody =>
      'Résiliez dans les réglages de l’App Store. Rien n’est débité avant la fin de l’essai.';

  @override
  String pwChargeTitle(int day) {
    return 'Jour $day';
  }

  @override
  String pwChargeBody(String rate) {
    return 'Votre abonnement démarre à $rate et se renouvelle automatiquement, sauf résiliation au moins 24 heures avant la fin de l’essai.';
  }

  @override
  String get pwIncluded => 'Ce qui est inclus';

  @override
  String get pwBestValue => 'Meilleur prix';

  @override
  String get pwPatternsLocked =>
      'Premium vous montre à quel moment du cycle vos symptômes reviennent.';

  @override
  String get pwPatternsUnlock => 'Voir mes tendances';

  @override
  String get pgTri1 => 'Premier trimestre';

  @override
  String get pgTri2 => 'Deuxième trimestre';

  @override
  String get pgTri3 => 'Troisième trimestre';

  @override
  String get pgThisWeek => 'Cette semaine';

  @override
  String get pgYourBaby => 'Votre bébé';

  @override
  String get pgYourBody => 'Votre corps';

  @override
  String get pgTip => 'Conseil de la semaine';

  @override
  String get pgWarnTitle => 'Quand demander de l’aide';

  @override
  String get pgWarn =>
      'Appelez tout de suite votre médecin ou la maternité en cas de saignement, de forte douleur au ventre, de perte de liquide, de mal de tête intense ou de vision floue, de fièvre, ou si votre bébé bouge moins que d’habitude.';

  @override
  String get pgPickWeek => 'Choisissez votre semaine de grossesse';

  @override
  String get pgPickWeekHint =>
      'Nous calculerons votre date d’accouchement. Vous pourrez la modifier à tout moment.';

  @override
  String get pgUseDueDate => 'Je connais ma date d’accouchement';

  @override
  String get pgSave => 'Enregistrer';

  @override
  String get pgEmptyTitle => 'Suivez votre grossesse semaine après semaine';

  @override
  String get pgEmptyBody =>
      'Ajoutez votre semaine actuelle ou votre date d’accouchement pour voir comment grandit votre bébé.';

  @override
  String get pgAdd => 'Ajouter la semaine ou la date';

  @override
  String get pgChange => 'Modifier la semaine ou la date';

  @override
  String get pgDetails => 'Voir cette semaine';

  @override
  String get pgPast =>
      'Votre date d’accouchement est passée. Si votre bébé est né, félicitations ! Vous pouvez changer d’objectif dans les Réglages.';

  @override
  String get pgUnitCm => 'cm';

  @override
  String get pgUnitG => 'g';

  @override
  String get pgUnitKg => 'kg';

  @override
  String get pgAbout => 'environ';

  @override
  String get pgFruitPoppySeed => 'une graine de pavot';

  @override
  String get pgFruitSesameSeed => 'une graine de sésame';

  @override
  String get pgFruitLentil => 'une lentille';

  @override
  String get pgFruitBlueberry => 'une myrtille';

  @override
  String get pgFruitOlive => 'une olive';

  @override
  String get pgFruitCherry => 'une cerise';

  @override
  String get pgFruitStrawberry => 'une fraise';

  @override
  String get pgFruitChestnut => 'une châtaigne';

  @override
  String get pgFruitKiwi => 'un kiwi';

  @override
  String get pgFruitLemon => 'un citron';

  @override
  String get pgFruitPeach => 'une pêche';

  @override
  String get pgFruitApple => 'une pomme';

  @override
  String get pgFruitAvocado => 'un avocat';

  @override
  String get pgFruitPear => 'une poire';

  @override
  String get pgFruitBellPepper => 'un poivron';

  @override
  String get pgFruitMango => 'une mangue';

  @override
  String get pgFruitBanana => 'une banane';

  @override
  String get pgFruitCarrot => 'une carotte';

  @override
  String get pgFruitSweetPotato => 'une patate douce';

  @override
  String get pgFruitGrapefruit => 'un pamplemousse';

  @override
  String get pgFruitCorn => 'un épi de maïs';

  @override
  String get pgFruitBroccoli => 'une tête de brocoli';

  @override
  String get pgFruitLettuce => 'une laitue';

  @override
  String get pgFruitCucumber => 'un concombre';

  @override
  String get pgFruitEggplant => 'une aubergine';

  @override
  String get pgFruitSquash => 'une courge butternut';

  @override
  String get pgFruitCoconut => 'une noix de coco';

  @override
  String get pgFruitPineapple => 'un ananas';

  @override
  String get pgFruitCantaloupe => 'un melon charentais';

  @override
  String get pgFruitCabbage => 'un chou';

  @override
  String get pgFruitPumpkin => 'une petite citrouille';

  @override
  String get pgFruitHoneydew => 'un melon vert';

  @override
  String get pgFruitRomaine => 'une romaine';

  @override
  String get pgFruitWatermelon => 'une petite pastèque';

  @override
  String get pgS0Baby =>
      'Le minuscule embryon s’installe dans la muqueuse de l’utérus. Le tube neural, futur cerveau et moelle épinière, commence à se former.';

  @override
  String get pgS0Body =>
      'Vous remarquez peut-être un retard de règles, des seins sensibles, de la fatigue ou de légères crampes. Un test de grossesse peut en général détecter l’hormone maintenant.';

  @override
  String get pgS0Tip =>
      'Si ce n’est pas encore fait, commencez un supplément quotidien d’acide folique et prenez un premier rendez-vous avec un médecin ou une sage-femme.';

  @override
  String get pgS1Baby =>
      'Le cœur commence à battre et de petits bourgeons, futurs bras et jambes, apparaissent. Le visage commence à se dessiner.';

  @override
  String get pgS1Body =>
      'Les nausées, souvent appelées nausées matinales, peuvent survenir à tout moment de la journée. La fatigue et l’envie fréquente d’uriner sont courantes aussi.';

  @override
  String get pgS1Tip =>
      'Des petits repas fréquents et des en-cas secs peuvent soulager les nausées. Consultez si vous ne gardez pas les liquides.';

  @override
  String get pgS2Baby =>
      'Tous les organes principaux se forment. Les doigts et les orteils se séparent, et le bébé fait de petits mouvements que vous ne sentez pas encore.';

  @override
  String get pgS2Body =>
      'Votre taille peut commencer à s’épaissir. Les nausées s’atténuent souvent vers la fin du premier trimestre.';

  @override
  String get pgS2Tip =>
      'Renseignez-vous sur le dépistage du premier trimestre et l’échographie de datation.';

  @override
  String get pgS3Baby =>
      'Les os se solidifient et le bébé peut faire des expressions du visage.';

  @override
  String get pgS3Body =>
      'Beaucoup se sentent plus en forme au deuxième trimestre, et le ventre peut commencer à se voir.';

  @override
  String get pgS3Tip =>
      'Une activité douce et régulière, comme la marche ou la natation, est en général bonne pour vous et votre bébé.';

  @override
  String get pgS4Baby =>
      'Le bébé entend maintenant les sons. Un fin duvet et un enduit protecteur recouvrent sa peau.';

  @override
  String get pgS4Body =>
      'Vous sentirez peut-être les premiers mouvements, souvent entre la 16e et la 22e semaine.';

  @override
  String get pgS4Tip =>
      'L’échographie morphologique du milieu de grossesse a généralement lieu vers la 18e à la 22e semaine.';

  @override
  String get pgS5Baby =>
      'Le bébé prend du poids, alterne sommeil et éveil, et ses mouvements deviennent plus forts.';

  @override
  String get pgS5Body =>
      'Mal de dos, crampes dans les jambes et brûlures d’estomac peuvent apparaître à mesure que le ventre grossit.';

  @override
  String get pgS5Tip =>
      'Dormir sur le côté, avec un coussin entre les genoux, peut être plus confortable.';

  @override
  String get pgS6Baby =>
      'Les poumons continuent de se développer et les yeux peuvent s’ouvrir et se fermer. Le bébé réagit à la lumière et aux sons.';

  @override
  String get pgS6Body =>
      'Vous pouvez être essoufflée ou avoir les pieds gonflés. Un test de glycémie est souvent proposé vers ce moment.';

  @override
  String get pgS6Tip =>
      'À partir de la 28e semaine, apprenez à connaître le rythme habituel des mouvements de votre bébé.';

  @override
  String get pgS7Baby =>
      'Le bébé prend de la graisse, ce qui l’aidera à réguler sa température après la naissance.';

  @override
  String get pgS7Body =>
      'Des contractions d’entraînement peuvent durcir votre ventre de temps en temps, et le sommeil peut devenir plus difficile.';

  @override
  String get pgS7Tip =>
      'Commencez à réfléchir à vos souhaits pour l’accouchement et à qui vous accompagnera.';

  @override
  String get pgS8Baby =>
      'La plupart des organes sont matures ; les poumons sont parmi les derniers à finir. Beaucoup de bébés se mettent tête en bas.';

  @override
  String get pgS8Body =>
      'Une pression dans le bas du ventre et des envies fréquentes d’uriner sont courantes quand le bébé descend.';

  @override
  String get pgS8Tip =>
      'Préparez votre valise de maternité et gardez les numéros importants à portée de main.';

  @override
  String get pgS9Baby =>
      'À partir de la 37e semaine, le bébé est considéré à terme et prêt pour la vie hors du ventre.';

  @override
  String get pgS9Body =>
      'Guettez les signes du travail : des contractions régulières de plus en plus fortes, ou la perte des eaux.';

  @override
  String get pgS9Tip =>
      'Reposez-vous quand vous le pouvez et appelez la maternité si vous pensez que le travail a commencé.';

  @override
  String get pgS10Baby =>
      'Dépasser le terme est fréquent. Le bébé continue de grandir et il est surveillé de plus près.';

  @override
  String get pgS10Body =>
      'L’équipe qui vous suit peut vous parler de contrôles supplémentaires et du moment d’envisager un déclenchement.';

  @override
  String get pgS10Tip =>
      'Restez attentive aux mouvements et appelez la maternité tout de suite s’ils diminuent.';

  @override
  String pgWeek(int week) {
    return 'Semaine $week';
  }

  @override
  String pgWeekDay(int week, int day) {
    String _temp0 = intl.Intl.pluralLogic(
      day,
      locale: localeName,
      other: 'Semaine $week, jour $day',
      zero: 'Semaine $week',
    );
    return '$_temp0';
  }

  @override
  String pgSizeOf(String fruit) {
    return 'À peu près grand comme $fruit';
  }

  @override
  String pgDaysToGo(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Plus que $days jours',
      one: 'Plus qu’1 jour',
      zero: 'C’est le jour J',
    );
    return '$_temp0';
  }

  @override
  String pgDue(String date) {
    return 'Terme prévu le $date';
  }

  @override
  String pgProgress(int week) {
    return '$week semaines sur 40';
  }

  @override
  String pgAskQ(int week) {
    return 'Je suis à la semaine $week de ma grossesse. Qu’est-ce qui est normal de ressentir cette semaine, et qu’est-ce qui peut aider ?';
  }

  @override
  String get progSection => 'Programmes de 7 jours';

  @override
  String get progStart => 'Commencer le programme';

  @override
  String get progDoneButton => 'Marquer aujourd’hui comme fait';

  @override
  String get progDoneToday => 'C’est fait pour aujourd’hui. À demain !';

  @override
  String get progComplete => 'Programme terminé ! 🎉';

  @override
  String get progCompleteBody =>
      'Vous avez tenu 7 jours. Gardez ce qui vous a le plus aidée.';

  @override
  String get progStop => 'Arrêter le programme';

  @override
  String get progAgain => 'Recommencer';

  @override
  String get progSleepName => 'Mieux dormir avant les règles';

  @override
  String get progSleepDesc =>
      '7 petites étapes pour des soirées plus calmes et un sommeil plus profond.';

  @override
  String get progSleepD1T => 'Fixez un moment pour décompresser';

  @override
  String get progSleepD1B =>
      'Choisissez un moment 30 minutes avant le coucher pour baisser la lumière et ranger les écrans.';

  @override
  String get progSleepD2T => 'Frais, sombre, calme';

  @override
  String get progSleepD2B =>
      'Rendez votre chambre un peu plus fraîche et sombre ce soir. La température du corps monte souvent avant les règles.';

  @override
  String get progSleepD3T => 'Couvre-feu caféine';

  @override
  String get progSleepD3B =>
      'Pas de caféine après 14 h aujourd’hui, et observez votre endormissement.';

  @override
  String get progSleepD4T => 'Une courte marche le soir';

  @override
  String get progSleepD4B =>
      'Dix minutes de marche douce en début de soirée peuvent aider à dormir plus profondément.';

  @override
  String get progSleepD5T => 'Un dîner riche en magnésium';

  @override
  String get progSleepD5B =>
      'Ajoutez des légumes verts, des noix ou des légumineuses au dîner. Beaucoup trouvent cela apaisant.';

  @override
  String get progSleepD6T => 'Notez-le';

  @override
  String get progSleepD6B =>
      'Prenez cinq minutes pour écrire les choses à faire demain, pour que votre esprit se repose.';

  @override
  String get progSleepD7T => 'Gardez le rythme';

  @override
  String get progSleepD7B =>
      'Couchez-vous et levez-vous à la même heure, même le week-end. Vous avez créé une routine !';

  @override
  String get progPmsName => 'Apaiser le SPM naturellement';

  @override
  String get progPmsDesc =>
      '7 jours de petites habitudes pour la semaine avant les règles.';

  @override
  String get progPmsD1T => 'Repérez vos signes';

  @override
  String get progPmsD1B =>
      'Notez comment vous vous sentez aujourd’hui. Connaître vos signes est la première étape.';

  @override
  String get progPmsD2T => 'Moins de sel, plus d’eau';

  @override
  String get progPmsD2B =>
      'Préférez les aliments frais aux encas salés et buvez de l’eau tout au long de la journée contre les ballonnements.';

  @override
  String get progPmsD3T => 'Bougez en douceur';

  @override
  String get progPmsD3B =>
      'Vingt minutes de marche, de yoga ou de danse peuvent améliorer l’humeur et soulager les crampes.';

  @override
  String get progPmsD4T => 'Des repas réguliers';

  @override
  String get progPmsD4B =>
      'Prenez des repas réguliers avec des protéines et des fibres pour stabiliser l’énergie et les fringales.';

  @override
  String get progPmsD5T => 'Expirez le stress';

  @override
  String get progPmsD5B =>
      'Essayez la respiration 4-7-8 pendant deux minutes : inspirez 4, retenez 7, expirez 8.';

  @override
  String get progPmsD6T => 'Chaleur et repos';

  @override
  String get progPmsD6B =>
      'Prévoyez une soirée cocooning : une boisson chaude, une bouillotte et un coucher tôt.';

  @override
  String get progPmsD7T => 'Anticipez';

  @override
  String get progPmsD7B =>
      'Notez ce qui vous a le plus aidée cette semaine et prévoyez-le avant vos prochaines règles.';

  @override
  String progDayOf(int day) {
    return 'Jour $day sur 7';
  }

  @override
  String get rcCard => 'Votre dernier cycle en résumé';

  @override
  String get rcInRange => 'C’est dans la plage habituelle de 21 à 35 jours.';

  @override
  String get rcOutRange =>
      'C’est hors des 21 à 35 jours habituels. Un cycle comme celui-ci peut arriver ; si cela se répète, parlez-en à un médecin.';

  @override
  String get rcPeriodBody => 'Des règles durent en général de 2 à 7 jours.';

  @override
  String get rcLoggedBody =>
      'Chaque jour noté rend vos estimations et vos schémas plus précis.';

  @override
  String get rcMoodBody =>
      'L’humeur suit souvent vos hormones au fil du cycle.';

  @override
  String get rcEndT => 'Prête pour un nouveau cycle';

  @override
  String get rcEndB =>
      'Vos estimations sont à jour. Rendez-vous au prochain résumé.';

  @override
  String rcLengthT(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Votre cycle a duré $days jours',
      one: 'Votre cycle a duré 1 jour',
    );
    return '$_temp0';
  }

  @override
  String rcPeriodT(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Vos règles ont duré $days jours',
      one: 'Vos règles ont duré 1 jour',
    );
    return '$_temp0';
  }

  @override
  String rcLoggedT(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Vous avez noté $days jours',
      one: 'Vous avez noté 1 jour',
      zero: 'Aucun jour noté cette fois',
    );
    return '$_temp0';
  }

  @override
  String rcSymptomT(String symptom) {
    return 'Le plus noté : $symptom';
  }

  @override
  String rcSymptomB(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Noté $count fois. Demandez à Petaly ce qui peut aider la prochaine fois.',
      one: 'Noté une fois. Demandez à Petaly ce qui peut aider la prochaine fois.',
    );
    return '$_temp0';
  }

  @override
  String rcMoodT(String mood) {
    return 'Votre humeur la plus fréquente : $mood';
  }

  @override
  String get setTitle => 'Réglages';

  @override
  String get setPremiumActive => 'Actif';

  @override
  String get setPremiumSoon => 'Bientôt disponible · Le suivi reste gratuit';

  @override
  String get setManageSubscription => 'Gérer l’abonnement';

  @override
  String get setPrivacyPolicy => 'Politique de confidentialité';

  @override
  String get setTerms => 'Conditions d’utilisation';

  @override
  String get setDefaultCycle => 'Durée du cycle par défaut';

  @override
  String get setPeriodLength => 'Durée des règles';

  @override
  String get setLengthsHint =>
      'Utilisée jusqu’à ce que vous ayez noté au moins 2 cycles. Ensuite, votre vraie moyenne prend le relais.';

  @override
  String get setDailyPlan => 'Programme du jour';

  @override
  String get setTrackingGoal => 'Objectif de suivi';

  @override
  String get setGoalRoutine => 'Créer une routine quotidienne';

  @override
  String get setTimeToMove => 'Temps pour bouger';

  @override
  String setMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String get setFoodPreference => 'Préférence alimentaire';

  @override
  String get setFoodEverything => 'Tout';

  @override
  String get setFoodVegetarian => 'Végétarien';

  @override
  String get setFoodVegan => 'Végan';

  @override
  String get setEnergyMode => 'Mode énergie';

  @override
  String get setEnergyModeHint =>
      'Organisez votre journée selon votre bilan quotidien et mettez en pause les estimations du cycle.';

  @override
  String get setRemindersAllOff => 'Tous désactivés';

  @override
  String setRemindersOn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count activés',
      one: '1 activé',
    );
    return '$_temp0';
  }

  @override
  String get setUnits => 'Unités';

  @override
  String get setUnitsImperial => 'lb et °F';

  @override
  String get setUnitsMetric => 'kg et °C';

  @override
  String get setDataLocal => 'Vos données restent sur ce téléphone';

  @override
  String get setDataLocalHint => 'Rien n’est envoyé ni partagé.';

  @override
  String get setExport => 'Exporter mes données';

  @override
  String get setExportHint => 'Un tableur (CSV) et une copie complète (JSON).';

  @override
  String get setExportEmpty =>
      'Rien à exporter pour l’instant. Notez d’abord une journée.';

  @override
  String get setExportSubject => 'Mes données Petaly';

  @override
  String get setExportFailed => 'Impossible d’ouvrir le partage. Réessayez.';

  @override
  String get setDeleteAll => 'Supprimer toutes mes données';

  @override
  String get setDeleteTitle => 'Tout supprimer ?';

  @override
  String get setDeleteBody =>
      'Cela supprime toutes les règles, notes et réglages de ce téléphone. C’est irréversible.';

  @override
  String get setDeleteConfirm => 'Tout supprimer';

  @override
  String setFooter(String version) {
    return 'Petaly $version · Vos données sont enregistrées sur cet appareil.';
  }

  @override
  String get remTitle => 'Rappels';

  @override
  String get remIntro =>
      'Seulement ceux que vous activez. Jamais de pub ni de marketing.';

  @override
  String get remBlocked =>
      'Les notifications sont désactivées pour Petaly. Activez-les dans Réglages du téléphone → Petaly → Notifications, puis réessayez.';

  @override
  String get remSectionCycle => 'Votre cycle';

  @override
  String get remPregnancyPaused =>
      'Les rappels du cycle sont en pause pendant le suivi de votre grossesse.';

  @override
  String get remPeriodSoon => 'Règles bientôt';

  @override
  String remPeriodSoonHint(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days jours avant le début possible',
      one: '$days jour avant le début possible',
    );
    return '$_temp0';
  }

  @override
  String get remPeriodStart => 'Vos règles ont-elles commencé ?';

  @override
  String get remPeriodStartHint => 'Le jour le plus probable';

  @override
  String get remFertile => 'Fenêtre fertile';

  @override
  String get remFertileOff => 'Nécessite les estimations (mode énergie activé)';

  @override
  String get remFertileHint => 'Quand elle peut commencer (estimation)';

  @override
  String get remCycleAt => 'Rappels du cycle à';

  @override
  String get remSectionDaily => 'Chaque jour';

  @override
  String get remDaily => 'Bilan du jour';

  @override
  String remAt(String time) {
    return 'À $time';
  }

  @override
  String get remTime => 'Heure';

  @override
  String get remPill => 'Rappel de pilule';

  @override
  String get remSectionPrivacy => 'Confidentialité';

  @override
  String get remDiscreet => 'Texte discret';

  @override
  String get remDiscreetHint =>
      'L’écran verrouillé n’affiche jamais « règles ».';

  @override
  String get remFooter =>
      'Les rappels sont programmés sur ce téléphone. Rien n’est envoyé à un serveur.';

  @override
  String get remPickTitle => 'Me le rappeler à';

  @override
  String remChangeTime(String label, String time) {
    return '$label $time. Modifier';
  }

  @override
  String get remDaysBefore => 'Jours avant';

  @override
  String get remOneLess => 'Un jour de moins';

  @override
  String get remOneMore => 'Un jour de plus';

  @override
  String remPreviewLabel(String title, String body) {
    return 'Aperçu de l’écran verrouillé : $title. $body';
  }

  @override
  String get remNow => 'maintenant';

  @override
  String get notifDailyTitle => 'Comment vous sentez-vous aujourd’hui ?';

  @override
  String get notifDailyBody =>
      'Un bilan de 10 secondes aide Petaly à connaître vos tendances.';

  @override
  String get notifDailyQuiet => 'C’est l’heure de votre bilan.';

  @override
  String get notifPillTitle => 'Rappel de pilule';

  @override
  String get notifPillBody => 'C’est l’heure de prendre votre pilule.';

  @override
  String get notifPillQuiet => 'Votre rappel quotidien.';

  @override
  String get notifPeriodSoonTitle => 'Vos règles pourraient bientôt commencer';

  @override
  String notifPeriodSoonBody(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other:
          'Elles pourraient commencer dans environ $days jours. Une estimation basée sur vos cycles.',
      one:
          'Elles pourraient commencer dans environ $days jour. Une estimation basée sur vos cycles.',
    );
    return '$_temp0';
  }

  @override
  String get notifGentle => 'Un petit rappel de Petaly.';

  @override
  String get notifPeriodStartTitle => 'Vos règles ont-elles commencé ?';

  @override
  String get notifPeriodStartBody =>
      'Notez-le dans Petaly et vos estimations se mettent à jour aussitôt.';

  @override
  String get notifQuickCheckIn => 'C’est l’heure d’un petit bilan.';

  @override
  String get notifFertileTitle =>
      'Votre fenêtre fertile pourrait commencer aujourd’hui';

  @override
  String get notifFertileBody =>
      'Une estimation, pas une méthode de contraception.';

  @override
  String get notifTrialTitle => 'Votre essai gratuit se termine dans 2 jours';

  @override
  String get notifTrialBody =>
      'Votre essai gratuit se termine dans 2 jours. Aucun prélèvement si vous résiliez avant.';

  @override
  String get notifTrialQuiet =>
      'Un rappel concernant votre compte. Ouvrez Petaly pour en savoir plus.';

  @override
  String get premTitle => 'Petaly Premium';

  @override
  String get premClose => 'Fermer Premium';

  @override
  String get premHeadlineActive => 'Votre espace pour mieux vous comprendre';

  @override
  String get premHeadline => 'Un peu plus de clarté,\navec Petaly Premium';

  @override
  String get premFree => 'Le suivi de votre cycle reste gratuit. Toujours.';

  @override
  String get premBenefitAi => 'Plus de place pour vos questions';

  @override
  String get premBenefitAiDetail => 'Beaucoup plus de questions, chaque jour';

  @override
  String get premBenefitInsights => 'Un regard plus précis sur vos tendances';

  @override
  String get premBenefitInsightsDetail =>
      'Tout votre historique de cycles et vos symptômes récurrents';

  @override
  String get premBenefitReport =>
      'Un moment pour faire le point sur votre semaine';

  @override
  String get premBenefitReportDetail =>
      'Un bilan IA chaque semaine et un PDF pour votre médecin';

  @override
  String get premPlannedUsd => 'Offres prévues · USD';

  @override
  String get premPlannedTag => 'Prévu · USD';

  @override
  String get premYearly => 'Annuel';

  @override
  String get premMonthly => 'Mensuel';

  @override
  String premPerYear(String price) {
    return '$price/an';
  }

  @override
  String premPerMonth(String price) {
    return '$price/mois';
  }

  @override
  String premAboutMonthly(String price) {
    return 'environ $price/mois';
  }

  @override
  String premTrialYear(int days, String price) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days jours',
      one: '$days jour',
    );
    return 'Essai gratuit de $_temp0, puis $price/an. Résiliable à tout moment dans les Réglages. Renouvellement automatique sauf résiliation au moins 24 heures avant la fin de l’essai.';
  }

  @override
  String premRenewYear(String price) {
    return '$price/an. Renouvellement automatique. Résiliable à tout moment dans les Réglages.';
  }

  @override
  String premTrialMonth(int days, String price) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days jours',
      one: '$days jour',
    );
    return 'Essai gratuit de $_temp0, puis $price/mois. Résiliable à tout moment dans les Réglages. Renouvellement automatique sauf résiliation au moins 24 heures avant la fin de l’essai.';
  }

  @override
  String premRenewMonth(String price) {
    return '$price/mois. Renouvellement automatique. Résiliable à tout moment dans les Réglages.';
  }

  @override
  String premPlannedOffer(String price) {
    return 'Offre annuelle prévue : essai gratuit de 7 jours, puis $price/an. Résiliable à tout moment dans les Réglages. L’éligibilité est confirmée par la boutique.';
  }

  @override
  String get premSoon =>
      'Impossible de charger les offres. Vérifiez votre connexion et réessayez.';

  @override
  String get premActiveNote => 'Premium est actif sur votre compte.';

  @override
  String get premActiveButton => 'Premium actif';

  @override
  String get premStartTrial => 'Commencer l’essai gratuit';

  @override
  String get premContinue => 'Continuer avec Premium';

  @override
  String get premRestore => 'Restaurer les achats';

  @override
  String get premRestored => 'Achats restaurés.';

  @override
  String get premNoSubscription => 'Aucun abonnement actif trouvé.';

  @override
  String get premTerms => 'Conditions';

  @override
  String get premPrivacy => 'Confidentialité';

  @override
  String get premLinkUnavailable =>
      'Cette page n’est pas encore disponible. Réessayez plus tard.';

  @override
  String get premErrProcessing =>
      'Votre achat est encore en cours de traitement. Essayez de restaurer vos achats dans un instant.';

  @override
  String get premErrNotFound =>
      'Aucun abonnement Premium actif n’a été trouvé pour ce compte de la boutique.';

  @override
  String get premErrUnreachable =>
      'Impossible de joindre la boutique. Vérifiez votre connexion et réessayez.';

  @override
  String get premErrPurchaseFailed =>
      'Impossible de finaliser l’achat. Réessayez.';

  @override
  String get premErrRestoreFailed =>
      'Impossible de restaurer les achats. Vérifiez votre connexion et réessayez.';

  @override
  String get premErrUnavailable =>
      'Les achats ne sont pas encore disponibles sur cet appareil. Réessayez plus tard.';

  @override
  String get coreEstimate => 'Estimation';

  @override
  String get corePhasePeriod => 'Règles';

  @override
  String get corePhaseFollicular => 'Phase folliculaire';

  @override
  String get corePhaseFertile => 'Fenêtre fertile (estimation)';

  @override
  String get corePhaseOvulation => 'Ovulation (estimation)';

  @override
  String get corePhaseLuteal => 'Phase lutéale';

  @override
  String get corePeriodStartQuestion => 'Quand vos règles ont-elles commencé ?';

  @override
  String get coreSavedToday => 'Début des règles enregistré pour aujourd’hui.';

  @override
  String coreSavedOn(String date) {
    return 'Début des règles enregistré pour le $date.';
  }

  @override
  String get coreSavedOnTime =>
      'Enregistré. Pile le jour estimé. Prévisions mises à jour.';

  @override
  String coreSavedEarlier(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other:
          'Enregistré. Elles sont arrivées $days jours plus tôt que prévu. Prévisions mises à jour.',
      one:
          'Enregistré. Elles sont arrivées $days jour plus tôt que prévu. Prévisions mises à jour.',
    );
    return '$_temp0';
  }

  @override
  String coreSavedLater(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other:
          'Enregistré. Elles sont arrivées $days jours plus tard que prévu. Prévisions mises à jour.',
      one:
          'Enregistré. Elles sont arrivées $days jour plus tard que prévu. Prévisions mises à jour.',
    );
    return '$_temp0';
  }

  @override
  String get coreSaveFailed => 'Impossible d’enregistrer. Réessayez.';

  @override
  String get coreChooseDate => 'Choisissez une date';

  @override
  String coreDateChange(String date) {
    return 'Date, $date. Modifier';
  }

  @override
  String get corePrevMonth => 'Mois précédent';

  @override
  String get coreNextMonth => 'Mois suivant';

  @override
  String get coreProgress => 'Progression';

  @override
  String coreStep(int current, int total) {
    return 'Étape $current sur $total';
  }

  @override
  String corePart(int current, int total) {
    return 'Partie $current sur $total';
  }

  @override
  String coreDaysUnit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'jours',
      one: 'jour',
    );
    return '$_temp0';
  }

  @override
  String coreDaysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jours',
      one: '$count jour',
    );
    return '$_temp0';
  }

  @override
  String get svViewProfile => 'Voir le profil';

  @override
  String get svAddName => 'Ajoutez votre prénom';

  @override
  String get svExperienceTitle => 'Votre expérience Petaly';

  @override
  String svModeChanged(String mode) {
    return 'Mode : $mode';
  }

  @override
  String get svPremiumBody =>
      'Des analyses plus poussées et plus de réponses. Le suivi reste gratuit.';

  @override
  String get svPremiumCta => 'Voir Premium';

  @override
  String get svSecCycle => 'Votre cycle';

  @override
  String get svSecApp => 'Application';

  @override
  String get svSecPrivacy => 'Confidentialité et données';

  @override
  String get svSecSubscription => 'Abonnement';

  @override
  String get svSecAbout => 'Aide et à propos';

  @override
  String get svCycleOvulation => 'Cycle et ovulation';

  @override
  String svCycleSummary(int cycle, int period) {
    return 'Cycle de $cycle jours · règles de $period jours';
  }

  @override
  String get svPrivacyHint => 'Sur ce téléphone · export · suppression';

  @override
  String get svAbout => 'À propos de Petaly';

  @override
  String svAboutHint(String version) {
    return 'Version $version';
  }

  @override
  String get svProtectedTitle => 'Vos données sont protégées';

  @override
  String get svProtectedBody =>
      'Vos données restent sur ce téléphone. Pas de publicité, aucune revente de données, et vous pouvez tout supprimer à tout moment.';

  @override
  String get svLearnMore => 'En savoir plus';

  @override
  String get svProfileTitle => 'Profil';

  @override
  String get svChooseAvatar => 'Choisissez une image';

  @override
  String get svAvatarInitial => 'Initiale';

  @override
  String get svNameLabel => 'Votre prénom';

  @override
  String get svNameHint => 'Prénom ou surnom';

  @override
  String get svNameSaved => 'Prénom enregistré.';

  @override
  String get svLifestyle => 'Mode de vie';

  @override
  String get svLifestyleHint => 'Sert aux idées de votre plan du jour.';

  @override
  String get svPrivacyTitle => 'Confidentialité et données';

  @override
  String get svFactPhone => 'Vos données sont enregistrées sur ce téléphone.';

  @override
  String get svFactNoAds => 'Pas de publicité ni de suivi publicitaire.';

  @override
  String get svFactConsent =>
      'Rien ne quitte votre téléphone sans votre accord.';

  @override
  String get svFactDelete => 'Vous pouvez tout supprimer à tout moment.';

  @override
  String get svLegal => 'Mentions légales';

  @override
  String get svAboutBody =>
      'Petaly vous aide à comprendre votre cycle. L’app donne des estimations et des informations, pas un avis médical ni un diagnostic, et ce n’est pas une méthode de contraception. Si quelque chose vous inquiète, parlez-en à un médecin ou à une sage-femme.';

  @override
  String get svLicenses => 'Licences open source';

  @override
  String get svCredits =>
      'Illustrations et certaines icônes : créations originales Petaly. Icônes : Iconsax (MIT).';

  @override
  String get svPregnancyDueTitle =>
      'Quelle est la date prévue de l’accouchement ?';

  @override
  String svAvatarPortrait(int n) {
    return 'Portrait $n';
  }

  @override
  String get svAiConsent => 'Assistant IA';

  @override
  String get svAiConsentOn =>
      'Activé : votre question et un résumé de vos données sont envoyés à Google quand vous posez une question';

  @override
  String get svAiConsentOff =>
      'Désactivé : rien n’est envoyé. Petaly vous redemandera avant votre prochaine question';

  @override
  String get shellToday => 'Aujourd’hui';

  @override
  String get shellCalendar => 'Calendrier';

  @override
  String get shellInsights => 'Analyses';

  @override
  String get shellAdvice => 'Conseils';

  @override
  String get shellMessages => 'Messages';

  @override
  String get phasePeriod => 'Règles';

  @override
  String get phaseFollicular => 'Phase folliculaire';

  @override
  String get phaseFertile => 'Fenêtre fertile (estimation)';

  @override
  String get phaseOvulation => 'Ovulation (estimation)';

  @override
  String get phaseLuteal => 'Phase lutéale';

  @override
  String get phaseShortFertile => 'Fenêtre fertile';

  @override
  String get phaseShortOvulation => 'Ovulation';

  @override
  String get phaseHintMenstruation =>
      'L’énergie est souvent plus basse pendant les règles. Le repos et la chaleur peuvent soulager les crampes.';

  @override
  String get phaseHintFollicular =>
      'Beaucoup de personnes ont plus d’énergie en ce moment, car les œstrogènes augmentent.';

  @override
  String get phaseHintFertile =>
      'Voici votre fenêtre fertile estimée. Ce n’est pas une méthode de contraception.';

  @override
  String get phaseHintOvulation =>
      'L’ovulation pourrait avoir lieu autour d’aujourd’hui. C’est une estimation, pas une méthode de contraception.';

  @override
  String get phaseHintLuteal =>
      'L’énergie baisse souvent dans les jours qui précèdent les règles. Se coucher plus tôt peut aider.';

  @override
  String get todayStatusEnergy => 'Organisez-vous selon votre énergie';

  @override
  String get todayStatusNoData =>
      'Ajoutez vos dernières règles pour voir votre cycle';

  @override
  String todayStatusPeriodDay(int day) {
    return 'Jour $day des règles';
  }

  @override
  String todayStatusRange(int from, int to) {
    String _temp0 = intl.Intl.pluralLogic(
      to,
      locale: localeName,
      other: 'Vos règles pourraient commencer dans $from à $to jours',
      one: 'Vos règles pourraient commencer dans $from à $to jour',
    );
    return '$_temp0';
  }

  @override
  String todayStatusInDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Vos règles pourraient commencer dans $days jours',
      one: 'Vos règles pourraient commencer dans 1 jour',
    );
    return '$_temp0';
  }

  @override
  String todaySubEstimatedFor(String date) {
    return 'Estimation : $date';
  }

  @override
  String get todaySubVaries =>
      'Vos cycles varient : c’est donc une fenêtre, pas une date précise.';

  @override
  String get todayStatusTomorrow => 'Vos règles pourraient commencer demain';

  @override
  String get todayStatusToday => 'Règles prévues aujourd’hui';

  @override
  String get todaySubExpectedToday =>
      'C’est une estimation. Notez-les quand elles commencent.';

  @override
  String get todayStatusAnyDay =>
      'Vos règles peuvent arriver d’un jour à l’autre';

  @override
  String todaySubPastEstimate(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other:
          '$days jours après l’estimation, toujours dans votre fenêtre habituelle.',
      one: '1 jour après l’estimation, toujours dans votre fenêtre habituelle.',
    );
    return '$_temp0';
  }

  @override
  String todayStatusLate(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Vos règles ont $days jours de retard sur l’estimation',
      one: 'Vos règles ont 1 jour de retard sur l’estimation',
    );
    return '$_temp0';
  }

  @override
  String get todaySubLate =>
      'Le stress, un voyage ou une maladie peuvent retarder les règles. Si vous pouvez être enceinte, un test vous le dira.';

  @override
  String get todayEditPeriod => 'Modifier les règles';

  @override
  String get todayLogPeriodStart => 'Noter le début des règles';

  @override
  String get todayLogFeels => 'Noter votre ressenti';

  @override
  String get todaySymptoms => 'Symptômes';

  @override
  String get todayLogTest => 'Noter un test';

  @override
  String get todayDailyInsights => 'Mes repères du jour';

  @override
  String get todayDailyGuides => 'Guides du jour';

  @override
  String get todayJournal => 'Mon journal';

  @override
  String get todayPatterns => 'Mes tendances';

  @override
  String get todayCycleHistory => 'Historique des cycles';

  @override
  String get todayRingDay => 'Jour';

  @override
  String get todaySettingsTooltip => 'Réglages';

  @override
  String get todayOpenCalendar => 'Ouvrir le calendrier';

  @override
  String get todayEnergyToday => 'Énergie du jour';

  @override
  String get todayFutureSnack =>
      'Vous pouvez noter aujourd’hui ou les jours passés.';

  @override
  String get todayFertileEst => 'Fenêtre fertile (est.)';

  @override
  String get todayOvulationEst => 'Ovulation (est.)';

  @override
  String get todayEstimatesOnly =>
      'Estimations uniquement. Pas une méthode de contraception.';

  @override
  String todayDayCount(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days jours',
      one: '1 jour',
    );
    return '$_temp0';
  }

  @override
  String get todayConfLearning => 'En apprentissage';

  @override
  String get todayConfLow => 'Confiance faible';

  @override
  String get todayConfGood => 'Bonne confiance';

  @override
  String get todayConfHigh => 'Confiance élevée';

  @override
  String get todayNextPeriod => 'Prochaines règles';

  @override
  String todayMostLikely(String date) {
    return 'Plus probable : $date';
  }

  @override
  String todayNextSem(
    String from,
    String to,
    String likely,
    String confidence,
  ) {
    return 'Prochaines règles probables entre le $from et le $to, plus probablement le $likely. $confidence.';
  }

  @override
  String get todayEnergyModeNote =>
      'Le mode énergie est activé : Aujourd’hui n’affiche donc pas de date précise.';

  @override
  String get todayHowEstimate => 'Comment nous estimons';

  @override
  String get todayHowLumaEstimates => 'Comment Petaly estime';

  @override
  String todayWhyLearning(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other:
          'D’après la durée de cycle choisie ($days jours). Notez vos prochaines règles et Petaly commencera à apprendre votre rythme.',
      one: 'D’après la durée de cycle choisie (1 jour). Notez vos prochaines règles et Petaly commencera à apprendre votre rythme.',
    );
    return '$_temp0';
  }

  @override
  String todaySpanRange(int from, int to) {
    String _temp0 = intl.Intl.pluralLogic(
      to,
      locale: localeName,
      other: '$from à $to jours',
      one: '$from à $to jour',
    );
    return '$_temp0';
  }

  @override
  String todayWhyVaries(int n, String span) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other:
          'Vos $n derniers cycles ont duré $span : la fenêtre est donc plus large. C’est courant, et elle s’affinera à mesure que vous notez.',
      one:
          'Votre dernier cycle a duré $span : la fenêtre est donc plus large. C’est courant, et elle s’affinera à mesure que vous notez.',
    );
    return '$_temp0';
  }

  @override
  String todayWhyFewBased(int n, String span) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'D’après $n cycles notés ($span).',
      one: 'D’après 1 cycle noté ($span).',
    );
    return '$_temp0';
  }

  @override
  String todayWhyFewMore(int more) {
    String _temp0 = intl.Intl.pluralLogic(
      more,
      locale: localeName,
      other: 'Notez-en encore $more pour l’affiner.',
      one: 'Notez-en encore 1 pour l’affiner.',
    );
    return '$_temp0';
  }

  @override
  String todayWhySteady(int n, String span) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'D’après vos $n derniers cycles ($span).',
      one: 'D’après votre dernier cycle ($span).',
    );
    return '$_temp0';
  }

  @override
  String get todayExpOwnTitle => 'À partir de vos propres règles';

  @override
  String get todayExpOwnBody =>
      'Nous faisons la moyenne de vos 6 derniers cycles. Avant cela, nous utilisons la durée de cycle que vous avez choisie.';

  @override
  String get todayExpWindowTitle => 'Une fenêtre, pas un seul jour';

  @override
  String get todayExpWindowBody =>
      'Les cycles varient de quelques jours : nous montrons donc les jours où vos règles sont susceptibles de commencer. Plus vos cycles varient, plus la fenêtre est large.';

  @override
  String get todayExpSureTitle => 'Notre niveau de confiance';

  @override
  String get todayExpSureBody =>
      'En apprentissage : pas encore de cycle complet. Faible : 1 ou 2 cycles, ou des cycles très variables. Bonne et élevée : 3 cycles réguliers ou plus.';

  @override
  String get todayExpLearnTitle => 'Elle apprend à mesure que vous notez';

  @override
  String get todayExpLearnBody =>
      'Chaque fois que vous notez vos règles, la fenêtre se met à jour immédiatement.';

  @override
  String get todayExpDisclaimer =>
      'Estimations uniquement, ni avis médical ni méthode de contraception.';

  @override
  String get todayPlanTitle => 'Votre programme du jour';

  @override
  String get todayPlanEnergyQ => 'Comment est votre énergie ?';

  @override
  String get todayPlanLow => 'Basse';

  @override
  String get todayPlanSteady => 'Stable';

  @override
  String get todayPlanHigh => 'Élevée';

  @override
  String todayPlanMove(int minutes) {
    return 'Bouger · $minutes min';
  }

  @override
  String get todayPlanMeal => 'Idée de repas';

  @override
  String get todayPlanCare => 'Prendre soin de soi';

  @override
  String todayPlanSwap(String title) {
    return 'Remplacer : $title';
  }

  @override
  String get todayPlanStop => 'Arrêtez si quelque chose fait mal.';

  @override
  String get todayPlanUndone => 'Marquer comme non fait';

  @override
  String get todayPlanDone => 'Marquer comme fait';

  @override
  String get todayIdeaMoveStrollTitle => 'Une balade facile en plein air';

  @override
  String get todayIdeaMoveStrollSteps =>
      'Choisissez un parcours plat. Marchez à un rythme détendu, puis ralentissez pendant les dernières minutes.';

  @override
  String get todayIdeaMoveChairTitle => 'Mobilité douce sur une chaise';

  @override
  String get todayIdeaMoveChairSteps =>
      'Asseyez-vous confortablement, faites rouler vos épaules et tourner vos chevilles. Alternez une marche lente assise et des pauses.';

  @override
  String get todayIdeaMoveLoopTitle => 'Un tour de quartier';

  @override
  String get todayIdeaMoveLoopSteps =>
      'Commencez par une marche tranquille. Accélérez jusqu’à un rythme confortable, puis terminez doucement.';

  @override
  String get todayIdeaMoveStretchTitle => 'Une pause étirements debout';

  @override
  String get todayIdeaMoveStretchSteps =>
      'Marchez doucement sur place. Alternez étirements latéraux et étirements doux des mollets, avec une pause entre chaque mouvement.';

  @override
  String get todayIdeaMoveBriskTitle => 'Fractionné de marche rapide';

  @override
  String get todayIdeaMoveBriskSteps =>
      'Marchez tranquillement pour vous échauffer. Alternez une minute de marche rapide et une minute à allure douce. Récupérez lentement.';

  @override
  String get todayIdeaMoveCircuitTitle => 'Un circuit dans le salon';

  @override
  String get todayIdeaMoveCircuitSteps =>
      'Échauffez-vous en marchant tranquillement. Alternez assis-debout sur une chaise, pompes contre le mur et pas chassés, avec du repos entre les tours.';

  @override
  String get todayIdeaMealChickpeaTitle => 'Bol de pois chiches au citron';

  @override
  String get todayIdeaMealChickpeaSteps =>
      'Rincez les pois chiches et coupez le concombre en tranches. Mélangez avec du riz cuit, du jus de citron et de l’huile d’olive.';

  @override
  String get todayIdeaMealOatsTitle =>
      'Flocons d’avoine au beurre de cacahuète';

  @override
  String get todayIdeaMealOatsSteps =>
      'Faites mijoter les flocons d’avoine dans l’eau jusqu’à ce qu’ils soient tendres. Ajoutez du beurre de cacahuète et des rondelles de banane.';

  @override
  String get todayIdeaMealLentilTitle => 'Tartine lentilles et tomates';

  @override
  String get todayIdeaMealLentilSteps =>
      'Réchauffez des lentilles cuites avec des tomates hachées. Versez sur du pain grillé et ajoutez des herbes fraîches.';

  @override
  String get todayIdeaMealAvocadoTitle => 'Tartine avocat et citron vert';

  @override
  String get todayIdeaMealAvocadoSteps =>
      'Écrasez l’avocat avec du jus de citron vert. Étalez sur du pain grillé et ajoutez des tranches de tomate.';

  @override
  String get todayIdeaMealYogurtTitle => 'Bol de yaourt aux fruits rouges';

  @override
  String get todayIdeaMealYogurtSteps =>
      'Versez du yaourt nature dans un bol. Ajoutez des fruits rouges, des flocons d’avoine et une pincée de cannelle.';

  @override
  String get todayIdeaMealTunaTitle => 'Wrap thon et concombre';

  @override
  String get todayIdeaMealTunaSteps =>
      'Mélangez du thon en boîte avec du jus de citron et de l’huile d’olive. Ajoutez du concombre en tranches et roulez dans une tortilla.';

  @override
  String get todayIdeaCareOutsideTitle => 'Une minute au calme dehors';

  @override
  String get todayIdeaCareOutsideSteps =>
      'Sortez ou asseyez-vous près d’une fenêtre. Repérez trois sons autour de vous et laissez vos épaules se détendre.';

  @override
  String get todayIdeaCareEveningTitle => 'Préparez une soirée reposante';

  @override
  String get todayIdeaCareEveningSteps =>
      'Choisissez une heure pour décompresser. Prévoyez une lecture réconfortante et tamisez une lumière proche.';

  @override
  String get todayIdeaCarePauseTitle => 'Une pause entre deux tâches';

  @override
  String get todayIdeaCarePauseSteps =>
      'Posez votre téléphone, installez-vous confortablement et accordez-vous une minute avant la tâche suivante.';

  @override
  String get todayPregJournal => 'Votre journal de grossesse';

  @override
  String get todayPregDueToday => 'Votre terme est prévu aujourd’hui';

  @override
  String get todayPregTimeline => 'Le fil de votre grossesse';

  @override
  String todayPregDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Plus que $days jours avant le terme',
      one: 'Plus que 1 jour avant le terme',
    );
    return '$_temp0';
  }

  @override
  String todayPregDueDate(String date) {
    return 'Terme estimé · $date';
  }

  @override
  String get todayPregDueHelp => 'Terme estimé';

  @override
  String get todayPregAddDue => 'Ajouter le terme estimé';

  @override
  String get todayPregEditDue => 'Modifier le terme';

  @override
  String get todayPregClear => 'Effacer la date';

  @override
  String get calGoToday => 'Aller à aujourd’hui';

  @override
  String get calMonth => 'Mois';

  @override
  String get calYear => 'Année';

  @override
  String get calPrevMonth => 'Mois précédent';

  @override
  String get calNextMonth => 'Mois suivant';

  @override
  String get calPrevYear => 'Année précédente';

  @override
  String get calNextYear => 'Année suivante';

  @override
  String get calPredictionsUpdated => 'Prévisions mises à jour';

  @override
  String get calSaveError =>
      'Impossible d’enregistrer vos jours de règles. Réessayez.';

  @override
  String get calLegendPredicted => 'Règles prévues';

  @override
  String get calLegendPossible => 'Début possible (fenêtre large)';

  @override
  String get calPredictedEst => 'Règles prévues (estimation)';

  @override
  String calCycleDay(int day) {
    return 'Jour $day du cycle';
  }

  @override
  String get calPeriodStarted => 'Début des règles';

  @override
  String calFlow(String flow) {
    return 'Flux : $flow';
  }

  @override
  String calOvulationTest(String result) {
    return 'Test d’ovulation : $result';
  }

  @override
  String calPregnancyTest(String result) {
    return 'Test de grossesse : $result';
  }

  @override
  String calWater(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count verres d’eau',
      one: '1 verre d’eau',
    );
    return '$_temp0';
  }

  @override
  String get calFutureEmpty => 'Vous pourrez noter ce jour quand il arrivera.';

  @override
  String get calNothingLogged => 'Aucun symptôme ni activité noté.';

  @override
  String get calLogDay => 'Noter ce jour';

  @override
  String get calEditDay => 'Modifier ce jour';

  @override
  String get calStatPeriodDays => 'Jours de règles notés';

  @override
  String get calStatCycles => 'Cycles suivis';

  @override
  String get calNoDataBanner =>
      'Notez vos dernières règles pour voir les prévisions.';

  @override
  String get calTapDays => 'Touchez les jours où vous avez eu vos règles.';

  @override
  String calDaysSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jours sélectionnés',
      one: '1 jour sélectionné',
    );
    return '$_temp0';
  }

  @override
  String get calSaving => 'Enregistrement…';

  @override
  String get calFooterHint =>
      'Touchez un jour pour le modifier. Les jours à venir ne peuvent pas encore être notés.';

  @override
  String get calSemSeparator => ', ';

  @override
  String get calSemLogged => 'règles notées';

  @override
  String get calSemPredicted => 'règles prévues';

  @override
  String get calSemPossible => 'début des règles possible';

  @override
  String get calSemFertile => 'fenêtre fertile estimée';

  @override
  String get calSemOvulation => 'ovulation estimée';

  @override
  String get calSemToday => 'aujourd’hui';

  @override
  String get calSemHasLog => 'jour noté';

  @override
  String get calSemUnavailable => 'indisponible';

  @override
  String get insNeeds3 => 'Il faut 3 cycles';

  @override
  String get insVeryRegular => 'Très régulier';

  @override
  String get insFairlyRegular => 'Plutôt régulier';

  @override
  String get insIrregular => 'Irrégulier';

  @override
  String get insAvgCycle => 'Cycle moyen';

  @override
  String get insPeriodSetting => 'Durée des règles (réglage)';

  @override
  String get insAvgPeriod => 'Durée moyenne des règles';

  @override
  String get insCyclesLogged => 'Cycles notés';

  @override
  String get insRegularity => 'Régularité';

  @override
  String insUnitDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'jours',
      one: 'jour',
    );
    return '$_temp0';
  }

  @override
  String get insLog2 =>
      'Notez 2 fois vos règles pour voir la durée de votre cycle.';

  @override
  String get insUntilThen =>
      'D’ici là, les chiffres ci-dessus viennent de vos réglages.';

  @override
  String get insTopSymptoms => 'Symptômes les plus notés';

  @override
  String get insSymptomsEmpty =>
      'Notez vos symptômes pendant quelques jours pour voir des tendances.';

  @override
  String get insTopMoods => 'Humeurs les plus notées';

  @override
  String get insMoodsEmpty =>
      'Notez votre humeur pendant quelques jours pour voir des tendances.';

  @override
  String insDaySoFar(int day) {
    return 'Jour $day pour l’instant';
  }

  @override
  String get insYourCycles => 'Vos cycles';

  @override
  String get insShowFewer => 'Afficher moins';

  @override
  String get insSeeAll => 'Tout voir';

  @override
  String get insDashHint =>
      'Chaque trait représente un jour. Les traits rose foncé sont les jours de règles.';

  @override
  String insSemPeriodDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jours de règles',
      one: '1 jour de règles',
    );
    return '$_temp0';
  }

  @override
  String get insPeriodLength => 'Durée des règles';

  @override
  String insPeriodsLast(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Vos règles durent $days jours en moyenne',
      one: 'Vos règles durent 1 jour en moyenne',
    );
    return '$_temp0';
  }

  @override
  String get msgReview => 'Revoir votre saisie';

  @override
  String get msgReviewSub =>
      'Ouvrez l’humeur et les symptômes notés aujourd’hui.';

  @override
  String get msgCheckin => 'Votre bilan du jour';

  @override
  String get msgCheckinSub => 'Notez comment vous vous sentez aujourd’hui.';

  @override
  String get msgCalendar => 'Votre calendrier de cycle';

  @override
  String get msgCalendarSub =>
      'Parcourez les jours passés et modifiez une saisie.';

  @override
  String get msgGuides => 'Des guides pour votre journée';

  @override
  String get msgGuidesSub =>
      'Lisez sur votre calendrier, le mouvement et les repas.';

  @override
  String get tdAskDefault =>
      'Pourquoi vous sentez-vous ainsi aujourd’hui ? Demandez à Petaly';

  @override
  String get tdAskPeriodQ =>
      'Qu’est-ce qui peut m’aider à me sentir mieux pendant mes règles ?';

  @override
  String get tdLogSymptoms => 'Notez vos symptômes';

  @override
  String get tdLoggedToday => 'Noté aujourd’hui';

  @override
  String get tdSymptomsToExpect => 'Symptômes possibles';

  @override
  String get tdChanceTitle => 'Probabilité de grossesse aujourd’hui';

  @override
  String get tdChanceLow => 'Faible';

  @override
  String get tdChanceMedium => 'Moyenne';

  @override
  String get tdChanceHigh => 'Élevée';

  @override
  String get tdChanceLowBody =>
      'Vous êtes en dehors de votre fenêtre fertile estimée. La probabilité est plus faible, mais jamais nulle.';

  @override
  String get tdChanceHighBody =>
      'Vous êtes dans votre fenêtre fertile estimée. Les spermatozoïdes vivent jusqu’à 5 jours, l’ovule environ 1 jour après l’ovulation.';

  @override
  String get tdStEstimateT => 'Seulement une estimation';

  @override
  String get tdStEstimateB =>
      'Ces jours sont estimés à partir de vos données et peuvent être faux. Petaly n’est pas un moyen de contraception.';

  @override
  String get tdStMen1T => 'Pendant vos règles';

  @override
  String get tdStMen1B =>
      'Crampes, fatigue et douleurs dans le bas du dos sont fréquentes les premiers jours, quand l’utérus élimine sa muqueuse.';

  @override
  String get tdStMen2T => 'Ce qui peut aider';

  @override
  String get tdStMen2B =>
      'De la chaleur sur le ventre, des mouvements doux, assez d’eau et des aliments riches en fer comme les lentilles ou les épinards.';

  @override
  String get tdStMen3T => 'Quand consulter';

  @override
  String get tdStMen3B =>
      'Si vous remplissez une serviette ou un tampon toutes les heures pendant plusieurs heures, avez très mal ou vous sentez faible, consultez un médecin.';

  @override
  String get tdStFol1T => 'L’énergie revient';

  @override
  String get tdStFol1B =>
      'Les œstrogènes augmentent après les règles. Beaucoup se sentent plus légères, concentrées et sociables.';

  @override
  String get tdStFol2T => 'Peau et humeur';

  @override
  String get tdStFol2B =>
      'La peau est souvent plus nette et l’humeur plus stable pendant cette phase.';

  @override
  String get tdStFol3T => 'Profitez-en';

  @override
  String get tdStFol3B =>
      'Un bon moment pour commencer une habitude ou une séance plus intense, si vous en avez envie.';

  @override
  String get tdStFer1T => 'Vos jours fertiles';

  @override
  String get tdStFer1B =>
      'Les pertes peuvent devenir plus claires et glissantes, et le désir peut augmenter.';

  @override
  String get tdStFer2T => 'Petits signes';

  @override
  String get tdStFer2B =>
      'Certaines ressentent un léger ballonnement, une sensibilité des seins ou un petit tiraillement d’un côté du bas-ventre.';

  @override
  String get tdStOvu1T => 'Autour de l’ovulation';

  @override
  String get tdStOvu1B =>
      'Un ovule est libéré. Certaines ressentent un petit tiraillement d’un côté du bas-ventre.';

  @override
  String get tdStOvu2T => 'Signes du corps';

  @override
  String get tdStOvu2B =>
      'Des pertes claires et filantes sont fréquentes, et la température du corps monte un peu ensuite.';

  @override
  String get tdStLut1T => 'Avant vos règles';

  @override
  String get tdStLut1B =>
      'La progestérone augmente, puis les deux hormones baissent. Ballonnements, fringales, seins sensibles et sautes d’humeur sont fréquents.';

  @override
  String get tdStLut2T => 'Ce qui peut aider';

  @override
  String get tdStLut2B =>
      'Des repas réguliers, moins de sel et de caféine, un bon sommeil et des mouvements doux peuvent apaiser le SPM.';

  @override
  String get tdStLut3T => 'Quand consulter';

  @override
  String get tdStLut3B =>
      'Si les changements d’humeur sont très forts ou gênent votre quotidien, parlez-en à un médecin. Il existe de l’aide.';

  @override
  String get tdStoryClose => 'Fermer';

  @override
  String get tdStoryNext => 'Suivant';

  @override
  String get tdStoryPrev => 'Précédent';

  @override
  String get tdStoryAsk => 'En parler à Petaly';

  @override
  String get tdMyCycles => 'Mes cycles';

  @override
  String get tdPrevCycle => 'Durée du cycle précédent';

  @override
  String get tdPrevPeriod => 'Durée des règles précédentes';

  @override
  String get tdNormal => 'Normal';

  @override
  String get tdOutside => 'Hors de la plage habituelle';

  @override
  String get tdRangesNote =>
      'Plages habituelles : cycle de 21 à 35 jours, règles de 2 à 7 jours. Information uniquement, pas un diagnostic.';

  @override
  String get tdCyclesEmpty =>
      'Notez deux règles pour voir ici la durée de votre cycle.';

  @override
  String get tdLogPast => 'Noter des règles passées';

  @override
  String tdAskSymptom(String symptom) {
    return '$symptom aujourd’hui ? Demandez à Petaly pourquoi';
  }

  @override
  String tdAskSymptomQ(String symptom) {
    return 'J’ai noté : $symptom aujourd’hui. Pourquoi, et qu’est-ce qui peut aider ?';
  }

  @override
  String tdAskPeriod(int day) {
    return 'Jour $day de vos règles ? Demandez à Petaly ce qui aide';
  }

  @override
  String tdStoryOf(int index, int total) {
    return 'Histoire $index sur $total';
  }

  @override
  String get tdGreetMorning => 'Bonjour';

  @override
  String get tdGreetAfternoon => 'Bon après-midi';

  @override
  String get tdGreetEvening => 'Bonsoir';

  @override
  String tdGreetName(String greeting, String name) {
    return '$greeting, $name';
  }

  @override
  String get tdNoteTitle => 'Le mot de Petaly';

  @override
  String get tdFeelTitle => 'Comment vous sentez-vous aujourd’hui ?';

  @override
  String get tdFeelSaved => 'Enregistré pour aujourd’hui';

  @override
  String get tdAskWhy => 'Demander pourquoi à Petaly';

  @override
  String get tdAskPill => 'Posez votre question à Petaly';

  @override
  String tdCycleDay(int day) {
    return 'Jour $day du cycle';
  }

  @override
  String get tdPhaseTrack => 'Les phases de votre cycle';

  @override
  String get tdPhPeriod => 'Règles';

  @override
  String get tdPhFollicular => 'Folliculaire';

  @override
  String get tdPhOvulation => 'Ovulation';

  @override
  String get tdPhLuteal => 'Lutéale';

  @override
  String get ttcFertileTitle => 'Votre fenêtre fertile est ouverte';

  @override
  String get ttcFertileBody =>
      'Ce sont vos meilleurs jours pour essayer. Les tests d’ovulation peuvent détecter le pic hormonal 24 à 36 heures avant l’ovulation.';

  @override
  String get ttcSoonBody =>
      'Commencez les tests d’ovulation quelques jours avant, à la même heure chaque jour.';

  @override
  String get ttcTestInBody =>
      'Les tests sont les plus fiables à partir du jour où vos règles sont attendues, sauf si elles arrivent avant.';

  @override
  String get ttcTestNow => 'Vous pouvez faire un test de grossesse';

  @override
  String get ttcTestNowBody =>
      'Vos règles sont attendues. La plupart des tests sont fiables dès aujourd’hui, et l’urine du matin donne le résultat le plus net.';

  @override
  String get ttcPositiveTitle => 'Un test de grossesse positif ?';

  @override
  String get ttcPositiveBody =>
      'Félicitations ! Même une ligne pâle signifie en général une grossesse. Prenez rendez-vous pour confirmer et laissez Petaly suivre votre grossesse.';

  @override
  String get ttcSwitch => 'Passer en mode grossesse';

  @override
  String get ttcLogOvu => 'Noter un test d’ovulation';

  @override
  String get ttcLogPreg => 'Noter un test de grossesse';

  @override
  String get ttcStripTitle => 'Lire votre test d’ovulation';

  @override
  String get ttcStripHint =>
      'Faites glisser jusqu’à ce que la ligne de test ressemble à celle de votre bandelette.';

  @override
  String get ttcControl => 'Ligne de contrôle';

  @override
  String get ttcTestLine => 'Ligne de test';

  @override
  String get ttcStripNeg => 'Plus claire que la ligne de contrôle : négatif.';

  @override
  String get ttcStripClose =>
      'Presque aussi foncée : votre pic commence peut-être. Refaites un test plus tard aujourd’hui.';

  @override
  String get ttcStripPos =>
      'Aussi foncée ou plus : positif. L’ovulation est probable dans les 24 à 36 heures.';

  @override
  String get ttcStripDone => 'Terminé';

  @override
  String get ttcReadStrip => 'Lire ma bandelette';

  @override
  String ttcSoonTitle(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Fenêtre fertile dans $days jours',
      one: 'Fenêtre fertile demain',
    );
    return '$_temp0';
  }

  @override
  String ttcTestIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Test de grossesse possible dans $days jours',
      one: 'Test de grossesse possible demain',
    );
    return '$_temp0';
  }

  @override
  String ttcTests(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tests d’ovulation ce cycle',
      one: '1 test d’ovulation ce cycle',
      zero: 'Aucun test d’ovulation ce cycle',
    );
    return '$_temp0';
  }

  @override
  String ttcLhPositive(String date) {
    return 'Positif le $date. L’ovulation suit en général dans les 1 à 2 jours (estimation).';
  }

  @override
  String get wrTitle => 'Votre bilan de la semaine';

  @override
  String get wrLockedBody =>
      'Chaque semaine, Petaly lit vos données et écrit un court bilan personnel : ce qui a changé, ce qui ressort, et un conseil pour la semaine à venir.';

  @override
  String get wrCreate => 'Écrire mon bilan';

  @override
  String get wrWriting => 'Petaly écrit votre bilan…';

  @override
  String get wrNotEnough =>
      'Notez au moins 2 jours cette semaine pour recevoir votre bilan.';

  @override
  String get wrUpdate => 'Mettre à jour le bilan';

  @override
  String get wrNote =>
      'Rédigé par une IA à partir de vos données. Information uniquement, pas un avis médical.';

  @override
  String wrWeekOf(String date) {
    return 'Semaine du $date';
  }

  @override
  String get wgEmpty => 'Ouvrez Petaly pour noter vos règles';

  @override
  String get wgUpdate => 'Ouvrez Petaly pour mettre à jour';

  @override
  String get wgPeriodToday => 'Règles possibles aujourd’hui';

  @override
  String get wgDiscreetToday => 'Prochaine étape : aujourd’hui';

  @override
  String get wgEnergy => 'Organisez-vous selon votre énergie';

  @override
  String get wgName => 'Votre cycle aujourd’hui';

  @override
  String get wgDescription =>
      'Jour du cycle, phase et prochaines règles en un coup d’œil.';

  @override
  String wgDay(int day) {
    return 'Jour $day';
  }

  @override
  String wgPeriodIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Règles dans $days jours',
      one: 'Règles dans 1 jour',
    );
    return '$_temp0';
  }

  @override
  String wgDiscreetIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Prochaine étape dans $days jours',
      one: 'Prochaine étape dans 1 jour',
    );
    return '$_temp0';
  }

  @override
  String wgPeriodDay(int day) {
    return 'Règles · jour $day';
  }

  @override
  String wgLate(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Règles en retard de $days jours',
      one: 'Règles en retard d’1 jour',
    );
    return '$_temp0';
  }
}
