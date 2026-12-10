// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get accTitle => 'Account e backup';

  @override
  String get accRowSignedOut => 'Fai il backup dei tuoi dati';

  @override
  String get accHeroTitle => 'Tieni al sicuro i tuoi dati';

  @override
  String get accHeroBody =>
      'Petaly funziona senza account e i tuoi dati restano su questo telefono. Accedi per tenere un backup privato e ritrovare tutto su un nuovo telefono.';

  @override
  String get accPrivacy =>
      'Solo il tuo account può leggere il backup, e puoi eliminarlo quando vuoi.';

  @override
  String get accApple => 'Continua con Apple';

  @override
  String get accGoogle => 'Continua con Google';

  @override
  String get accOr => 'oppure';

  @override
  String get accEmailHint => 'La tua email';

  @override
  String get accSendLink => 'Inviami un link di accesso';

  @override
  String get accEmailInvalid => 'Inserisci un indirizzo email valido.';

  @override
  String get accSentTitle => 'Controlla la tua email';

  @override
  String get accResend => 'Invia di nuovo';

  @override
  String get accUseOther => 'Usa un’altra email';

  @override
  String get accBackupTitle => 'Backup';

  @override
  String get accNever => 'Nessun backup ancora';

  @override
  String get accSaving => 'Backup in corso…';

  @override
  String get accFailed =>
      'Backup non riuscito. Controlla la connessione e riprova.';

  @override
  String get accAuto => 'Backup automatico';

  @override
  String get accAutoHint => 'Pochi secondi dopo ogni modifica.';

  @override
  String get accBackUpNow => 'Esegui backup ora';

  @override
  String get accRestore => 'Ripristina dal backup';

  @override
  String get accRestoreTitle => 'Ripristinare il backup?';

  @override
  String get accRestoreBody =>
      'I dati su questo telefono saranno sostituiti dal backup del tuo account.';

  @override
  String get accRestoreConfirm => 'Ripristina';

  @override
  String get accSignOut => 'Esci';

  @override
  String get accSignOutHint => 'I tuoi dati restano su questo telefono.';

  @override
  String get accDelete => 'Elimina account';

  @override
  String get accDeleteTitle => 'Eliminare l’account?';

  @override
  String get accDeleteBody =>
      'Così elimini per sempre l’account e il suo backup. I dati su questo telefono restano.';

  @override
  String get accDeleted => 'Il tuo account è stato eliminato.';

  @override
  String get accSignedOutToast =>
      'Disconnessa. I tuoi dati sono ancora su questo telefono.';

  @override
  String get accRestored => 'Il backup è stato ripristinato.';

  @override
  String get accBackedUp => 'Backup completato.';

  @override
  String get accChoiceTitle => 'È stato trovato un backup';

  @override
  String get accUseBackup => 'Usa il backup';

  @override
  String get accKeepPhone => 'Tieni i dati di questo telefono';

  @override
  String get accKeepPhoneHint =>
      'Il backup sarà sostituito dai dati di questo telefono.';

  @override
  String get accErrUnavailable =>
      'Gli account non sono disponibili in questa versione.';

  @override
  String get accErrOffline =>
      'Impossibile connettersi. Controlla internet e riprova.';

  @override
  String get accErrFailed => 'Qualcosa è andato storto. Riprova.';

  @override
  String get accCancel => 'Annulla';

  @override
  String accSentBody(String email) {
    return 'Abbiamo inviato un link di accesso a $email. Aprilo su questo telefono per accedere. Può volerci un minuto.';
  }

  @override
  String accSignedInAs(String name) {
    return 'Accesso come $name';
  }

  @override
  String accLast(String time) {
    return 'Ultimo backup: $time';
  }

  @override
  String accChoiceBody(String date) {
    return 'Il tuo account ha un backup del $date e anche questo telefono ha dei dati. Quali vuoi tenere?';
  }

  @override
  String get advTitle => 'Consigli del giorno';

  @override
  String get advSubtitle =>
      'Letture brevi e chiare sul tuo ciclo e sul tuo corpo.';

  @override
  String get advSearchHint => 'Cerca articoli';

  @override
  String get advClearSearch => 'Cancella ricerca';

  @override
  String get advAll => 'Tutti';

  @override
  String get advSaved => 'Salvati';

  @override
  String get advGettingStarted => 'Per iniziare';

  @override
  String get advSeeAll => 'Vedi tutti';

  @override
  String advSeeAllIn(String section) {
    return 'Vedi tutti in $section';
  }

  @override
  String advFeatured(String category) {
    return 'In evidenza · $category';
  }

  @override
  String advFeaturedLabel(String title) {
    return 'In evidenza: $title';
  }

  @override
  String get advRead => 'Leggi';

  @override
  String advReadingTime(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes min di lettura',
    );
    return '$_temp0';
  }

  @override
  String advReadingTimeLong(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minuti di lettura',
      one: '1 minuto di lettura',
    );
    return '$_temp0';
  }

  @override
  String advArticleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count articoli',
      one: '1 articolo',
    );
    return '$_temp0';
  }

  @override
  String advNoMatchTitle(String query) {
    return 'Nessun articolo corrisponde a «$query».';
  }

  @override
  String get advNoMatchHint =>
      'Prova un\'altra parola, come crampi, sonno o ovulazione.';

  @override
  String get advSavedEmptyTitle => 'Ancora niente di salvato.';

  @override
  String get advSavedEmptyHint =>
      'Tocca il segnalibro in alto in un articolo per tenerlo qui per dopo.';

  @override
  String get advSaveArticle => 'Salva articolo';

  @override
  String get advRemoveSaved => 'Rimuovi dai salvati';

  @override
  String get advDoctorTitle => 'Quando rivolgersi a un medico';

  @override
  String get advSources => 'Fonti';

  @override
  String get advEducationNote =>
      'Solo a scopo informativo, non è un consiglio medico. Se qualcosa ti preoccupa, parlane con un medico o un\'infermiera.';

  @override
  String get advKeepReading => 'Continua a leggere';

  @override
  String get advCatCycle => 'Il tuo ciclo';

  @override
  String get advCatPeriods => 'Mestruazioni';

  @override
  String get advCatSymptoms => 'Sintomi e corpo';

  @override
  String get advCatFertility => 'Fertilità e concepimento';

  @override
  String get advCatPregnancy => 'Gravidanza: le basi';

  @override
  String get advCatMind => 'Mente e umore';

  @override
  String get advCatNutrition => 'Alimentazione e movimento';

  @override
  String get advCatApp => 'Usare Petaly';

  @override
  String get askTitle => 'Chiedi a Petaly';

  @override
  String get askIntro =>
      'Perché ti senti così oggi? Risposte basate sui tuoi dati.';

  @override
  String get askEducation => 'Solo informazione, non un consiglio medico.';

  @override
  String get askSuggestToday => 'Perché mi sento così oggi?';

  @override
  String get askSuggestTired => 'Perché sono così stanca?';

  @override
  String get askSuggestNormal => 'Cosa è normale durante il mio ciclo?';

  @override
  String get askSuggestCravings => 'Perché ho voglie prima del ciclo?';

  @override
  String get askHint => 'Chiedi del tuo corpo o del tuo ciclo…';

  @override
  String get askSend => 'Invia';

  @override
  String get askThinking =>
      'Petaly sta pensando… può volerci fino a un minuto.';

  @override
  String get askConsentTitle => 'Prima della tua prima domanda';

  @override
  String get askConsentBody =>
      'Per rispondere, Petaly invia la tua domanda e un riepilogo dei tuoi dati (giorno e fase del ciclo, durata dei cicli e ciò che hai registrato negli ultimi 7 giorni, come flusso, sintomi, umore e abitudini) a un servizio di IA gestito da Google. Mai il tuo nome, le tue note, i rapporti o il peso. Petaly non salva nulla. Le risposte sono solo informative, non un consiglio medico.';

  @override
  String get askConsentAgree => 'Accetto';

  @override
  String get askConsentNotNow => 'Non ora';

  @override
  String get askLimit => 'Hai usato le domande gratuite di oggi. Torna domani.';

  @override
  String get askErrNotConfigured =>
      'L’assistente non è ancora pronto. Riprova più tardi.';

  @override
  String get askErrBusy =>
      'Ci sono molte domande in questo momento. Riprova tra un minuto.';

  @override
  String get askErrOffline =>
      'Impossibile raggiungere l’assistente. Controlla la connessione.';

  @override
  String get askErrFailed => 'Qualcosa è andato storto. Riprova.';

  @override
  String get askNewChat => 'Nuova conversazione';

  @override
  String get askNotSaved => 'Questa conversazione non viene salvata.';

  @override
  String askLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ti restano $count domande gratuite oggi',
      one: 'Ti resta 1 domanda gratuita oggi',
    );
    return '$_temp0';
  }

  @override
  String get bdEnergy => 'Energia';

  @override
  String get bdSleep => 'Sonno';

  @override
  String get bdMood => 'Umore';

  @override
  String get bdFromLog => 'Dal tuo diario';

  @override
  String get bdEnergyV0 => 'Più bassa';

  @override
  String get bdEnergyV1 => 'In crescita';

  @override
  String get bdEnergyV2 => 'Al massimo';

  @override
  String get bdEnergyV3 => 'Più tranquilla';

  @override
  String get bdSleepV0 => 'Serve riposo';

  @override
  String get bdSleepV1 => 'Riposante';

  @override
  String get bdSleepV2 => 'Di solito stabile';

  @override
  String get bdSleepV3 => 'Più leggero';

  @override
  String get bdMoodV0 => 'Più raccolta';

  @override
  String get bdMoodV1 => 'Più luminoso';

  @override
  String get bdMoodV2 => 'Socievole';

  @override
  String get bdMoodV3 => 'Più sensibile';

  @override
  String get bdEnergyB0 =>
      'Durante le mestruazioni gli ormoni sono al minimo e molte persone si sentono più lente. Muoversi con dolcezza e mangiare cibi ricchi di ferro può aiutare.';

  @override
  String get bdEnergyB1 =>
      'Dopo le mestruazioni l\'estrogeno risale. Molte persone hanno più energia e concentrazione: un buon momento per iniziare cose nuove.';

  @override
  String get bdEnergyB2 =>
      'Intorno all\'ovulazione l\'estrogeno raggiunge il picco. Molte persone si sentono al massimo dell\'energia e più socievoli.';

  @override
  String get bdEnergyB3 =>
      'Dopo l\'ovulazione sale il progesterone. L\'energia spesso cala un po\', soprattutto negli ultimi giorni prima delle mestruazioni.';

  @override
  String get bdSleepB0 =>
      'Crampi e cambi ormonali possono disturbare il sonno durante le mestruazioni. Andare a letto prima e un po\' di calore possono aiutare.';

  @override
  String get bdSleepB1 =>
      'In questa fase molte persone dormono bene. Un orario regolare aiuta a fare il pieno di riposo.';

  @override
  String get bdSleepB2 =>
      'Intorno all\'ovulazione il sonno è spesso stabile. La luce del mattino aiuta a mantenere il ritmo.';

  @override
  String get bdSleepB3 =>
      'Il progesterone scalda un po\' il corpo, quindi prima delle mestruazioni il sonno può essere più leggero. Una stanza più fresca può aiutare.';

  @override
  String get bdMoodB0 =>
      'Durante le mestruazioni molte persone cercano più calma. È un buon momento per rallentare e ascoltarsi.';

  @override
  String get bdMoodB1 =>
      'L\'estrogeno in aumento spesso migliora umore e motivazione. Nota cosa ti viene facile questa settimana.';

  @override
  String get bdMoodB2 =>
      'Intorno all\'ovulazione molte persone si sentono più sicure e socievoli.';

  @override
  String get bdMoodB3 =>
      'I cambi ormonali possono rendere le emozioni più forti prima delle mestruazioni. È comune e passa.';

  @override
  String get bdAskEnergy => 'Perché oggi la mia energia è così?';

  @override
  String get bdAskSleep => 'Perché il mio sonno cambia durante il ciclo?';

  @override
  String get bdAskMood => 'Perché il mio umore cambia durante il ciclo?';

  @override
  String get cvPredicted => 'Previste';

  @override
  String get cvFertile => 'Fertile';

  @override
  String get cvMayStart => 'Possibile inizio';

  @override
  String get cvEstimates =>
      'I giorni previsti, la finestra fertile e l\'ovulazione sono stime.';

  @override
  String get appName => 'Petaly';

  @override
  String get commonContinue => 'Continua';

  @override
  String get commonDone => 'Fatto';

  @override
  String get commonCancel => 'Annulla';

  @override
  String get commonSave => 'Salva';

  @override
  String get commonBack => 'Indietro';

  @override
  String get commonClose => 'Chiudi';

  @override
  String get commonSkipForNow => 'Salta per ora';

  @override
  String get commonGotIt => 'Capito';

  @override
  String get commonTryAgain => 'Riprova.';

  @override
  String get commonToday => 'Oggi';

  @override
  String get settingsLanguage => 'Lingua';

  @override
  String get settingsLanguageSystem => 'Lingua del telefono';

  @override
  String get settingsLanguageSheetTitle => 'Scegli la tua lingua';

  @override
  String settingsLanguageSystemHint(String language) {
    return 'Segue il telefono: $language';
  }

  @override
  String get logPrevDay => 'Giorno precedente';

  @override
  String get logNextDay => 'Giorno successivo';

  @override
  String logCycleDay(int day) {
    return 'Giorno $day del ciclo';
  }

  @override
  String get logSearchHint => 'Cerca sintomi, umore, test…';

  @override
  String get logSearchClear => 'Cancella ricerca';

  @override
  String logNoMatch(String query) {
    return 'Nessun risultato per «$query». Prova un’altra parola.';
  }

  @override
  String get logCategories => 'Categorie';

  @override
  String get logEdit => 'Modifica';

  @override
  String get logEditCategories => 'Modifica categorie';

  @override
  String get logSaveDay => 'Salva la giornata';

  @override
  String get logSavedToday => 'Salvato per oggi.';

  @override
  String logSavedOn(String date) {
    return 'Salvato: $date.';
  }

  @override
  String get logSaveDayError => 'Impossibile salvare questa giornata. Riprova.';

  @override
  String get logSaveStorageError =>
      'Impossibile salvare. Forse il telefono ha poco spazio. Libera un po’ di spazio e riprova.';

  @override
  String get logCatPeriod => 'Mestruazioni';

  @override
  String get logCatMood => 'Umore';

  @override
  String get logCatSymptoms => 'Sintomi';

  @override
  String get logCatDischarge => 'Perdite vaginali';

  @override
  String get logCatSex => 'Sesso e desiderio';

  @override
  String get logCatActivity => 'Attività fisica';

  @override
  String get logCatTests => 'Test';

  @override
  String get logCatPills => 'Pillole';

  @override
  String get logCatWater => 'Acqua';

  @override
  String get logCatWeight => 'Peso';

  @override
  String get logCatTemperature => 'Temperatura basale';

  @override
  String get logCatNotes => 'Note';

  @override
  String get logKwPeriod => 'flusso inizio sanguinamento ciclo';

  @override
  String get logKwWater => 'bere bicchieri';

  @override
  String get logKwWeight => 'kg lb';

  @override
  String get logKwTemperature => 'temperatura corporea';

  @override
  String get logKwTests => 'ovulazione gravidanza test';

  @override
  String get logKwPills => 'aggiungi pillola anticoncezionale';

  @override
  String get logPeriodStarted => 'Mestruazioni iniziate in questo giorno';

  @override
  String get logOvulationTest => 'Risultato del test di ovulazione';

  @override
  String get logPregnancyTest => 'Risultato del test di gravidanza';

  @override
  String get logWaterServing => '1 bicchiere = 250 ml';

  @override
  String get logWaterLess => 'Un bicchiere in meno';

  @override
  String get logWaterMore => 'Un bicchiere in più';

  @override
  String logWaterGoal(int goal) {
    String _temp0 = intl.Intl.pluralLogic(
      goal,
      locale: localeName,
      other: '/ $goal bicchieri',
      one: '/ 1 bicchiere',
    );
    return '$_temp0';
  }

  @override
  String logWaterValue(int count, int goal) {
    String _temp0 = intl.Intl.pluralLogic(
      goal,
      locale: localeName,
      other: '$count su $goal bicchieri',
      one: '$count su 1 bicchiere',
    );
    return '$_temp0';
  }

  @override
  String get logWeightPrompt => 'Registra il tuo peso';

  @override
  String get logWeightPicker => 'Il tuo peso';

  @override
  String get logTempPrompt => 'Registra la tua temperatura';

  @override
  String get logClearWeight => 'Cancella il peso';

  @override
  String get logEditWeight => 'Modifica il peso';

  @override
  String get logClearTemp => 'Cancella la temperatura basale';

  @override
  String get logEditTemp => 'Modifica la temperatura basale';

  @override
  String get logUnitKg => 'kg';

  @override
  String get logUnitLb => 'lb';

  @override
  String get logBirthControl => 'Pillola anticoncezionale';

  @override
  String get logOtherPills => 'Altre pillole';

  @override
  String get logAddPill => 'Aggiungi pillola';

  @override
  String get logEditPills => 'Modifica pillole';

  @override
  String get logNotesHintToday => 'Qualcos’altro su oggi?';

  @override
  String get logNotesHintDay => 'Qualcos’altro su questo giorno?';

  @override
  String get logLayoutHint =>
      'Trascina per riordinare. Disattiva ciò che non registri.';

  @override
  String logReorder(String category) {
    return 'Sposta $category';
  }

  @override
  String get logAlwaysOn => 'Sempre attivo';

  @override
  String logShowCategory(String category) {
    return 'Mostra $category';
  }

  @override
  String get logResetDefault => 'Ripristina l’ordine';

  @override
  String get logPillsHint =>
      'Vitamine, ferro, antidolorifici… Aggiungi quelli che prendi, poi spuntali nel diario.';

  @override
  String get logPillName => 'Nome della pillola';

  @override
  String get logPillDuplicate => 'Questa pillola è già nella tua lista.';

  @override
  String get logNoPills => 'Ancora nessuna pillola.';

  @override
  String logRemovePill(String pill) {
    return 'Rimuovi $pill';
  }

  @override
  String get remPatterns => 'Avviso sintomi';

  @override
  String get remPatternsHint =>
      'Il mattino in cui un sintomo frequente potrebbe tornare (dai tuoi schemi).';

  @override
  String get notifPatternBody =>
      'Lo registri spesso in questo momento del ciclo. Prevedi qualcosa di dolce per te oggi.';

  @override
  String get ciGood => '😊 Bene';

  @override
  String get ciOkay => '😐 Così così';

  @override
  String get ciLow => '😔 Giù';

  @override
  String notifPatternTitle(String symptom) {
    return '$symptom: potrebbe tornare oggi';
  }

  @override
  String get hlRowHint => 'Sonno, passi e peso';

  @override
  String get hlIntro =>
      'Collegati per vedere sonno e passi accanto al tuo ciclo e aggiungere il peso ai tuoi dati in automatico. Petaly legge soltanto questi dati. Restano sul telefono, a meno che tu non attivi il backup del tuo account.';

  @override
  String get hlConnect => 'Collega';

  @override
  String get hlConnected => 'Collegato';

  @override
  String get hlDisconnect => 'Scollega';

  @override
  String get hlRevokeNote =>
      'Per togliere del tutto l’accesso, apri le impostazioni Salute del telefono.';

  @override
  String get hlDenied =>
      'L’accesso non è stato concesso. Puoi consentirlo nelle impostazioni Salute del telefono.';

  @override
  String get hlUnavailable =>
      'I dati di salute non sono disponibili su questo telefono. Su Android, installa Health Connect.';

  @override
  String get hlCardTitle => 'Dai tuoi dati di salute';

  @override
  String get hlNoData => 'Ancora nessun dato di sonno o passi oggi.';

  @override
  String hlSleep(int hours, int minutes) {
    return '$hours h $minutes min di sonno';
  }

  @override
  String hlSteps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count passi',
      one: '1 passo',
    );
    return '$_temp0';
  }

  @override
  String hlWeightsAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pesi aggiunti ai tuoi dati',
      one: '1 peso aggiunto ai tuoi dati',
    );
    return '$_temp0';
  }

  @override
  String get ins2AvgCycle => 'Durata media del ciclo';

  @override
  String get ins2AvgPeriod => 'Durata media delle mestruazioni';

  @override
  String get ins2Variation => 'Variazione della durata del ciclo';

  @override
  String get ins2Regular => 'Regolare';

  @override
  String get ins2Irregular => 'Irregolare';

  @override
  String get ins2NeedMore => 'Servono 3 cicli';

  @override
  String get ins2InfoCycle =>
      'Un ciclo va dal primo giorno delle mestruazioni al giorno prima delle successive. Negli adulti è normale tra 21 e 35 giorni, con piccole variazioni da un mese all’altro.';

  @override
  String get ins2InfoPeriod =>
      'Il sanguinamento dura di solito da 2 a 7 giorni. Mestruazioni più lunghe di 7 giorni o molto abbondanti vanno segnalate a un medico.';

  @override
  String get ins2InfoVariation =>
      'La differenza tra il tuo ciclo recente più lungo e quello più corto. Fino a 7 giorni è considerato regolare. Stress, viaggi, malattie o cambi di peso possono farlo variare.';

  @override
  String get ins2GotIt => 'Ho capito';

  @override
  String get ins2Trends => 'Andamento dei cicli';

  @override
  String get ins2TrendEmpty =>
      'Registra 2 cicli per vedere come cambia la durata del ciclo.';

  @override
  String get ins2Band => 'Intervallo abituale (21–35 giorni)';

  @override
  String get ins2LegOvulation => 'Ovulazione';

  @override
  String get ins2Last3 => 'Ultimi 3';

  @override
  String get ins2All => 'Tutti';

  @override
  String get ins2History => 'Storico dei cicli';

  @override
  String get ins2Report => 'Report per il medico';

  @override
  String get ins2ReportBody =>
      'Un riepilogo chiaro di cicli e sintomi da condividere alla prossima visita.';

  @override
  String get ins2ReportCta => 'Crea report';

  @override
  String get ins2AskTitle => 'Domande sul tuo ciclo?';

  @override
  String get ins2AskBody => 'Petaly spiega i tuoi dati con parole semplici.';

  @override
  String get repPreview => 'Anteprima del report';

  @override
  String get repShare => 'Condividi PDF';

  @override
  String get repTitle => 'Report del ciclo';

  @override
  String get repSummary => 'Riepilogo';

  @override
  String get repCycles => 'Cicli';

  @override
  String get repColStart => 'Inizio';

  @override
  String get repColCycle => 'Ciclo';

  @override
  String get repColPeriod => 'Mestruazioni';

  @override
  String get repInProgress => 'in corso';

  @override
  String get repSymptoms => 'Sintomi più registrati';

  @override
  String get repMoods => 'Umori più registrati';

  @override
  String get repNone => 'Ancora nulla registrato.';

  @override
  String get repDisclaimer =>
      'Creato con Petaly dai dati registrati dall’utente. Le previsioni sono stime. Questo report non è una diagnosi.';

  @override
  String get repNoData => 'Registra almeno un ciclo per creare un report.';

  @override
  String get repError => 'Impossibile creare il report. Riprova.';

  @override
  String ins2Based(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Basato su $count cicli registrati',
      one: 'Basato su 1 ciclo registrato',
      zero: 'Registra le mestruazioni per vedere le analisi',
    );
    return '$_temp0';
  }

  @override
  String ins2VarDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days giorni',
      one: '1 giorno',
      zero: 'Nessuna variazione',
    );
    return '$_temp0';
  }

  @override
  String ins2TrendAllIn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'I tuoi ultimi $count cicli completi erano nell’intervallo abituale.',
      one: 'Il tuo ultimo ciclo completo era nell’intervallo abituale.',
    );
    return '$_temp0';
  }

  @override
  String ins2TrendSomeOut(int out, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      out,
      locale: localeName,
      other:
          '$out dei tuoi ultimi $total cicli erano fuori dall’intervallo abituale. Se si ripete, parlane con un medico.',
      one:
          '1 dei tuoi ultimi $total cicli era fuori dall’intervallo abituale. Può succedere; se si ripete, parlane con un medico.',
    );
    return '$_temp0';
  }

  @override
  String repCoverage(String from, String to) {
    return 'Periodo: $from – $to';
  }

  @override
  String repCreated(String date) {
    return 'Creato il $date';
  }

  @override
  String repFor(String name) {
    return 'Per $name';
  }

  @override
  String repTimesDays(int count, int from, int to) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count volte · giorni $from–$to del ciclo',
      one: '1 volta · giorno $from del ciclo',
    );
    return '$_temp0';
  }

  @override
  String get insCycleSetting => 'Durata del ciclo (impostazione)';

  @override
  String get iv3Typical => 'Il tuo ciclo tipico';

  @override
  String get iv3Cycle => 'Ciclo';

  @override
  String get iv3Period => 'Ciclo mestruale';

  @override
  String get iv3Variation => 'Variazione';

  @override
  String get iv3Glance => 'Il tuo ciclo in breve';

  @override
  String get iv3GlanceNote =>
      'In base al tuo ciclo medio. Giorni fertili e ovulazione sono stime.';

  @override
  String get iv3ByPhase => 'Come ti senti durante il ciclo';

  @override
  String get iv3ByPhaseSub =>
      'L\'umore e il sintomo che registri di più in ogni fase, dai tuoi dati.';

  @override
  String get iv3ByPhaseEmpty =>
      'Registra umore o sintomi per qualche giorno in ogni fase per vedere qui il tuo andamento.';

  @override
  String get iv3NothingYet => 'Ancora nessun dato';

  @override
  String get iv3AskPattern => 'Chiedi a Petaly del mio andamento';

  @override
  String get iv3AskPatternQ =>
      'Perché mi sento diversa in ogni fase del ciclo?';

  @override
  String get iv3MostLogged => 'I più registrati';

  @override
  String get iv3Symptoms => 'Sintomi';

  @override
  String get iv3Moods => 'Umori';

  @override
  String get iv3More => 'Vai oltre';

  @override
  String get iv3TodayPin => 'Oggi';

  @override
  String iv3DaysUnit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'giorni',
      one: 'giorno',
    );
    return '$_temp0';
  }

  @override
  String get iv4Unlock => 'Vedi con Premium';

  @override
  String get iv4MoodTitle => 'Il tuo umore nel tempo';

  @override
  String get iv4Last30 => 'Ultimi 30 giorni';

  @override
  String get iv4MoodEmpty =>
      'Registra il tuo umore per qualche giorno per vedere qui la tua curva.';

  @override
  String get iv4FeelTitle => 'Quando compare ciò che senti';

  @override
  String get iv4FeelSub =>
      'Quante volte hai registrato ciascuno in ogni giorno del ciclo.';

  @override
  String get iv4Often => 'Spesso';

  @override
  String get iv4Rarely => 'Raramente';

  @override
  String get iv4FeelEmpty =>
      'Registra umore o sintomi per un ciclo per vedere questo grafico.';

  @override
  String get iv4TimeTitle => 'I tuoi sintomi, ciclo per ciclo';

  @override
  String get iv4TimeSub =>
      'Ogni segno è un giorno in cui l\'hai registrato, negli ultimi cicli.';

  @override
  String get iv4TimeEmpty =>
      'Registra i sintomi per un ciclo per vedere questo grafico.';

  @override
  String get iv4CycleDay => 'Giorno del ciclo';

  @override
  String get iv4Now => 'Ora';

  @override
  String iv4Logs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count volte',
      one: '1 volta',
    );
    return '$_temp0';
  }

  @override
  String get lblMoodCalm => 'Calma';

  @override
  String get lblMoodHappy => 'Felice';

  @override
  String get lblMoodEnergetic => 'Piena di energia';

  @override
  String get lblMoodLow => 'Giù di morale';

  @override
  String get lblMoodIrritable => 'Irritabile';

  @override
  String get lblMoodAnxious => 'Ansiosa';

  @override
  String get lblMoodSensitive => 'Sensibile';

  @override
  String get lblMoodSwings => 'Sbalzi d’umore';

  @override
  String get lblSymNone => 'Tutto bene';

  @override
  String get lblSymCramps => 'Crampi';

  @override
  String get lblSymHeadache => 'Mal di testa';

  @override
  String get lblSymBloating => 'Gonfiore';

  @override
  String get lblSymFatigue => 'Stanchezza';

  @override
  String get lblSymAcne => 'Acne';

  @override
  String get lblSymBackPain => 'Mal di schiena';

  @override
  String get lblSymNausea => 'Nausea';

  @override
  String get lblSymCravings => 'Voglie';

  @override
  String get lblSymTenderBreasts => 'Seno dolorante';

  @override
  String get lblSymAbdominalPain => 'Dolore addominale';

  @override
  String get lblSymInsomnia => 'Insonnia';

  @override
  String get lblSymDizziness => 'Vertigini';

  @override
  String get lblSymDiarrhea => 'Diarrea';

  @override
  String get lblSymConstipation => 'Stitichezza';

  @override
  String get lblSymJointPain => 'Dolori articolari';

  @override
  String get lblFlowNone => 'Nessuno';

  @override
  String get lblFlowLight => 'Leggero';

  @override
  String get lblFlowMedium => 'Medio';

  @override
  String get lblFlowHeavy => 'Abbondante';

  @override
  String get lblDisNone => 'Nessuna perdita';

  @override
  String get lblDisCreamy => 'Cremose';

  @override
  String get lblDisWatery => 'Acquose';

  @override
  String get lblDisSticky => 'Appiccicose';

  @override
  String get lblDisEggWhite => 'Albume d’uovo';

  @override
  String get lblDisSpotting => 'Spotting';

  @override
  String get lblDisUnusual => 'Insolite';

  @override
  String get lblSexNone => 'Nessun rapporto';

  @override
  String get lblSexProtected => 'Rapporto protetto';

  @override
  String get lblSexUnprotected => 'Rapporto non protetto';

  @override
  String get lblSexMasturbation => 'Masturbazione';

  @override
  String get lblSexHighDrive => 'Libido alta';

  @override
  String get lblSexNeutralDrive => 'Libido nella norma';

  @override
  String get lblSexLowDrive => 'Libido bassa';

  @override
  String get lblActNone => 'Nessuno sport';

  @override
  String get lblActWalking => 'Camminata';

  @override
  String get lblActYoga => 'Yoga';

  @override
  String get lblActGym => 'Palestra';

  @override
  String get lblActRunning => 'Corsa';

  @override
  String get lblActCycling => 'Ciclismo';

  @override
  String get lblActSwimming => 'Nuoto';

  @override
  String get lblActDancing => 'Danza';

  @override
  String get lblActTeamSports => 'Sport di squadra';

  @override
  String get lblPillOnTime => 'Presa in orario';

  @override
  String get lblPillLate => 'Presa in ritardo';

  @override
  String get lblPillMissed => 'Dimenticata';

  @override
  String get lblTestPositive => 'Positivo';

  @override
  String get lblTestNegative => 'Negativo';

  @override
  String get lblTestUnclear => 'Non chiaro';

  @override
  String get lblTestFaintLine => 'Linea debole';

  @override
  String get lblGoalTrack => 'Seguire il mio ciclo';

  @override
  String get lblGoalBody => 'Capire la mia energia';

  @override
  String get lblGoalTrying => 'Cerco una gravidanza';

  @override
  String get lblGoalPregnancy => 'Seguire la mia gravidanza';

  @override
  String get lblHealthTrack => 'Seguire il mio ciclo';

  @override
  String get lblHealthSymptoms => 'Capire i miei sintomi';

  @override
  String get lblHealthLearn => 'Conoscere la mia salute';

  @override
  String get lblHealthPregnancy => 'Pianificare una gravidanza';

  @override
  String get lblFocusCycle => 'Monitoraggio del ciclo';

  @override
  String get lblFocusSymptoms => 'Analisi dei sintomi';

  @override
  String get lblFocusPregnancy => 'La mia gravidanza';

  @override
  String get lblPatternRegular => 'Regolare';

  @override
  String get lblPatternIrregular => 'Irregolare';

  @override
  String get lblPatternNone => 'Niente ciclo al momento';

  @override
  String get logCatOther => 'Altro';

  @override
  String get lblOthStress => 'Stress';

  @override
  String get lblOthTravel => 'Viaggio';

  @override
  String get lblOthMeditation => 'Meditazione';

  @override
  String get lblOthJournaling => 'Diario';

  @override
  String get lblOthPelvic => 'Esercizi del pavimento pelvico';

  @override
  String get lblOthBreathing => 'Esercizi di respirazione';

  @override
  String get lblOthIllness => 'Malattia o infortunio';

  @override
  String get lblOthAlcohol => 'Alcol';

  @override
  String get lblOthPoorSleep => 'Dormito male';

  @override
  String get logKwOther => 'abitudini stile di vita';

  @override
  String get logViewChart => 'Vedi grafico';

  @override
  String get chartLast90 => 'Ultimi 90 giorni';

  @override
  String get chartEmpty => 'Registra almeno 2 giorni per vedere il grafico.';

  @override
  String get chartTempNote =>
      'Dopo l’ovulazione la temperatura spesso sale di circa 0,2–0,5 °C e resta alta fino al ciclo successivo. Misurala ogni mattina alla stessa ora, prima di alzarti. Non è un metodo contraccettivo.';

  @override
  String get chartWeightNote =>
      'Il peso può aumentare un po’ prima e durante il ciclo, soprattutto per i liquidi. Guarda l’andamento, non un singolo giorno.';

  @override
  String get chartPeriodBand => 'Giorni di ciclo';

  @override
  String get patTitle => 'Schemi dei miei sintomi';

  @override
  String get patCurrent => 'In corso';

  @override
  String get patLegPeriod => 'Ciclo';

  @override
  String get patLegFertile => 'Giorni fertili';

  @override
  String get patLegLogged => 'Registrato';

  @override
  String get patAsk => 'Chiedi a Petaly';

  @override
  String get patEmptyTitle => 'Registra i sintomi per:';

  @override
  String get patEmpty1 => 'Vederli nei tuoi cicli';

  @override
  String get patEmpty2 => 'Capire quando ritornano';

  @override
  String get patEmpty3 => 'Capirli con Petaly';

  @override
  String patPeriod(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other:
          'Registrato durante il ciclo in $count dei tuoi ultimi $total cicli.',
    );
    return '$_temp0';
  }

  @override
  String patAfter(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other:
          'Registrato nei giorni dopo il ciclo in $count dei tuoi ultimi $total cicli.',
    );
    return '$_temp0';
  }

  @override
  String patFertile(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other:
          'Registrato intorno alla finestra fertile in $count dei tuoi ultimi $total cicli.',
    );
    return '$_temp0';
  }

  @override
  String patBefore(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other:
          'Registrato tra la finestra fertile e il ciclo successivo in $count dei tuoi ultimi $total cicli.',
    );
    return '$_temp0';
  }

  @override
  String patNotYet(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Registrato $count volte finora. Registralo in 2 cicli per vedere uno schema.',
      one: 'Registrato 1 volta finora. Registralo in 2 cicli per vedere uno schema.',
    );
    return '$_temp0';
  }

  @override
  String patQuestion(String symptom) {
    return 'Registro spesso «$symptom» nello stesso momento del ciclo. Perché, e cosa può aiutare?';
  }

  @override
  String patPage(int index, int total) {
    return '$index di $total';
  }

  @override
  String get msgFromLuma => 'Da Petaly';

  @override
  String get msgEmpty =>
      'Petaly ti scriverà qui durante il ciclo e quando registri dei sintomi.';

  @override
  String get msgToday => 'Oggi';

  @override
  String get msgYesterday => 'Ieri';

  @override
  String get msgUnread => 'Non letto';

  @override
  String get msgThPeriod => 'È arrivato il ciclo';

  @override
  String get msgThFollicular => 'Torna l’energia';

  @override
  String get msgThFertile => 'È la tua finestra fertile';

  @override
  String get msgThOvulation => 'È il momento dell’ovulazione';

  @override
  String get msgThLuteal => 'La tua fase luteale';

  @override
  String get msgSymAsk => 'Quanto è forte oggi?';

  @override
  String get msgMild => 'Lieve';

  @override
  String get msgStrong => 'Forte';

  @override
  String get msgSevere => 'Molto forte';

  @override
  String get msgRespMild => 'Bene che sia lieve. Ecco cosa aiuta spesso:';

  @override
  String get msgRespStrong =>
      'Mi dispiace che oggi sia forte. Riposa se puoi. Il farmacista può consigliarti un antidolorifico adatto. Anche questo aiuta spesso:';

  @override
  String get msgRespSevere =>
      'Se è molto forte, improvviso o diverso dal solito, contatta un medico. Chiedi aiuto urgente in caso di dolore forte con febbre, svenimento o sanguinamento molto abbondante.';

  @override
  String get msgSymPreview =>
      'Un breve controllo e qualche idea che può aiutare.';

  @override
  String get msgAskMore => 'Chiedi altro a Petaly';

  @override
  String get msgThanks => 'Grazie';

  @override
  String get msgTyping => 'Petaly sta scrivendo…';

  @override
  String get msgTipCramps =>
      'Calore sul basso ventre, stretching leggero o una breve passeggiata possono alleviare i crampi.';

  @override
  String get msgTipHeadache =>
      'Bevi acqua, riposa in una stanza tranquilla e poco illuminata e mantieni pasti e sonno regolari.';

  @override
  String get msgTipBloating =>
      'Meno sale, pasti piccoli, tanta acqua e una passeggiata leggera spesso aiutano contro il gonfiore.';

  @override
  String get msgTipFatigue =>
      'Vai a letto un po’ prima, mangia cibi ricchi di ferro come lenticchie o spinaci e prendi luce naturale.';

  @override
  String get msgTipAcne =>
      'Lava la pelle delicatamente due volte al giorno, non toccare i brufoli e scegli prodotti non comedogenici.';

  @override
  String get msgTipBackPain =>
      'Calore, stretching leggero e cambiare spesso posizione possono alleviare il mal di schiena.';

  @override
  String get msgTipNausea =>
      'Pasti piccoli e frequenti, zenzero e aria fresca possono aiutare. Chiedi aiuto medico se non trattieni i liquidi.';

  @override
  String get msgTipCravings =>
      'Pasti regolari con proteine e fibre mantengono l’energia più stabile; anche un piccolo sfizio va bene.';

  @override
  String msgSymTitle(String symptom) {
    return '$symptom: un breve controllo';
  }

  @override
  String msgSymIntro(String symptom) {
    return 'Ciao! Hai registrato: $symptom. Vediamolo insieme.';
  }

  @override
  String get ncTitle => 'Notifiche';

  @override
  String get ncNew => 'Nuove';

  @override
  String get ncEarlier => 'Precedenti';

  @override
  String get ncUpcoming => 'In arrivo';

  @override
  String get ncEmpty => 'Sei aggiornata.';

  @override
  String get ncReminderSettings => 'Impostazioni promemoria';

  @override
  String get ncNoUpcoming =>
      'Attiva i promemoria per pianificare check-in e avvisi del ciclo.';

  @override
  String ncNextPeriod(String date) {
    return 'Prossimo ciclo (stima): $date';
  }

  @override
  String ncNextFertile(String date) {
    return 'Finestra fertile dal $date (stima)';
  }

  @override
  String ncDailyAt(String time) {
    return 'Promemoria giornaliero alle $time';
  }

  @override
  String ncPillAt(String time) {
    return 'Promemoria pillola alle $time';
  }

  @override
  String ncBellNew(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Notifiche, $count nuove',
      one: 'Notifiche, 1 nuova',
      zero: 'Notifiche',
    );
    return '$_temp0';
  }

  @override
  String get onbGetStarted => 'Inizia';

  @override
  String get onbIAgree => 'Accetto';

  @override
  String get onbGoToDashboard => 'Vai alla mia pagina';

  @override
  String get onbSkipDontRemember => 'Non ricordo';

  @override
  String get onbSkipNotSure => 'Non sono sicura';

  @override
  String get onbSkipFeelGood => 'Oggi sto bene';

  @override
  String get onbSaveError =>
      'Non è stato possibile salvare le tue risposte. Riprova.';

  @override
  String get onbWelcomeTagline => 'Conosci il tuo corpo.\nAma il tuo percorso.';

  @override
  String get onbWelcomeSubtitle =>
      'Segui il tuo ciclo, capisci\nla tua salute e sentiti al meglio.';

  @override
  String get onbPrivacyTitle => 'Il tuo corpo.\nI tuoi dati.';

  @override
  String get onbPrivacySubtitle => 'Petaly è privata fin dalla progettazione.';

  @override
  String get onbPrivacyFactPhone =>
      'I tuoi dati restano salvati su questo telefono.';

  @override
  String get onbPrivacyFactShare =>
      'Non condividiamo nulla, a meno che tu non chieda all’assistente, e prima te lo chiediamo.';

  @override
  String get onbPrivacyFactDelete =>
      'Cancella tutto quando vuoi nelle Impostazioni.';

  @override
  String get onbPrivacyData =>
      'Accetto che Petaly tratti i miei dati sulla salute (mestruazioni, sintomi e note) per far funzionare l’app per me.';

  @override
  String get onbPrivacyEstimates =>
      'Capisco che le previsioni sono stime, non consigli medici né un metodo contraccettivo.';

  @override
  String get onbAcceptAll => 'Accetta tutto';

  @override
  String get onbNameTitle => 'Come vuoi\nche ti chiamiamo?';

  @override
  String get onbNameSubtitle => 'Facoltativo. Il tuo nome resta nell’app.';

  @override
  String get onbNameHint => 'Nome o soprannome';

  @override
  String onbGreet(String name) {
    return 'Piacere di conoscerti,\n$name!';
  }

  @override
  String get onbFocusTitle => 'Su cosa vuoi\nconcentrarti?';

  @override
  String get onbFocusSubtitle => 'Puoi sempre cambiarlo in seguito.';

  @override
  String get onbFocusCycle => 'Il mio\nciclo';

  @override
  String get onbFocusSymptoms => 'I miei\nsintomi';

  @override
  String get onbFocusPregnancy => 'La mia\ngravidanza';

  @override
  String get onbGoalsTitle => 'Quali sono i tuoi\nobiettivi di salute?';

  @override
  String get onbGoalsSubtitle => 'Scegli ciò che conta per te.';

  @override
  String get onbGoalTrack => 'Seguire\nil mio ciclo';

  @override
  String get onbGoalSymptoms => 'Capire\ni miei sintomi';

  @override
  String get onbGoalLearn => 'Conoscere\nla mia salute';

  @override
  String get onbGoalPregnancy => 'Pianificare\nuna gravidanza';

  @override
  String get onbFeelingTitle => 'Come ti senti\nall’idea di provarci?';

  @override
  String get onbFeelingSubtitle =>
      'Ogni risposta va bene. Ci aiuta a scegliere il tono giusto.';

  @override
  String get onbFeelingExcited => 'Emozionata';

  @override
  String get onbFeelingExcitedDetail =>
      'Che bello. Ti mostreremo le stime della tua finestra fertile e ti spiegheremo ogni fase man mano.';

  @override
  String get onbFeelingUnsure => 'Un po’ incerta';

  @override
  String get onbFeelingUnsureDetail =>
      'È molto comune. Terremo tutto semplice e ti spiegheremo cosa significa ogni giorno del tuo ciclo.';

  @override
  String get onbFeelingWorried => 'Preoccupata o stressata';

  @override
  String get onbFeelingWorriedDetail =>
      'Non sei sola. Lo stress è comune quando ci si prova. Petaly punta su informazioni chiare e serene.';

  @override
  String get onbFeelingMixed => 'Sentimenti contrastanti';

  @override
  String get onbFeelingMixedDetail =>
      'È tutto valido. Puoi registrare come ti senti ogni giorno e vedere come cambia con il ciclo.';

  @override
  String get onbTimingTitle => 'Quando vorresti\nrimanere incinta?';

  @override
  String get onbTimingAsap => 'Il prima possibile';

  @override
  String get onbTimingNoRush => 'Nessuna fretta, mi informo';

  @override
  String get onbDurationTitle => 'Da quanto tempo\nci stai provando?';

  @override
  String get onbDurationStarting => 'Ho appena iniziato';

  @override
  String get onbDurationUnder3 => 'Meno di 3 mesi';

  @override
  String get onbDuration3to6 => 'Da 3 a 6 mesi';

  @override
  String get onbDuration6to12 => 'Da 6 a 12 mesi';

  @override
  String get onbDurationOverYear => 'Più di un anno';

  @override
  String get onbDueTitle => 'Qual è la data\npresunta del parto?';

  @override
  String get onbDueSubtitle =>
      'La data indicata dal tuo medico\no dalla tua ostetrica.';

  @override
  String get onbDuePlaceholder => 'Scegli la data del parto';

  @override
  String get onbDueSheetTitle => 'La data del parto';

  @override
  String get onbRegularTitle => 'Il tuo ciclo\nè regolare?';

  @override
  String get onbRegularSubtitle =>
      'Questo cambia quanto ci fidiamo\ndelle stime.';

  @override
  String get onbRegularRegularHint => 'Più o meno la stessa durata ogni volta';

  @override
  String get onbRegularRegularDetail =>
      'Ottimo. Possiamo stimare le prossime mestruazioni dalla durata del tuo ciclo, e la stima migliora man mano che registri.';

  @override
  String get onbRegularIrregularHint =>
      'La durata cambia di più di qualche giorno';

  @override
  String get onbRegularIrregularDetail =>
      'All’inizio saremo cauti con le previsioni e impareremo il tuo ritmo dalle mestruazioni che registri.';

  @override
  String get onbRegularNoneHint =>
      'Per esempio dopo il parto o con alcuni farmaci';

  @override
  String get onbRegularNoneDetail =>
      'Nessun problema. Puoi comunque registrare come ti senti e aggiungere le mestruazioni quando arrivano.';

  @override
  String get onbLastTitle =>
      'Quando sono iniziate le\ntue ultime mestruazioni?';

  @override
  String get onbLastSubtitle =>
      'Ci aiuta a stimare\nle tue prossime mestruazioni.';

  @override
  String get onbLastPlaceholder => 'Scegli una data';

  @override
  String get onbLastSheetTitle => 'Primo giorno delle ultime mestruazioni';

  @override
  String get onbPeriodLengthTitle => 'Quanto durano le\ntue mestruazioni?';

  @override
  String get onbPeriodLengthSubtitle =>
      'Conta i giorni con qualsiasi perdita di sangue.';

  @override
  String get onbCycleLengthTitle => 'Quanto dura\nil tuo ciclo?';

  @override
  String get onbCycleLengthSubtitle =>
      'In media, un ciclo dura\ntra 21 e 35 giorni.';

  @override
  String get onbFeelTitle => 'Come ti senti\noggi?';

  @override
  String onbFeelTitleNamed(String name) {
    return '$name, come ti\nsenti oggi?';
  }

  @override
  String get onbFeelSubtitle =>
      'Scegli quelli che vuoi. Sarà la tua prima registrazione.';

  @override
  String get onbRemindersTitle => 'Vuoi dei promemoria\ndelicati?';

  @override
  String get onbRemindersSubtitle =>
      'Resta aggiornata sul tuo ciclo\ne sul tuo benessere quotidiano.';

  @override
  String get onbRemindersToggle => 'Attiva le notifiche';

  @override
  String get onbRemindersFooter =>
      'Puoi cambiarlo quando vuoi\nnelle Impostazioni.';

  @override
  String get onbAssistantTitle =>
      'Le tue domande sulla salute,\ncon risposte premurose.';

  @override
  String get onbAssistantSubtitle =>
      'Spiegazioni personalizzate\ne informazioni affidabili.';

  @override
  String get onbAskTry => 'Prova a chiedere:';

  @override
  String get onbAskTired => '«Perché mi sento stanca?»';

  @override
  String get onbAskNormal => '«Cos’è normale durante il ciclo?»';

  @override
  String get onbAllSetTitle => 'Tutto pronto!';

  @override
  String get onbAllSetBody =>
      'Benvenuta in Petaly.\nPrendiamoci cura della tua salute,\ninsieme.';

  @override
  String onbStepOf(int step, int total) {
    return 'Passaggio $step di $total';
  }

  @override
  String get onbFewerDays => 'Meno giorni';

  @override
  String get onbMoreDays => 'Più giorni';

  @override
  String onbDaysUnit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'giorni',
      one: 'giorno',
    );
    return '$_temp0';
  }

  @override
  String onbDaysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count giorni',
      one: '1 giorno',
    );
    return '$_temp0';
  }

  @override
  String get onbSplashOpening => 'Petaly si sta aprendo';

  @override
  String get onbSplashTagline => 'Il tuo ciclo, spiegato.';

  @override
  String get onbSplashErrorTitle => 'Impossibile aprire Petaly';

  @override
  String get onbSplashErrorBody =>
      'I tuoi dati sono ancora salvati su questo telefono. Riprova e, se succede ancora, riavvia il telefono.';

  @override
  String get onbSplashTryAgain => 'Riprova';

  @override
  String pwHeadlineTrial(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days giorni',
      one: '1 giorno',
    );
    return 'Prova Petaly Premium gratis per $_temp0';
  }

  @override
  String get pwNoPaymentToday => 'Nessun pagamento oggi';

  @override
  String get pwTodayTitle => 'Oggi';

  @override
  String get pwTodayBody => 'Inizia l’accesso completo a Premium, gratis.';

  @override
  String get pwAnytimeTitle => 'In qualsiasi momento';

  @override
  String get pwAnytimeBody =>
      'Annulla dalle impostazioni dell’App Store. Non viene addebitato nulla prima della fine della prova.';

  @override
  String pwChargeTitle(int day) {
    return 'Giorno $day';
  }

  @override
  String pwChargeBody(String rate) {
    return 'L’abbonamento parte a $rate e si rinnova automaticamente, a meno che tu non annulli almeno 24 ore prima della fine della prova.';
  }

  @override
  String get pwIncluded => 'Cosa include';

  @override
  String get pwBestValue => 'Più conveniente';

  @override
  String get pwPatternsLocked =>
      'Premium ti mostra in quale momento del ciclo tendono a tornare i tuoi sintomi.';

  @override
  String get pwPatternsUnlock => 'Vedi i miei schemi';

  @override
  String get pgTri1 => 'Primo trimestre';

  @override
  String get pgTri2 => 'Secondo trimestre';

  @override
  String get pgTri3 => 'Terzo trimestre';

  @override
  String get pgThisWeek => 'Questa settimana';

  @override
  String get pgYourBaby => 'Il tuo bambino';

  @override
  String get pgYourBody => 'Il tuo corpo';

  @override
  String get pgTip => 'Consiglio della settimana';

  @override
  String get pgWarnTitle => 'Quando chiedere aiuto';

  @override
  String get pgWarn =>
      'Chiama subito il medico o il reparto maternità in caso di sanguinamento, forte dolore alla pancia, perdita di liquido, forte mal di testa o vista offuscata, febbre, o se il bambino si muove meno del solito.';

  @override
  String get pgPickWeek => 'Scegli la settimana di gravidanza';

  @override
  String get pgPickWeekHint =>
      'Calcoleremo la data presunta del parto. Puoi cambiarla quando vuoi.';

  @override
  String get pgUseDueDate => 'Conosco la data presunta del parto';

  @override
  String get pgSave => 'Salva';

  @override
  String get pgEmptyTitle => 'Segui la gravidanza settimana per settimana';

  @override
  String get pgEmptyBody =>
      'Aggiungi la settimana attuale o la data presunta del parto per vedere come cresce il bambino.';

  @override
  String get pgAdd => 'Aggiungi settimana o data';

  @override
  String get pgChange => 'Modifica settimana o data';

  @override
  String get pgDetails => 'Vedi questa settimana';

  @override
  String get pgPast =>
      'La data presunta è passata. Se il bambino è nato, congratulazioni! Puoi cambiare obiettivo nelle Impostazioni.';

  @override
  String get pgUnitCm => 'cm';

  @override
  String get pgUnitG => 'g';

  @override
  String get pgUnitKg => 'kg';

  @override
  String get pgAbout => 'circa';

  @override
  String get pgFruitPoppySeed => 'un seme di papavero';

  @override
  String get pgFruitSesameSeed => 'un seme di sesamo';

  @override
  String get pgFruitLentil => 'una lenticchia';

  @override
  String get pgFruitBlueberry => 'un mirtillo';

  @override
  String get pgFruitOlive => 'un’oliva';

  @override
  String get pgFruitCherry => 'una ciliegia';

  @override
  String get pgFruitStrawberry => 'una fragola';

  @override
  String get pgFruitChestnut => 'una castagna';

  @override
  String get pgFruitKiwi => 'un kiwi';

  @override
  String get pgFruitLemon => 'un limone';

  @override
  String get pgFruitPeach => 'una pesca';

  @override
  String get pgFruitApple => 'una mela';

  @override
  String get pgFruitAvocado => 'un avocado';

  @override
  String get pgFruitPear => 'una pera';

  @override
  String get pgFruitBellPepper => 'un peperone';

  @override
  String get pgFruitMango => 'un mango';

  @override
  String get pgFruitBanana => 'una banana';

  @override
  String get pgFruitCarrot => 'una carota';

  @override
  String get pgFruitSweetPotato => 'una patata dolce';

  @override
  String get pgFruitGrapefruit => 'un pompelmo';

  @override
  String get pgFruitCorn => 'una pannocchia';

  @override
  String get pgFruitBroccoli => 'un broccolo';

  @override
  String get pgFruitLettuce => 'un cespo di lattuga';

  @override
  String get pgFruitCucumber => 'un cetriolo';

  @override
  String get pgFruitEggplant => 'una melanzana';

  @override
  String get pgFruitSquash => 'una zucca butternut';

  @override
  String get pgFruitCoconut => 'una noce di cocco';

  @override
  String get pgFruitPineapple => 'un ananas';

  @override
  String get pgFruitCantaloupe => 'un melone cantalupo';

  @override
  String get pgFruitCabbage => 'un cavolo';

  @override
  String get pgFruitPumpkin => 'una piccola zucca';

  @override
  String get pgFruitHoneydew => 'un melone bianco';

  @override
  String get pgFruitRomaine => 'una lattuga romana';

  @override
  String get pgFruitWatermelon => 'una piccola anguria';

  @override
  String get pgS0Baby =>
      'Il piccolissimo embrione si annida nel rivestimento dell’utero. Inizia a formarsi il tubo neurale, futuro cervello e midollo spinale.';

  @override
  String get pgS0Body =>
      'Potresti notare un ritardo del ciclo, seno sensibile, stanchezza o lievi crampi. Un test di gravidanza di solito rileva già l’ormone.';

  @override
  String get pgS0Tip =>
      'Se non l’hai ancora fatto, inizia un integratore quotidiano di acido folico e prenota una prima visita dal medico o dall’ostetrica.';

  @override
  String get pgS1Baby =>
      'Il cuore inizia a battere e compaiono piccole gemme che diventeranno braccia e gambe. Il viso inizia a prendere forma.';

  @override
  String get pgS1Body =>
      'La nausea, spesso chiamata nausea mattutina, può arrivare a qualsiasi ora del giorno. Anche stanchezza e bisogno frequente di urinare sono comuni.';

  @override
  String get pgS1Tip =>
      'Pasti piccoli e frequenti e spuntini secchi possono alleviare la nausea. Rivolgiti a un medico se non riesci a trattenere i liquidi.';

  @override
  String get pgS2Baby =>
      'Si formano tutti gli organi principali. Dita delle mani e dei piedi si separano e il bambino fa piccoli movimenti che non senti ancora.';

  @override
  String get pgS2Body =>
      'Il girovita può iniziare ad allargarsi. La nausea spesso si attenua verso la fine del primo trimestre.';

  @override
  String get pgS2Tip =>
      'Chiedi informazioni sugli screening del primo trimestre e sull’ecografia di datazione.';

  @override
  String get pgS3Baby =>
      'Le ossa si induriscono e il bambino può fare espressioni con il viso.';

  @override
  String get pgS3Body =>
      'Molte persone si sentono più energiche nel secondo trimestre e la pancia può iniziare a vedersi.';

  @override
  String get pgS3Tip =>
      'Un’attività dolce e regolare, come camminare o nuotare, di solito fa bene a te e al bambino.';

  @override
  String get pgS4Baby =>
      'Il bambino ora sente i suoni. Una peluria sottile e uno strato protettivo coprono la pelle.';

  @override
  String get pgS4Body =>
      'Potresti sentire i primi movimenti, spesso tra la 16ª e la 22ª settimana.';

  @override
  String get pgS4Tip =>
      'L’ecografia morfologica di metà gravidanza si fa di solito tra la 18ª e la 22ª settimana.';

  @override
  String get pgS5Baby =>
      'Il bambino prende peso, alterna sonno e veglia e i suoi movimenti diventano più forti.';

  @override
  String get pgS5Body =>
      'Mal di schiena, crampi alle gambe e bruciore di stomaco possono comparire mentre la pancia cresce.';

  @override
  String get pgS5Tip =>
      'Dormire sul fianco, con un cuscino tra le ginocchia, può essere più comodo.';

  @override
  String get pgS6Baby =>
      'I polmoni continuano a svilupparsi e gli occhi possono aprirsi e chiudersi. Il bambino reagisce a luce e suoni.';

  @override
  String get pgS6Body =>
      'Potresti avere il fiato corto o i piedi gonfi. In questo periodo viene spesso proposto un test della glicemia.';

  @override
  String get pgS6Tip =>
      'Dalla 28ª settimana, impara a conoscere il ritmo abituale dei movimenti del tuo bambino.';

  @override
  String get pgS7Baby =>
      'Il bambino accumula grasso, che lo aiuterà a regolare la temperatura dopo la nascita.';

  @override
  String get pgS7Body =>
      'Le contrazioni di allenamento possono indurire la pancia ogni tanto, e dormire può diventare più difficile.';

  @override
  String get pgS7Tip =>
      'Inizia a pensare alle tue preferenze per il parto e a chi ti sosterrà.';

  @override
  String get pgS8Baby =>
      'La maggior parte degli organi è matura; i polmoni sono tra gli ultimi a completarsi. Molti bambini si girano a testa in giù.';

  @override
  String get pgS8Body =>
      'Pressione nel basso ventre e bisogno frequente di urinare sono comuni quando il bambino scende.';

  @override
  String get pgS8Tip =>
      'Prepara la borsa per l’ospedale e tieni a portata di mano i numeri importanti.';

  @override
  String get pgS9Baby =>
      'Dalla 37ª settimana il bambino è considerato a termine e pronto per la vita fuori dal grembo.';

  @override
  String get pgS9Body =>
      'Fai attenzione ai segni del travaglio: contrazioni regolari sempre più forti o la rottura delle acque.';

  @override
  String get pgS9Tip =>
      'Riposa quando puoi e chiama il reparto maternità se pensi che il travaglio sia iniziato.';

  @override
  String get pgS10Baby =>
      'Superare la data presunta è comune. Il bambino continua a crescere e viene controllato più da vicino.';

  @override
  String get pgS10Body =>
      'Il tuo team di cura potrebbe parlarti di controlli in più e di quando valutare l’induzione del parto.';

  @override
  String get pgS10Tip =>
      'Continua a fare attenzione ai movimenti e chiama subito il reparto maternità se diminuiscono.';

  @override
  String pgWeek(int week) {
    return 'Settimana $week';
  }

  @override
  String pgWeekDay(int week, int day) {
    String _temp0 = intl.Intl.pluralLogic(
      day,
      locale: localeName,
      other: 'Settimana $week, giorno $day',
      zero: 'Settimana $week',
    );
    return '$_temp0';
  }

  @override
  String pgSizeOf(String fruit) {
    return 'Grande circa come $fruit';
  }

  @override
  String pgDaysToGo(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Mancano $days giorni',
      one: 'Manca 1 giorno',
      zero: 'È oggi',
    );
    return '$_temp0';
  }

  @override
  String pgDue(String date) {
    return 'Data presunta: $date';
  }

  @override
  String pgProgress(int week) {
    return '$week settimane su 40';
  }

  @override
  String pgAskQ(int week) {
    return 'Sono alla settimana $week di gravidanza. Cosa è normale sentire questa settimana e cosa può aiutare?';
  }

  @override
  String get progSection => 'Programmi di 7 giorni';

  @override
  String get progStart => 'Inizia il programma';

  @override
  String get progDoneButton => 'Segna oggi come fatto';

  @override
  String get progDoneToday => 'Fatto per oggi. A domani!';

  @override
  String get progComplete => 'Programma completato! 🎉';

  @override
  String get progCompleteBody =>
      'Hai continuato per 7 giorni. Tieni ciò che ti ha aiutato di più.';

  @override
  String get progStop => 'Interrompi il programma';

  @override
  String get progAgain => 'Ricomincia';

  @override
  String get progSleepName => 'Dormire meglio prima del ciclo';

  @override
  String get progSleepDesc =>
      '7 piccoli passi per serate più calme e un sonno più profondo.';

  @override
  String get progSleepD1T => 'Scegli un momento per rilassarti';

  @override
  String get progSleepD1B =>
      'Scegli un momento 30 minuti prima di dormire per abbassare le luci e mettere via gli schermi.';

  @override
  String get progSleepD2T => 'Fresco, buio, silenzioso';

  @override
  String get progSleepD2B =>
      'Stasera rendi la stanza un po’ più fresca e buia. La temperatura corporea spesso sale prima del ciclo.';

  @override
  String get progSleepD3T => 'Coprifuoco per la caffeina';

  @override
  String get progSleepD3B =>
      'Niente caffeina dopo le 14 oggi, e nota come ti addormenti.';

  @override
  String get progSleepD4T => 'Una breve passeggiata serale';

  @override
  String get progSleepD4B =>
      'Dieci minuti di camminata leggera in prima serata possono aiutarti a dormire più profondamente.';

  @override
  String get progSleepD5T => 'Una cena ricca di magnesio';

  @override
  String get progSleepD5B =>
      'Aggiungi a cena verdure a foglia, frutta secca o legumi. Molte persone lo trovano rilassante.';

  @override
  String get progSleepD6T => 'Scrivilo';

  @override
  String get progSleepD6B =>
      'Dedica cinque minuti a scrivere le cose da fare domani, così la mente può riposare.';

  @override
  String get progSleepD7T => 'Mantieni il ritmo';

  @override
  String get progSleepD7B =>
      'Vai a letto e alzati alla stessa ora, anche nel weekend. Hai creato una routine!';

  @override
  String get progPmsName => 'Alleviare la sindrome premestruale';

  @override
  String get progPmsDesc =>
      '7 giorni di piccole abitudini per la settimana prima del ciclo.';

  @override
  String get progPmsD1T => 'Riconosci i tuoi segnali';

  @override
  String get progPmsD1B =>
      'Registra come ti senti oggi. Conoscere i tuoi segnali è il primo passo.';

  @override
  String get progPmsD2T => 'Meno sale, più acqua';

  @override
  String get progPmsD2B =>
      'Scegli cibi freschi invece di snack salati e bevi acqua durante il giorno contro il gonfiore.';

  @override
  String get progPmsD3T => 'Muoviti con dolcezza';

  @override
  String get progPmsD3B =>
      'Venti minuti di camminata, yoga o ballo possono migliorare l’umore e alleviare i crampi.';

  @override
  String get progPmsD4T => 'Pasti regolari';

  @override
  String get progPmsD4B =>
      'Fai pasti regolari con proteine e fibre per tenere più stabili energia e voglie.';

  @override
  String get progPmsD5T => 'Espira lo stress';

  @override
  String get progPmsD5B =>
      'Prova la respirazione 4-7-8 per due minuti: inspira 4, trattieni 7, espira 8.';

  @override
  String get progPmsD6T => 'Calore e riposo';

  @override
  String get progPmsD6B =>
      'Organizza una serata accogliente: una bevanda calda, una borsa dell’acqua calda e a letto presto.';

  @override
  String get progPmsD7T => 'Pianifica';

  @override
  String get progPmsD7B =>
      'Annota cosa ti ha aiutato di più questa settimana e pianificalo per i giorni prima del prossimo ciclo.';

  @override
  String progDayOf(int day) {
    return 'Giorno $day di 7';
  }

  @override
  String get rcCard => 'Il tuo ultimo ciclo in sintesi';

  @override
  String get rcInRange => 'È nell’intervallo abituale di 21–35 giorni.';

  @override
  String get rcOutRange =>
      'È fuori dai 21–35 giorni abituali. Può capitare; se si ripete, parlane con un medico.';

  @override
  String get rcPeriodBody => 'Le mestruazioni durano di solito 2–7 giorni.';

  @override
  String get rcLoggedBody =>
      'Ogni giorno registrato rende stime e schemi più precisi.';

  @override
  String get rcMoodBody => 'L’umore spesso segue gli ormoni durante il ciclo.';

  @override
  String get rcEndT => 'Pronta per un nuovo ciclo';

  @override
  String get rcEndB =>
      'Le tue stime sono aggiornate. Ci vediamo al prossimo riepilogo.';

  @override
  String rcLengthT(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Il tuo ciclo è durato $days giorni',
      one: 'Il tuo ciclo è durato 1 giorno',
    );
    return '$_temp0';
  }

  @override
  String rcPeriodT(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Le mestruazioni sono durate $days giorni',
      one: 'Le mestruazioni sono durate 1 giorno',
    );
    return '$_temp0';
  }

  @override
  String rcLoggedT(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Hai registrato $days giorni',
      one: 'Hai registrato 1 giorno',
      zero: 'Nessun giorno registrato questa volta',
    );
    return '$_temp0';
  }

  @override
  String rcSymptomT(String symptom) {
    return 'Il più registrato: $symptom';
  }

  @override
  String rcSymptomB(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Registrato $count volte. Chiedi a Petaly cosa può aiutare la prossima volta.',
      one: 'Registrato una volta. Chiedi a Petaly cosa può aiutare la prossima volta.',
    );
    return '$_temp0';
  }

  @override
  String rcMoodT(String mood) {
    return 'Il tuo umore più frequente: $mood';
  }

  @override
  String get setTitle => 'Impostazioni';

  @override
  String get setPremiumActive => 'Attivo';

  @override
  String get setPremiumSoon => 'In arrivo · Il monitoraggio resta gratuito';

  @override
  String get setManageSubscription => 'Gestisci abbonamento';

  @override
  String get setPrivacyPolicy => 'Informativa sulla privacy';

  @override
  String get setTerms => 'Condizioni d\'uso';

  @override
  String get setDefaultCycle => 'Durata predefinita del ciclo';

  @override
  String get setPeriodLength => 'Durata delle mestruazioni';

  @override
  String get setLengthsHint =>
      'Si usa finché non hai registrato almeno 2 cicli. Poi si usa la tua media reale.';

  @override
  String get setDailyPlan => 'Piano giornaliero';

  @override
  String get setTrackingGoal => 'Obiettivo';

  @override
  String get setGoalRoutine => 'Creare una routine quotidiana';

  @override
  String get setTimeToMove => 'Tempo per muoverti';

  @override
  String setMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String get setFoodPreference => 'Preferenza alimentare';

  @override
  String get setFoodEverything => 'Tutto';

  @override
  String get setFoodVegetarian => 'Vegetariano';

  @override
  String get setFoodVegan => 'Vegano';

  @override
  String get setEnergyMode => 'Modalità energia';

  @override
  String get setEnergyModeHint =>
      'Pianifica in base al check-in quotidiano e metti in pausa le stime del ciclo.';

  @override
  String get setRemindersAllOff => 'Tutti disattivati';

  @override
  String setRemindersOn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count attivi',
      one: '1 attivo',
    );
    return '$_temp0';
  }

  @override
  String get setUnits => 'Unità';

  @override
  String get setUnitsImperial => 'lb e °F';

  @override
  String get setUnitsMetric => 'kg e °C';

  @override
  String get setDataLocal => 'I tuoi dati restano su questo telefono';

  @override
  String get setDataLocalHint => 'Niente viene caricato o condiviso.';

  @override
  String get setExport => 'Esporta i miei dati';

  @override
  String get setExportHint =>
      'Un foglio di calcolo (CSV) e una copia completa (JSON).';

  @override
  String get setExportEmpty =>
      'Ancora niente da esportare. Prima registra un giorno.';

  @override
  String get setExportSubject => 'I miei dati Petaly';

  @override
  String get setExportFailed => 'Impossibile aprire la condivisione. Riprova.';

  @override
  String get setDeleteAll => 'Elimina tutti i miei dati';

  @override
  String get setDeleteTitle => 'Eliminare tutto?';

  @override
  String get setDeleteBody =>
      'Questo elimina tutti i cicli, le registrazioni e le impostazioni da questo telefono. Non si può annullare.';

  @override
  String get setDeleteConfirm => 'Elimina tutto';

  @override
  String setFooter(String version) {
    return 'Petaly $version · Le tue registrazioni sono salvate su questo dispositivo.';
  }

  @override
  String get remTitle => 'Promemoria';

  @override
  String get remIntro =>
      'Solo quelli che attivi. Niente pubblicità né marketing, mai.';

  @override
  String get remBlocked =>
      'Le notifiche di Petaly sono disattivate. Attivale in Impostazioni del telefono → Petaly → Notifiche, poi riprova.';

  @override
  String get remSectionCycle => 'Il tuo ciclo';

  @override
  String get remPregnancyPaused =>
      'I promemoria del ciclo sono in pausa mentre segui la gravidanza.';

  @override
  String get remPeriodSoon => 'Mestruazioni in arrivo';

  @override
  String remPeriodSoonHint(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days giorni prima del possibile inizio',
      one: '1 giorno prima del possibile inizio',
    );
    return '$_temp0';
  }

  @override
  String get remPeriodStart => 'Ti sono arrivate le mestruazioni?';

  @override
  String get remPeriodStartHint => 'Nel giorno più probabile';

  @override
  String get remFertile => 'Finestra fertile';

  @override
  String get remFertileOff => 'Richiede le stime (modalità energia attiva)';

  @override
  String get remFertileHint => 'Quando potrebbe iniziare (stima)';

  @override
  String get remCycleAt => 'Promemoria del ciclo alle';

  @override
  String get remSectionDaily => 'Ogni giorno';

  @override
  String get remDaily => 'Check-in quotidiano';

  @override
  String remAt(String time) {
    return 'Alle $time';
  }

  @override
  String get remTime => 'Ora';

  @override
  String get remPill => 'Promemoria pillola';

  @override
  String get remSectionPrivacy => 'Privacy';

  @override
  String get remDiscreet => 'Testo discreto';

  @override
  String get remDiscreetHint =>
      'La schermata di blocco non dice mai “mestruazioni”.';

  @override
  String get remFooter =>
      'I promemoria sono programmati su questo telefono. Niente viene inviato a un server.';

  @override
  String get remPickTitle => 'Ricordamelo alle';

  @override
  String remChangeTime(String label, String time) {
    return '$label $time. Modifica';
  }

  @override
  String get remDaysBefore => 'Giorni prima';

  @override
  String get remOneLess => 'Un giorno in meno';

  @override
  String get remOneMore => 'Un giorno in più';

  @override
  String remPreviewLabel(String title, String body) {
    return 'Anteprima schermata di blocco: $title. $body';
  }

  @override
  String get remNow => 'ora';

  @override
  String get notifDailyTitle => 'Come ti senti oggi?';

  @override
  String get notifDailyBody =>
      'Un check-in di 10 secondi aiuta Petaly a conoscere le tue tendenze.';

  @override
  String get notifDailyQuiet => 'È l\'ora del tuo check-in.';

  @override
  String get notifPillTitle => 'Promemoria pillola';

  @override
  String get notifPillBody => 'È ora di prendere la pillola.';

  @override
  String get notifPillQuiet => 'Il tuo promemoria quotidiano.';

  @override
  String get notifPeriodSoonTitle =>
      'Le mestruazioni potrebbero arrivare presto';

  @override
  String notifPeriodSoonBody(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other:
          'Potrebbero arrivare tra circa $days giorni. Una stima basata sui tuoi cicli.',
      one: 'Potrebbero arrivare tra circa 1 giorno. Una stima basata sui tuoi cicli.',
    );
    return '$_temp0';
  }

  @override
  String get notifGentle => 'Un piccolo promemoria da Petaly.';

  @override
  String get notifPeriodStartTitle => 'Ti sono arrivate le mestruazioni?';

  @override
  String get notifPeriodStartBody =>
      'Registralo in Petaly e le tue stime si aggiornano subito.';

  @override
  String get notifQuickCheckIn => 'È l\'ora di un breve check-in.';

  @override
  String get notifFertileTitle =>
      'La tua finestra fertile potrebbe iniziare oggi';

  @override
  String get notifFertileBody => 'Una stima, non un metodo contraccettivo.';

  @override
  String get notifTrialTitle => 'La tua prova gratuita termina tra 2 giorni';

  @override
  String get notifTrialBody =>
      'La tua prova gratuita termina tra 2 giorni. Se annulli prima, non ti verrà addebitato nulla.';

  @override
  String get notifTrialQuiet =>
      'Un promemoria sul tuo account. Apri Petaly per i dettagli.';

  @override
  String get premTitle => 'Petaly Premium';

  @override
  String get premClose => 'Chiudi Premium';

  @override
  String get premHeadlineActive => 'Il tuo spazio per capirti meglio';

  @override
  String get premHeadline => 'Un po\' più di chiarezza,\ncon Petaly Premium';

  @override
  String get premFree => 'Il monitoraggio del ciclo resta gratuito. Sempre.';

  @override
  String get premBenefitAi => 'Più spazio per le tue domande';

  @override
  String get premBenefitAiDetail => 'Molte più domande, ogni giorno';

  @override
  String get premBenefitInsights => 'Uno sguardo più attento alle tue tendenze';

  @override
  String get premBenefitInsightsDetail =>
      'Tutta la storia dei tuoi cicli e gli schemi dei sintomi';

  @override
  String get premBenefitReport =>
      'Un momento per riflettere sulla tua settimana';

  @override
  String get premBenefitReportDetail =>
      'Un riepilogo IA ogni settimana e un PDF per il tuo medico';

  @override
  String get premPlannedUsd => 'Piani previsti · USD';

  @override
  String get premPlannedTag => 'Previsto · USD';

  @override
  String get premYearly => 'Annuale';

  @override
  String get premMonthly => 'Mensile';

  @override
  String premPerYear(String price) {
    return '$price/anno';
  }

  @override
  String premPerMonth(String price) {
    return '$price/mese';
  }

  @override
  String premAboutMonthly(String price) {
    return 'circa $price/mese';
  }

  @override
  String premTrialYear(int days, String price) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days giorni',
      one: '1 giorno',
    );
    return 'Prova gratuita di $_temp0, poi $price/anno. Annulla quando vuoi nelle Impostazioni. Si rinnova automaticamente se non annulli almeno 24 ore prima della fine della prova.';
  }

  @override
  String premRenewYear(String price) {
    return '$price/anno. Si rinnova automaticamente. Annulla quando vuoi nelle Impostazioni.';
  }

  @override
  String premTrialMonth(int days, String price) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days giorni',
      one: '1 giorno',
    );
    return 'Prova gratuita di $_temp0, poi $price/mese. Annulla quando vuoi nelle Impostazioni. Si rinnova automaticamente se non annulli almeno 24 ore prima della fine della prova.';
  }

  @override
  String premRenewMonth(String price) {
    return '$price/mese. Si rinnova automaticamente. Annulla quando vuoi nelle Impostazioni.';
  }

  @override
  String premPlannedOffer(String price) {
    return 'Offerta annuale prevista: prova gratuita di 7 giorni, poi $price/anno. Annulla quando vuoi nelle Impostazioni. L\'idoneità è confermata dallo store.';
  }

  @override
  String get premSoon =>
      'Impossibile caricare i piani. Controlla la connessione e riprova.';

  @override
  String get premActiveNote => 'Premium è attivo sul tuo account.';

  @override
  String get premActiveButton => 'Premium attivo';

  @override
  String get premStartTrial => 'Inizia la prova gratuita';

  @override
  String get premContinue => 'Continua con Premium';

  @override
  String get premRestore => 'Ripristina acquisti';

  @override
  String get premRestored => 'Acquisti ripristinati.';

  @override
  String get premNoSubscription => 'Nessun abbonamento attivo trovato.';

  @override
  String get premTerms => 'Termini';

  @override
  String get premPrivacy => 'Privacy';

  @override
  String get premLinkUnavailable =>
      'Questa pagina non è ancora disponibile. Riprova più tardi.';

  @override
  String get premErrProcessing =>
      'Il tuo acquisto è ancora in elaborazione. Prova a ripristinare gli acquisti tra poco.';

  @override
  String get premErrNotFound =>
      'Nessun abbonamento Premium attivo trovato per questo account dello store.';

  @override
  String get premErrUnreachable =>
      'Impossibile raggiungere lo store. Controlla la connessione e riprova.';

  @override
  String get premErrPurchaseFailed =>
      'Impossibile completare l\'acquisto. Riprova.';

  @override
  String get premErrRestoreFailed =>
      'Impossibile ripristinare gli acquisti. Controlla la connessione e riprova.';

  @override
  String get premErrUnavailable =>
      'Gli acquisti non sono ancora disponibili su questo dispositivo. Riprova più tardi.';

  @override
  String get coreEstimate => 'Stima';

  @override
  String get corePhasePeriod => 'Mestruazioni';

  @override
  String get corePhaseFollicular => 'Fase follicolare';

  @override
  String get corePhaseFertile => 'Finestra fertile (stima)';

  @override
  String get corePhaseOvulation => 'Ovulazione (stima)';

  @override
  String get corePhaseLuteal => 'Fase luteale';

  @override
  String get corePeriodStartQuestion => 'Quando sono iniziate le mestruazioni?';

  @override
  String get coreSavedToday => 'Inizio delle mestruazioni salvato per oggi.';

  @override
  String coreSavedOn(String date) {
    return 'Inizio delle mestruazioni salvato per il $date.';
  }

  @override
  String get coreSavedOnTime =>
      'Salvato. Proprio nel giorno stimato. Previsioni aggiornate.';

  @override
  String coreSavedEarlier(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other:
          'Salvato. Sono arrivate $days giorni prima del previsto. Previsioni aggiornate.',
      one: 'Salvato. Sono arrivate 1 giorno prima del previsto. Previsioni aggiornate.',
    );
    return '$_temp0';
  }

  @override
  String coreSavedLater(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other:
          'Salvato. Sono arrivate $days giorni dopo il previsto. Previsioni aggiornate.',
      one: 'Salvato. Sono arrivate 1 giorno dopo il previsto. Previsioni aggiornate.',
    );
    return '$_temp0';
  }

  @override
  String get coreSaveFailed => 'Impossibile salvare. Riprova.';

  @override
  String get coreChooseDate => 'Scegli una data';

  @override
  String coreDateChange(String date) {
    return 'Data, $date. Modifica';
  }

  @override
  String get corePrevMonth => 'Mese precedente';

  @override
  String get coreNextMonth => 'Mese successivo';

  @override
  String get coreProgress => 'Avanzamento';

  @override
  String coreStep(int current, int total) {
    return 'Passo $current di $total';
  }

  @override
  String corePart(int current, int total) {
    return 'Parte $current di $total';
  }

  @override
  String coreDaysUnit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'giorni',
      one: 'giorno',
    );
    return '$_temp0';
  }

  @override
  String coreDaysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count giorni',
      one: '1 giorno',
    );
    return '$_temp0';
  }

  @override
  String get svViewProfile => 'Vedi profilo';

  @override
  String get svAddName => 'Aggiungi il tuo nome';

  @override
  String get svExperienceTitle => 'La tua esperienza Petaly';

  @override
  String svModeChanged(String mode) {
    return 'Ora: $mode';
  }

  @override
  String get svPremiumBody =>
      'Analisi più approfondite e più risposte. Il monitoraggio resta gratuito.';

  @override
  String get svPremiumCta => 'Scopri Premium';

  @override
  String get svSecCycle => 'Il tuo ciclo';

  @override
  String get svSecApp => 'App';

  @override
  String get svSecPrivacy => 'Privacy e dati';

  @override
  String get svSecSubscription => 'Abbonamento';

  @override
  String get svSecAbout => 'Aiuto e info';

  @override
  String get svCycleOvulation => 'Ciclo e ovulazione';

  @override
  String svCycleSummary(int cycle, int period) {
    return 'Ciclo di $cycle giorni · mestruazioni di $period giorni';
  }

  @override
  String get svPrivacyHint => 'Su questo telefono · esporta · elimina';

  @override
  String get svAbout => 'Informazioni su Petaly';

  @override
  String svAboutHint(String version) {
    return 'Versione $version';
  }

  @override
  String get svProtectedTitle => 'I tuoi dati sono protetti';

  @override
  String get svProtectedBody =>
      'I tuoi dati restano su questo telefono. Niente pubblicità, nessuna vendita di dati, e puoi eliminare tutto quando vuoi.';

  @override
  String get svLearnMore => 'Scopri di più';

  @override
  String get svProfileTitle => 'Profilo';

  @override
  String get svChooseAvatar => 'Scegli un’immagine';

  @override
  String get svAvatarInitial => 'Iniziale';

  @override
  String get svNameLabel => 'Il tuo nome';

  @override
  String get svNameHint => 'Nome o soprannome';

  @override
  String get svNameSaved => 'Nome salvato.';

  @override
  String get svLifestyle => 'Stile di vita';

  @override
  String get svLifestyleHint => 'Serve per le idee del tuo piano del giorno.';

  @override
  String get svPrivacyTitle => 'Privacy e dati';

  @override
  String get svFactPhone => 'I tuoi dati sono salvati su questo telefono.';

  @override
  String get svFactNoAds =>
      'Niente pubblicità e nessun tracciamento pubblicitario.';

  @override
  String get svFactConsent =>
      'Niente lascia il tuo telefono senza chiedertelo prima.';

  @override
  String get svFactDelete => 'Puoi eliminare tutto quando vuoi.';

  @override
  String get svLegal => 'Note legali';

  @override
  String get svAboutBody =>
      'Petaly ti aiuta a capire il tuo ciclo. Offre stime e informazioni, non consigli medici né diagnosi, e non è un metodo contraccettivo. Se qualcosa ti preoccupa, parlane con un medico o un’ostetrica.';

  @override
  String get svLicenses => 'Licenze open source';

  @override
  String get svCredits =>
      'Illustrazioni e alcune icone: opere originali di Petaly. Icone: Iconsax (MIT).';

  @override
  String get svPregnancyDueTitle => 'Quando è la data presunta del parto?';

  @override
  String svAvatarPortrait(int n) {
    return 'Ritratto $n';
  }

  @override
  String get svAiConsent => 'Assistente IA';

  @override
  String get svAiConsentOn =>
      'Attivo: la tua domanda e un riepilogo dei tuoi dati vanno a Google quando chiedi';

  @override
  String get svAiConsentOff =>
      'Disattivo: non viene inviato nulla. Petaly te lo chiederà prima della prossima domanda';

  @override
  String get shellToday => 'Oggi';

  @override
  String get shellCalendar => 'Calendario';

  @override
  String get shellInsights => 'Analisi';

  @override
  String get shellAdvice => 'Consigli';

  @override
  String get shellMessages => 'Messaggi';

  @override
  String get phasePeriod => 'Mestruazioni';

  @override
  String get phaseFollicular => 'Fase follicolare';

  @override
  String get phaseFertile => 'Finestra fertile (stima)';

  @override
  String get phaseOvulation => 'Ovulazione (stima)';

  @override
  String get phaseLuteal => 'Fase luteale';

  @override
  String get phaseShortFertile => 'Finestra fertile';

  @override
  String get phaseShortOvulation => 'Ovulazione';

  @override
  String get phaseHintMenstruation =>
      'Durante le mestruazioni l\'energia è spesso più bassa. Riposo e calore possono alleviare i crampi.';

  @override
  String get phaseHintFollicular =>
      'Molte persone sentono più energia ora che gli estrogeni aumentano.';

  @override
  String get phaseHintFertile =>
      'Questa è la tua finestra fertile stimata. Non è un metodo contraccettivo.';

  @override
  String get phaseHintOvulation =>
      'L\'ovulazione potrebbe avvenire intorno a oggi. È una stima, non un metodo contraccettivo.';

  @override
  String get phaseHintLuteal =>
      'L\'energia spesso cala nei giorni prima delle mestruazioni. Andare a letto prima può aiutare.';

  @override
  String get todayStatusEnergy => 'Organizzati in base alla tua energia';

  @override
  String get todayStatusNoData =>
      'Aggiungi le tue ultime mestruazioni per vedere il tuo ciclo';

  @override
  String todayStatusPeriodDay(int day) {
    return 'Giorno $day delle mestruazioni';
  }

  @override
  String todayStatusRange(int from, int to) {
    String _temp0 = intl.Intl.pluralLogic(
      to,
      locale: localeName,
      other: 'Le mestruazioni potrebbero iniziare tra $from e $to giorni',
      one: 'Le mestruazioni potrebbero iniziare tra $from e $to giorno',
    );
    return '$_temp0';
  }

  @override
  String todayStatusInDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Le mestruazioni potrebbero iniziare tra $days giorni',
      one: 'Le mestruazioni potrebbero iniziare tra 1 giorno',
    );
    return '$_temp0';
  }

  @override
  String todaySubEstimatedFor(String date) {
    return 'Stima: $date';
  }

  @override
  String get todaySubVaries =>
      'I tuoi cicli variano, quindi è una finestra, non una data.';

  @override
  String get todayStatusTomorrow =>
      'Le mestruazioni potrebbero iniziare domani';

  @override
  String get todayStatusToday => 'Mestruazioni previste per oggi';

  @override
  String get todaySubExpectedToday =>
      'È una stima. Registrale quando iniziano.';

  @override
  String get todayStatusAnyDay =>
      'Le mestruazioni possono arrivare da un giorno all\'altro';

  @override
  String todaySubPastEstimate(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days giorni dopo la stima, ancora nella tua finestra abituale.',
      one: '1 giorno dopo la stima, ancora nella tua finestra abituale.',
    );
    return '$_temp0';
  }

  @override
  String todayStatusLate(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Le mestruazioni sono in ritardo di $days giorni sulla stima',
      one: 'Le mestruazioni sono in ritardo di 1 giorno sulla stima',
    );
    return '$_temp0';
  }

  @override
  String get todaySubLate =>
      'Stress, viaggi o malattie possono ritardare le mestruazioni. Se potresti essere incinta, un test può dirtelo.';

  @override
  String get todayEditPeriod => 'Modifica mestruazioni';

  @override
  String get todayLogPeriodStart => 'Registra l\'inizio';

  @override
  String get todayLogFeels => 'Registra come ti senti';

  @override
  String get todaySymptoms => 'Sintomi';

  @override
  String get todayLogTest => 'Registra test';

  @override
  String get todayDailyInsights => 'I miei spunti del giorno';

  @override
  String get todayDailyGuides => 'Guide quotidiane';

  @override
  String get todayJournal => 'Il mio diario';

  @override
  String get todayPatterns => 'I miei schemi';

  @override
  String get todayCycleHistory => 'Storico dei cicli';

  @override
  String get todayRingDay => 'Giorno';

  @override
  String get todaySettingsTooltip => 'Impostazioni';

  @override
  String get todayOpenCalendar => 'Apri calendario';

  @override
  String get todayEnergyToday => 'Energia di oggi';

  @override
  String get todayFutureSnack => 'Puoi registrare oggi o i giorni precedenti.';

  @override
  String get todayFertileEst => 'Finestra fertile (stima)';

  @override
  String get todayOvulationEst => 'Ovulazione (stima)';

  @override
  String get todayEstimatesOnly =>
      'Solo stime. Non è un metodo contraccettivo.';

  @override
  String todayDayCount(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days giorni',
      one: '1 giorno',
    );
    return '$_temp0';
  }

  @override
  String get todayConfLearning => 'In apprendimento';

  @override
  String get todayConfLow => 'Affidabilità bassa';

  @override
  String get todayConfGood => 'Affidabilità buona';

  @override
  String get todayConfHigh => 'Affidabilità alta';

  @override
  String get todayNextPeriod => 'Prossime mestruazioni';

  @override
  String todayMostLikely(String date) {
    return 'Più probabile: $date';
  }

  @override
  String todayNextSem(
    String from,
    String to,
    String likely,
    String confidence,
  ) {
    return 'Prossime mestruazioni probabili tra il $from e il $to, più probabilmente il $likely. $confidence.';
  }

  @override
  String get todayEnergyModeNote =>
      'La modalità energia è attiva, quindi Oggi non mostra una data precisa.';

  @override
  String get todayHowEstimate => 'Come facciamo la stima';

  @override
  String get todayHowLumaEstimates => 'Come stima Petaly';

  @override
  String todayWhyLearning(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other:
          'In base alla durata del ciclo impostata ($days giorni). Registra le prossime mestruazioni e Petaly inizierà a imparare il tuo ritmo.',
      one: 'In base alla durata del ciclo impostata (1 giorno). Registra le prossime mestruazioni e Petaly inizierà a imparare il tuo ritmo.',
    );
    return '$_temp0';
  }

  @override
  String todaySpanRange(int from, int to) {
    String _temp0 = intl.Intl.pluralLogic(
      to,
      locale: localeName,
      other: '$from–$to giorni',
      one: '$from–$to giorno',
    );
    return '$_temp0';
  }

  @override
  String todayWhyVaries(int n, String span) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other:
          'I tuoi ultimi $n cicli sono durati $span, quindi la finestra è più ampia. È normale, e diventerà più precisa man mano che registri.',
      one:
          'Il tuo ultimo ciclo è durato $span, quindi la finestra è più ampia. È normale, e diventerà più precisa man mano che registri.',
    );
    return '$_temp0';
  }

  @override
  String todayWhyFewBased(int n, String span) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'In base a $n cicli registrati ($span).',
      one: 'In base a 1 ciclo registrato ($span).',
    );
    return '$_temp0';
  }

  @override
  String todayWhyFewMore(int more) {
    String _temp0 = intl.Intl.pluralLogic(
      more,
      locale: localeName,
      other: 'Registrane ancora $more per renderla più precisa.',
      one: 'Registrane ancora 1 per renderla più precisa.',
    );
    return '$_temp0';
  }

  @override
  String todayWhySteady(int n, String span) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'In base ai tuoi ultimi $n cicli ($span).',
      one: 'In base al tuo ultimo ciclo ($span).',
    );
    return '$_temp0';
  }

  @override
  String get todayExpOwnTitle => 'Dalle tue mestruazioni';

  @override
  String get todayExpOwnBody =>
      'Facciamo la media dei tuoi ultimi 6 cicli. Prima di allora, usiamo la durata del ciclo che hai scelto.';

  @override
  String get todayExpWindowTitle => 'Una finestra, non un solo giorno';

  @override
  String get todayExpWindowBody =>
      'I cicli si spostano di qualche giorno, quindi mostriamo i giorni in cui è probabile che inizino le mestruazioni. Più i tuoi cicli variano, più la finestra è ampia.';

  @override
  String get todayExpSureTitle => 'Quanto siamo sicuri';

  @override
  String get todayExpSureBody =>
      'In apprendimento: nessun ciclo completo. Bassa: 1–2 cicli o cicli molto variabili. Buona e alta: 3 o più cicli regolari.';

  @override
  String get todayExpLearnTitle => 'Impara man mano che registri';

  @override
  String get todayExpLearnBody =>
      'Ogni ciclo che registri aggiorna subito la finestra.';

  @override
  String get todayExpDisclaimer =>
      'Solo stime, non sono un consiglio medico né un metodo contraccettivo.';

  @override
  String get todayPlanTitle => 'Il tuo piano del giorno';

  @override
  String get todayPlanEnergyQ => 'Come va la tua energia?';

  @override
  String get todayPlanLow => 'Bassa';

  @override
  String get todayPlanSteady => 'Stabile';

  @override
  String get todayPlanHigh => 'Alta';

  @override
  String todayPlanMove(int minutes) {
    return 'Movimento · $minutes min';
  }

  @override
  String get todayPlanMeal => 'Idea per un pasto';

  @override
  String get todayPlanCare => 'Cura di sé';

  @override
  String todayPlanSwap(String title) {
    return 'Cambia: $title';
  }

  @override
  String get todayPlanStop => 'Fermati se qualcosa fa male.';

  @override
  String get todayPlanUndone => 'Segna come da fare';

  @override
  String get todayPlanDone => 'Segna come fatto';

  @override
  String get todayIdeaMoveStrollTitle => 'Una passeggiata facile all\'aperto';

  @override
  String get todayIdeaMoveStrollSteps =>
      'Scegli un percorso pianeggiante. Cammina a passo rilassato, poi rallenta negli ultimi minuti.';

  @override
  String get todayIdeaMoveChairTitle => 'Mobilità dolce sulla sedia';

  @override
  String get todayIdeaMoveChairSteps =>
      'Siediti comoda, ruota le spalle e le caviglie. Alterna una marcia lenta da seduta a delle pause.';

  @override
  String get todayIdeaMoveLoopTitle => 'Il giro del quartiere';

  @override
  String get todayIdeaMoveLoopSteps =>
      'Inizia con una camminata tranquilla. Aumenta il passo finché ti senti a tuo agio, poi finisci lentamente.';

  @override
  String get todayIdeaMoveStretchTitle => 'Una pausa di stretching in piedi';

  @override
  String get todayIdeaMoveStretchSteps =>
      'Marcia piano sul posto. Alterna allungamenti laterali e allungamenti dolci dei polpacci, con pause tra i movimenti.';

  @override
  String get todayIdeaMoveBriskTitle => 'Intervalli di camminata veloce';

  @override
  String get todayIdeaMoveBriskSteps =>
      'Cammina con calma per scaldarti. Alterna un minuto di camminata veloce a un minuto a passo tranquillo. Defaticati lentamente.';

  @override
  String get todayIdeaMoveCircuitTitle => 'Un circuito in soggiorno';

  @override
  String get todayIdeaMoveCircuitSteps =>
      'Scaldati marciando con calma. Alterna alzate dalla sedia, piegamenti al muro e passi laterali, riposando tra un giro e l\'altro.';

  @override
  String get todayIdeaMealChickpeaTitle => 'Bowl di ceci al limone';

  @override
  String get todayIdeaMealChickpeaSteps =>
      'Sciacqua i ceci e affetta il cetriolo. Mescola con riso cotto, succo di limone e olio d\'oliva.';

  @override
  String get todayIdeaMealOatsTitle => 'Avena al burro di arachidi';

  @override
  String get todayIdeaMealOatsSteps =>
      'Cuoci i fiocchi d\'avena in acqua finché sono morbidi. Aggiungi burro di arachidi e banana a fette.';

  @override
  String get todayIdeaMealLentilTitle => 'Toast con lenticchie e pomodoro';

  @override
  String get todayIdeaMealLentilSteps =>
      'Scalda lenticchie cotte con pomodori tritati. Versale sul pane tostato e aggiungi erbe fresche.';

  @override
  String get todayIdeaMealAvocadoTitle => 'Toast avocado e lime';

  @override
  String get todayIdeaMealAvocadoSteps =>
      'Schiaccia l\'avocado con succo di lime. Spalmalo sul pane tostato e aggiungi pomodori a fette.';

  @override
  String get todayIdeaMealYogurtTitle => 'Bowl di yogurt e frutti di bosco';

  @override
  String get todayIdeaMealYogurtSteps =>
      'Metti lo yogurt bianco in una ciotola. Aggiungi frutti di bosco, avena e un pizzico di cannella.';

  @override
  String get todayIdeaMealTunaTitle => 'Wrap tonno e cetriolo';

  @override
  String get todayIdeaMealTunaSteps =>
      'Mescola il tonno in scatola con succo di limone e olio d\'oliva. Aggiungi cetriolo a fette e arrotola in una tortilla.';

  @override
  String get todayIdeaCareOutsideTitle => 'Un minuto di calma all\'aperto';

  @override
  String get todayIdeaCareOutsideSteps =>
      'Esci o siediti vicino a una finestra. Nota tre suoni intorno a te e lascia rilassare le spalle.';

  @override
  String get todayIdeaCareEveningTitle => 'Prepara una serata rilassante';

  @override
  String get todayIdeaCareEveningSteps =>
      'Scegli un orario per staccare. Tieni da parte qualcosa di piacevole da leggere e abbassa una luce vicina.';

  @override
  String get todayIdeaCarePauseTitle => 'Una pausa tra un impegno e l\'altro';

  @override
  String get todayIdeaCarePauseSteps =>
      'Metti da parte il telefono, siediti comoda e concediti un minuto prima del prossimo impegno.';

  @override
  String get todayPregJournal => 'Il tuo diario della gravidanza';

  @override
  String get todayPregDueToday => 'La data presunta del parto è oggi';

  @override
  String get todayPregTimeline => 'La tua gravidanza nel tempo';

  @override
  String todayPregDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Mancano $days giorni alla data presunta',
      one: 'Manca 1 giorno alla data presunta',
    );
    return '$_temp0';
  }

  @override
  String todayPregDueDate(String date) {
    return 'Data presunta del parto · $date';
  }

  @override
  String get todayPregDueHelp => 'Data presunta del parto';

  @override
  String get todayPregAddDue => 'Aggiungi la data presunta del parto';

  @override
  String get todayPregEditDue => 'Modifica la data presunta';

  @override
  String get todayPregClear => 'Cancella data';

  @override
  String get calGoToday => 'Vai a oggi';

  @override
  String get calMonth => 'Mese';

  @override
  String get calYear => 'Anno';

  @override
  String get calPrevMonth => 'Mese precedente';

  @override
  String get calNextMonth => 'Mese successivo';

  @override
  String get calPrevYear => 'Anno precedente';

  @override
  String get calNextYear => 'Anno successivo';

  @override
  String get calPredictionsUpdated => 'Previsioni aggiornate';

  @override
  String get calSaveError =>
      'Non è stato possibile salvare i giorni delle mestruazioni. Riprova.';

  @override
  String get calLegendPredicted => 'Mestruazioni previste';

  @override
  String get calLegendPossible => 'Possibile inizio (finestra ampia)';

  @override
  String get calPredictedEst => 'Mestruazioni previste (stima)';

  @override
  String calCycleDay(int day) {
    return 'Giorno $day del ciclo';
  }

  @override
  String get calPeriodStarted => 'Inizio mestruazioni';

  @override
  String calFlow(String flow) {
    return 'Flusso: $flow';
  }

  @override
  String calOvulationTest(String result) {
    return 'Test di ovulazione: $result';
  }

  @override
  String calPregnancyTest(String result) {
    return 'Test di gravidanza: $result';
  }

  @override
  String calWater(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bicchieri d\'acqua',
      one: '1 bicchiere d\'acqua',
    );
    return '$_temp0';
  }

  @override
  String get calFutureEmpty =>
      'Potrai registrare questo giorno quando arriverà.';

  @override
  String get calNothingLogged => 'Nessun sintomo o attività registrati.';

  @override
  String get calLogDay => 'Registra questo giorno';

  @override
  String get calEditDay => 'Modifica questo giorno';

  @override
  String get calStatPeriodDays => 'Giorni di mestruazioni registrati';

  @override
  String get calStatCycles => 'Cicli monitorati';

  @override
  String get calNoDataBanner =>
      'Registra le ultime mestruazioni per vedere le previsioni.';

  @override
  String get calTapDays => 'Tocca i giorni in cui hai avuto le mestruazioni.';

  @override
  String calDaysSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count giorni selezionati',
      one: '1 giorno selezionato',
    );
    return '$_temp0';
  }

  @override
  String get calSaving => 'Salvataggio…';

  @override
  String get calFooterHint =>
      'Tocca un giorno per modificarlo. I giorni futuri non si possono ancora registrare.';

  @override
  String get calSemSeparator => ', ';

  @override
  String get calSemLogged => 'mestruazioni registrate';

  @override
  String get calSemPredicted => 'mestruazioni previste';

  @override
  String get calSemPossible => 'le mestruazioni possono iniziare';

  @override
  String get calSemFertile => 'finestra fertile stimata';

  @override
  String get calSemOvulation => 'ovulazione stimata';

  @override
  String get calSemToday => 'oggi';

  @override
  String get calSemHasLog => 'con registrazione';

  @override
  String get calSemUnavailable => 'non disponibile';

  @override
  String get insNeeds3 => 'Servono 3 cicli';

  @override
  String get insVeryRegular => 'Molto regolare';

  @override
  String get insFairlyRegular => 'Abbastanza regolare';

  @override
  String get insIrregular => 'Irregolare';

  @override
  String get insAvgCycle => 'Ciclo medio';

  @override
  String get insPeriodSetting => 'Durata mestruazioni (impostazione)';

  @override
  String get insAvgPeriod => 'Durata media mestruazioni';

  @override
  String get insCyclesLogged => 'Cicli registrati';

  @override
  String get insRegularity => 'Regolarità';

  @override
  String insUnitDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'giorni',
      one: 'giorno',
    );
    return '$_temp0';
  }

  @override
  String get insLog2 =>
      'Registra 2 cicli mestruali per vedere la durata del tuo ciclo.';

  @override
  String get insUntilThen =>
      'Fino ad allora, i numeri qui sopra vengono dalle tue impostazioni.';

  @override
  String get insTopSymptoms => 'Sintomi più registrati';

  @override
  String get insSymptomsEmpty =>
      'Registra i tuoi sintomi per qualche giorno per vedere degli schemi.';

  @override
  String get insTopMoods => 'Umori più registrati';

  @override
  String get insMoodsEmpty =>
      'Registra il tuo umore per qualche giorno per vedere degli schemi.';

  @override
  String insDaySoFar(int day) {
    return 'Giorno $day finora';
  }

  @override
  String get insYourCycles => 'I tuoi cicli';

  @override
  String get insShowFewer => 'Mostra meno';

  @override
  String get insSeeAll => 'Vedi tutti';

  @override
  String get insDashHint =>
      'Ogni trattino è un giorno. I trattini rosa scuro sono i giorni di mestruazioni.';

  @override
  String insSemPeriodDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count giorni di mestruazioni',
      one: '1 giorno di mestruazioni',
    );
    return '$_temp0';
  }

  @override
  String get insPeriodLength => 'Durata delle mestruazioni';

  @override
  String insPeriodsLast(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Le tue mestruazioni durano in media $days giorni',
      one: 'Le tue mestruazioni durano in media 1 giorno',
    );
    return '$_temp0';
  }

  @override
  String get msgReview => 'Rivedi la tua registrazione';

  @override
  String get msgReviewSub =>
      'Apri l\'umore e i sintomi che hai registrato oggi.';

  @override
  String get msgCheckin => 'Il tuo check-in quotidiano';

  @override
  String get msgCheckinSub => 'Registra come ti senti oggi.';

  @override
  String get msgCalendar => 'Il calendario del tuo ciclo';

  @override
  String get msgCalendarSub =>
      'Sfoglia i giorni precedenti e modifica una registrazione.';

  @override
  String get msgGuides => 'Guide per la tua giornata';

  @override
  String get msgGuidesSub =>
      'Leggi del tuo calendario, del movimento e dei pasti.';

  @override
  String get tdAskDefault => 'Perché ti senti così oggi? Chiedi a Petaly';

  @override
  String get tdAskPeriodQ =>
      'Cosa può aiutarmi a stare meglio durante il ciclo?';

  @override
  String get tdLogSymptoms => 'Registra i sintomi';

  @override
  String get tdLoggedToday => 'Registrato oggi';

  @override
  String get tdSymptomsToExpect => 'Sintomi possibili';

  @override
  String get tdChanceTitle => 'Probabilità di gravidanza oggi';

  @override
  String get tdChanceLow => 'Bassa';

  @override
  String get tdChanceMedium => 'Media';

  @override
  String get tdChanceHigh => 'Alta';

  @override
  String get tdChanceLowBody =>
      'Sei fuori dalla tua finestra fertile stimata. La probabilità è più bassa, ma mai zero.';

  @override
  String get tdChanceHighBody =>
      'Sei nella tua finestra fertile stimata. Gli spermatozoi vivono fino a 5 giorni, l’ovulo circa 1 giorno dopo l’ovulazione.';

  @override
  String get tdStEstimateT => 'Solo una stima';

  @override
  String get tdStEstimateB =>
      'Questi giorni sono stimati dai tuoi dati e possono essere sbagliati. Petaly non è un metodo contraccettivo.';

  @override
  String get tdStMen1T => 'Durante il ciclo';

  @override
  String get tdStMen1B =>
      'Crampi, poca energia e mal di schiena sono comuni nei primi giorni, mentre l’utero elimina il suo rivestimento.';

  @override
  String get tdStMen2T => 'Cosa può aiutare';

  @override
  String get tdStMen2B =>
      'Calore sulla pancia, movimento dolce, acqua a sufficienza e cibi ricchi di ferro come lenticchie o spinaci.';

  @override
  String get tdStMen3T => 'Quando andare dal medico';

  @override
  String get tdStMen3B =>
      'Se impregni un assorbente o un tampone ogni ora per diverse ore, hai un dolore forte o ti senti svenire, parla con un medico.';

  @override
  String get tdStFol1T => 'Torna l’energia';

  @override
  String get tdStFol1B =>
      'Dopo il ciclo gli estrogeni aumentano. Molte persone si sentono più leggere, concentrate e socievoli.';

  @override
  String get tdStFol2T => 'Pelle e umore';

  @override
  String get tdStFol2B =>
      'In questa fase la pelle appare spesso più luminosa e l’umore più stabile.';

  @override
  String get tdStFol3T => 'Approfittane';

  @override
  String get tdStFol3B =>
      'Un buon momento per iniziare una nuova abitudine o un allenamento più intenso, se ti va.';

  @override
  String get tdStFer1T => 'I tuoi giorni fertili';

  @override
  String get tdStFer1B =>
      'Le perdite possono diventare più chiare e scivolose, e il desiderio può aumentare.';

  @override
  String get tdStFer2T => 'Piccoli segnali';

  @override
  String get tdStFer2B =>
      'Alcune avvertono un leggero gonfiore, seno sensibile o una breve fitta su un lato del basso ventre.';

  @override
  String get tdStOvu1T => 'Intorno all’ovulazione';

  @override
  String get tdStOvu1B =>
      'Viene rilasciato un ovulo. Alcune sentono una breve fitta su un lato del basso ventre.';

  @override
  String get tdStOvu2T => 'Segnali del corpo';

  @override
  String get tdStOvu2B =>
      'Sono comuni perdite chiare ed elastiche, e dopo la temperatura corporea sale un po’.';

  @override
  String get tdStLut1T => 'Prima del ciclo';

  @override
  String get tdStLut1B =>
      'Il progesterone sale, poi entrambi gli ormoni calano. Gonfiore, voglie, seno sensibile e sbalzi d’umore sono comuni.';

  @override
  String get tdStLut2T => 'Cosa può aiutare';

  @override
  String get tdStLut2B =>
      'Pasti regolari, meno sale e caffeina, un buon sonno e movimento dolce possono alleviare la sindrome premestruale.';

  @override
  String get tdStLut3T => 'Quando andare dal medico';

  @override
  String get tdStLut3B =>
      'Se gli sbalzi d’umore sono molto forti o ostacolano la vita quotidiana, parla con un medico. Esiste un aiuto.';

  @override
  String get tdStoryClose => 'Chiudi';

  @override
  String get tdStoryNext => 'Avanti';

  @override
  String get tdStoryPrev => 'Indietro';

  @override
  String get tdStoryAsk => 'Chiedi a Petaly';

  @override
  String get tdMyCycles => 'I miei cicli';

  @override
  String get tdPrevCycle => 'Durata del ciclo precedente';

  @override
  String get tdPrevPeriod => 'Durata del ciclo mestruale precedente';

  @override
  String get tdNormal => 'Normale';

  @override
  String get tdOutside => 'Fuori dall’intervallo abituale';

  @override
  String get tdRangesNote =>
      'Intervalli abituali: ciclo di 21–35 giorni, mestruazioni di 2–7 giorni. Solo informazione, non una diagnosi.';

  @override
  String get tdCyclesEmpty =>
      'Registra due cicli per vedere qui la durata del tuo ciclo.';

  @override
  String get tdLogPast => 'Registra cicli passati';

  @override
  String tdAskSymptom(String symptom) {
    return '$symptom oggi? Chiedi a Petaly perché';
  }

  @override
  String tdAskSymptomQ(String symptom) {
    return 'Oggi ho registrato: $symptom. Perché può succedere e cosa può aiutare?';
  }

  @override
  String tdAskPeriod(int day) {
    return 'Giorno $day del ciclo? Chiedi a Petaly cosa aiuta';
  }

  @override
  String tdStoryOf(int index, int total) {
    return 'Storia $index di $total';
  }

  @override
  String get tdGreetMorning => 'Buongiorno';

  @override
  String get tdGreetAfternoon => 'Buon pomeriggio';

  @override
  String get tdGreetEvening => 'Buonasera';

  @override
  String tdGreetName(String greeting, String name) {
    return '$greeting, $name';
  }

  @override
  String get tdNoteTitle => 'La nota di Petaly';

  @override
  String get tdFeelTitle => 'Come ti senti oggi?';

  @override
  String get tdFeelSaved => 'Salvato per oggi';

  @override
  String get tdAskWhy => 'Chiedi a Petaly perché';

  @override
  String get tdAskPill => 'Chiedi a Petaly quello che vuoi';

  @override
  String tdCycleDay(int day) {
    return 'Giorno $day del ciclo';
  }

  @override
  String get tdPhaseTrack => 'Le fasi del tuo ciclo';

  @override
  String get tdPhPeriod => 'Ciclo';

  @override
  String get tdPhFollicular => 'Follicolare';

  @override
  String get tdPhOvulation => 'Ovulazione';

  @override
  String get tdPhLuteal => 'Luteale';

  @override
  String get ttcFertileTitle => 'La tua finestra fertile è aperta';

  @override
  String get ttcFertileBody =>
      'Sono i giorni migliori per provarci. I test di ovulazione possono rilevare il picco ormonale 24–36 ore prima dell’ovulazione.';

  @override
  String get ttcSoonBody =>
      'Inizia i test di ovulazione qualche giorno prima, ogni giorno alla stessa ora.';

  @override
  String get ttcTestInBody =>
      'I test sono più affidabili dal giorno in cui è atteso il ciclo, a meno che arrivi prima.';

  @override
  String get ttcTestNow => 'Puoi fare un test di gravidanza ora';

  @override
  String get ttcTestNowBody =>
      'Il ciclo è atteso. La maggior parte dei test è affidabile da oggi e l’urina del mattino dà il risultato più chiaro.';

  @override
  String get ttcPositiveTitle => 'Un test di gravidanza positivo?';

  @override
  String get ttcPositiveBody =>
      'Congratulazioni! Anche una linea debole di solito indica gravidanza. Prenota una visita per confermarla e lascia che Petaly segua la tua gravidanza.';

  @override
  String get ttcSwitch => 'Passa alla modalità gravidanza';

  @override
  String get ttcLogOvu => 'Registra test di ovulazione';

  @override
  String get ttcLogPreg => 'Registra test di gravidanza';

  @override
  String get ttcStripTitle => 'Leggi il test di ovulazione';

  @override
  String get ttcStripHint =>
      'Scorri finché la linea del test non somiglia a quella della tua striscia.';

  @override
  String get ttcControl => 'Linea di controllo';

  @override
  String get ttcTestLine => 'Linea del test';

  @override
  String get ttcStripNeg => 'Più chiara della linea di controllo: negativo.';

  @override
  String get ttcStripClose =>
      'Quasi altrettanto scura: il picco potrebbe iniziare. Ripeti il test più tardi oggi.';

  @override
  String get ttcStripPos =>
      'Altrettanto scura o di più: positivo. L’ovulazione è probabile nelle prossime 24–36 ore.';

  @override
  String get ttcStripDone => 'Fatto';

  @override
  String get ttcReadStrip => 'Leggi la mia striscia';

  @override
  String ttcSoonTitle(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Finestra fertile tra $days giorni',
      one: 'Finestra fertile da domani',
    );
    return '$_temp0';
  }

  @override
  String ttcTestIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Test di gravidanza tra $days giorni',
      one: 'Test di gravidanza da domani',
    );
    return '$_temp0';
  }

  @override
  String ttcTests(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count test di ovulazione in questo ciclo',
      one: '1 test di ovulazione in questo ciclo',
      zero: 'Nessun test di ovulazione in questo ciclo',
    );
    return '$_temp0';
  }

  @override
  String ttcLhPositive(String date) {
    return 'Positivo il $date. L’ovulazione di solito segue entro 1–2 giorni (stima).';
  }

  @override
  String get wrTitle => 'Il tuo report settimanale';

  @override
  String get wrLockedBody =>
      'Ogni settimana Petaly legge i tuoi dati e scrive un breve riepilogo personale: cosa è cambiato, cosa è emerso e un consiglio per la settimana successiva.';

  @override
  String get wrCreate => 'Scrivi il mio report';

  @override
  String get wrWriting => 'Petaly sta scrivendo il tuo report…';

  @override
  String get wrNotEnough =>
      'Registra almeno 2 giorni questa settimana per ricevere il report.';

  @override
  String get wrUpdate => 'Aggiorna il report';

  @override
  String get wrNote =>
      'Scritto dall’IA dai tuoi dati. Solo informazione, non un consiglio medico.';

  @override
  String wrWeekOf(String date) {
    return 'Settimana del $date';
  }

  @override
  String get wgEmpty => 'Apri Petaly per registrare il ciclo';

  @override
  String get wgUpdate => 'Apri Petaly per aggiornare';

  @override
  String get wgPeriodToday => 'Il ciclo può iniziare oggi';

  @override
  String get wgDiscreetToday => 'Prossimo: oggi';

  @override
  String get wgEnergy => 'Organizza la giornata con la tua energia';

  @override
  String get wgName => 'Il tuo ciclo oggi';

  @override
  String get wgDescription =>
      'Giorno del ciclo, fase e prossimo ciclo a colpo d’occhio.';

  @override
  String wgDay(int day) {
    return 'Giorno $day';
  }

  @override
  String wgPeriodIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Ciclo tra $days giorni',
      one: 'Ciclo tra 1 giorno',
    );
    return '$_temp0';
  }

  @override
  String wgDiscreetIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Prossimo tra $days giorni',
      one: 'Prossimo tra 1 giorno',
    );
    return '$_temp0';
  }

  @override
  String wgPeriodDay(int day) {
    return 'Ciclo · giorno $day';
  }

  @override
  String wgLate(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Ciclo in ritardo di $days giorni',
      one: 'Ciclo in ritardo di 1 giorno',
    );
    return '$_temp0';
  }
}
