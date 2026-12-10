// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get accTitle => 'Cuenta y copia de seguridad';

  @override
  String get accRowSignedOut => 'Haz una copia de tus datos';

  @override
  String get accHeroTitle => 'Mantén tus datos a salvo';

  @override
  String get accHeroBody =>
      'Petaly funciona sin cuenta y tus datos se quedan en este teléfono. Inicia sesión para guardar una copia privada y recuperarlo todo en un teléfono nuevo.';

  @override
  String get accPrivacy =>
      'Solo tu cuenta puede leer tu copia, y puedes borrarla cuando quieras.';

  @override
  String get accApple => 'Continuar con Apple';

  @override
  String get accGoogle => 'Continuar con Google';

  @override
  String get accOr => 'o';

  @override
  String get accEmailHint => 'Tu correo';

  @override
  String get accSendLink => 'Enviarme un enlace de acceso';

  @override
  String get accEmailInvalid => 'Escribe un correo válido.';

  @override
  String get accSentTitle => 'Revisa tu correo';

  @override
  String get accResend => 'Volver a enviar';

  @override
  String get accUseOther => 'Usar otro correo';

  @override
  String get accBackupTitle => 'Copia de seguridad';

  @override
  String get accNever => 'Aún sin copia';

  @override
  String get accSaving => 'Guardando copia…';

  @override
  String get accFailed =>
      'No se pudo guardar la copia. Revisa tu conexión e inténtalo de nuevo.';

  @override
  String get accAuto => 'Copia automática';

  @override
  String get accAutoHint => 'Unos segundos después de cada cambio.';

  @override
  String get accBackUpNow => 'Guardar copia ahora';

  @override
  String get accRestore => 'Restaurar copia';

  @override
  String get accRestoreTitle => '¿Restaurar tu copia?';

  @override
  String get accRestoreBody =>
      'Los datos de este teléfono se reemplazarán por la copia de tu cuenta.';

  @override
  String get accRestoreConfirm => 'Restaurar';

  @override
  String get accSignOut => 'Cerrar sesión';

  @override
  String get accSignOutHint => 'Tus datos se quedan en este teléfono.';

  @override
  String get accDelete => 'Eliminar cuenta';

  @override
  String get accDeleteTitle => '¿Eliminar tu cuenta?';

  @override
  String get accDeleteBody =>
      'Esto elimina para siempre tu cuenta y su copia. Los datos de este teléfono se quedan.';

  @override
  String get accDeleted => 'Tu cuenta se eliminó.';

  @override
  String get accSignedOutToast =>
      'Sesión cerrada. Tus datos siguen en este teléfono.';

  @override
  String get accRestored => 'Tu copia se ha restaurado.';

  @override
  String get accBackedUp => 'Copia guardada.';

  @override
  String get accChoiceTitle => 'Se encontró una copia';

  @override
  String get accUseBackup => 'Usar la copia';

  @override
  String get accKeepPhone => 'Conservar los datos de este teléfono';

  @override
  String get accKeepPhoneHint =>
      'La copia se reemplazará por los datos de este teléfono.';

  @override
  String get accErrUnavailable =>
      'Las cuentas no están disponibles en esta versión.';

  @override
  String get accErrOffline =>
      'No se puede conectar. Revisa tu internet e inténtalo de nuevo.';

  @override
  String get accErrFailed => 'Algo salió mal. Inténtalo de nuevo.';

  @override
  String get accCancel => 'Cancelar';

  @override
  String accSentBody(String email) {
    return 'Enviamos un enlace de acceso a $email. Ábrelo en este teléfono para iniciar sesión. Puede tardar un minuto.';
  }

  @override
  String accSignedInAs(String name) {
    return 'Sesión iniciada como $name';
  }

  @override
  String accLast(String time) {
    return 'Última copia: $time';
  }

  @override
  String accChoiceBody(String date) {
    return 'Tu cuenta tiene una copia del $date y este teléfono también tiene datos. ¿Cuáles quieres conservar?';
  }

  @override
  String get advTitle => 'Consejos del día';

  @override
  String get advSubtitle =>
      'Lecturas cortas y claras sobre tu ciclo y tu cuerpo.';

  @override
  String get advSearchHint => 'Buscar artículos';

  @override
  String get advClearSearch => 'Borrar búsqueda';

  @override
  String get advAll => 'Todos';

  @override
  String get advSaved => 'Guardados';

  @override
  String get advGettingStarted => 'Primeros pasos';

  @override
  String get advSeeAll => 'Ver todo';

  @override
  String advSeeAllIn(String section) {
    return 'Ver todo en $section';
  }

  @override
  String advFeatured(String category) {
    return 'Destacado · $category';
  }

  @override
  String advFeaturedLabel(String title) {
    return 'Destacado: $title';
  }

  @override
  String get advRead => 'Leer';

  @override
  String advReadingTime(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes min de lectura',
    );
    return '$_temp0';
  }

  @override
  String advReadingTimeLong(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minutos de lectura',
      one: '1 minuto de lectura',
    );
    return '$_temp0';
  }

  @override
  String advArticleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count artículos',
      one: '1 artículo',
    );
    return '$_temp0';
  }

  @override
  String advNoMatchTitle(String query) {
    return 'Ningún artículo coincide con «$query».';
  }

  @override
  String get advNoMatchHint =>
      'Prueba otra palabra, como cólicos, sueño u ovulación.';

  @override
  String get advSavedEmptyTitle => 'Aún no has guardado nada.';

  @override
  String get advSavedEmptyHint =>
      'Toca el marcador en la parte superior de cualquier artículo para guardarlo aquí para después.';

  @override
  String get advSaveArticle => 'Guardar artículo';

  @override
  String get advRemoveSaved => 'Quitar de guardados';

  @override
  String get advDoctorTitle => 'Cuándo ir al médico';

  @override
  String get advSources => 'Fuentes';

  @override
  String get advEducationNote =>
      'Solo educativo, no es consejo médico. Si algo te preocupa, habla con un médico o una enfermera.';

  @override
  String get advKeepReading => 'Sigue leyendo';

  @override
  String get advCatCycle => 'Tu ciclo';

  @override
  String get advCatPeriods => 'La regla';

  @override
  String get advCatSymptoms => 'Síntomas y cuerpo';

  @override
  String get advCatFertility => 'Fertilidad y buscar embarazo';

  @override
  String get advCatPregnancy => 'Embarazo: lo básico';

  @override
  String get advCatMind => 'Mente y ánimo';

  @override
  String get advCatNutrition => 'Nutrición y movimiento';

  @override
  String get advCatApp => 'Cómo usar Petaly';

  @override
  String get askTitle => 'Pregunta a Petaly';

  @override
  String get askIntro =>
      '¿Por qué te sientes así hoy? Respuestas basadas en tus propios registros.';

  @override
  String get askEducation => 'Solo información, no es consejo médico.';

  @override
  String get askSuggestToday => '¿Por qué me siento así hoy?';

  @override
  String get askSuggestTired => '¿Por qué estoy tan cansada?';

  @override
  String get askSuggestNormal => '¿Qué es normal durante mi ciclo?';

  @override
  String get askSuggestCravings => '¿Por qué tengo antojos antes de la regla?';

  @override
  String get askHint => 'Pregunta sobre tu cuerpo o tu ciclo…';

  @override
  String get askSend => 'Enviar';

  @override
  String get askThinking =>
      'Petaly está pensando… puede tardar hasta un minuto.';

  @override
  String get askConsentTitle => 'Antes de tu primera pregunta';

  @override
  String get askConsentBody =>
      'Para responder, Petaly envía tu pregunta y un resumen de tus registros (día y fase del ciclo, duración de tus ciclos y lo que registraste en los últimos 7 días, como flujo, síntomas, estados de ánimo y hábitos) a un servicio de IA de Google. Nunca tu nombre, tus notas, tu actividad sexual ni tu peso. Petaly no guarda nada. Las respuestas son solo informativas, no consejo médico.';

  @override
  String get askConsentAgree => 'Acepto';

  @override
  String get askConsentNotNow => 'Ahora no';

  @override
  String get askLimit =>
      'Has usado las preguntas gratis de hoy. Vuelve mañana.';

  @override
  String get askErrNotConfigured =>
      'El asistente aún no está listo. Inténtalo más tarde.';

  @override
  String get askErrBusy =>
      'Hay muchas preguntas ahora mismo. Inténtalo en un minuto.';

  @override
  String get askErrOffline =>
      'No se puede contactar con el asistente. Revisa tu conexión.';

  @override
  String get askErrFailed => 'Algo salió mal. Inténtalo de nuevo.';

  @override
  String get askNewChat => 'Nueva conversación';

  @override
  String get askNotSaved => 'Esta conversación no se guarda.';

  @override
  String askLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Te quedan $count preguntas gratis hoy',
      one: 'Te queda 1 pregunta gratis hoy',
    );
    return '$_temp0';
  }

  @override
  String get bdEnergy => 'Energía';

  @override
  String get bdSleep => 'Sueño';

  @override
  String get bdMood => 'Ánimo';

  @override
  String get bdFromLog => 'Según tu registro';

  @override
  String get bdEnergyV0 => 'Más baja';

  @override
  String get bdEnergyV1 => 'En aumento';

  @override
  String get bdEnergyV2 => 'En su punto alto';

  @override
  String get bdEnergyV3 => 'Más suave';

  @override
  String get bdSleepV0 => 'Necesita descanso';

  @override
  String get bdSleepV1 => 'Reparador';

  @override
  String get bdSleepV2 => 'Bastante estable';

  @override
  String get bdSleepV3 => 'Más ligero';

  @override
  String get bdMoodV0 => 'Más introspectiva';

  @override
  String get bdMoodV1 => 'Más luminosa';

  @override
  String get bdMoodV2 => 'Sociable';

  @override
  String get bdMoodV3 => 'Más sensible';

  @override
  String get bdEnergyB0 =>
      'Las hormonas están en su nivel más bajo durante la regla y muchas personas se sienten más lentas. Moverte con suavidad y comer alimentos ricos en hierro puede ayudar.';

  @override
  String get bdEnergyB1 =>
      'El estrógeno sube después de la regla. Muchas personas sienten más energía y concentración: buen momento para empezar cosas nuevas.';

  @override
  String get bdEnergyB2 =>
      'Alrededor de la ovulación el estrógeno llega a su pico. Muchas personas se sienten con más energía y más sociables.';

  @override
  String get bdEnergyB3 =>
      'La progesterona sube después de la ovulación. La energía suele bajar un poco, sobre todo los últimos días antes de la regla.';

  @override
  String get bdSleepB0 =>
      'Los cólicos y los cambios hormonales pueden alterar el sueño durante la regla. Acostarte antes y un poco de calor pueden ayudar.';

  @override
  String get bdSleepB1 =>
      'Muchas personas duermen bien en esta fase. Acostarte a la misma hora te ayuda a descansar mejor.';

  @override
  String get bdSleepB2 =>
      'El sueño suele ser estable alrededor de la ovulación. La luz de la mañana ayuda a mantener tu ritmo.';

  @override
  String get bdSleepB3 =>
      'La progesterona sube un poco la temperatura del cuerpo, así que el sueño puede ser más ligero antes de la regla. Un cuarto más fresco puede ayudar.';

  @override
  String get bdMoodB0 =>
      'Muchas personas necesitan más calma durante la regla. Es buen momento para bajar el ritmo y escucharte.';

  @override
  String get bdMoodB1 =>
      'El estrógeno en aumento suele mejorar el ánimo y la motivación. Fíjate en lo que te resulta fácil esta semana.';

  @override
  String get bdMoodB2 =>
      'Muchas personas se sienten más seguras y sociables alrededor de la ovulación.';

  @override
  String get bdMoodB3 =>
      'Los cambios hormonales pueden hacer que las emociones sean más intensas antes de la regla. Es habitual y pasa.';

  @override
  String get bdAskEnergy => '¿Por qué tengo esta energía hoy?';

  @override
  String get bdAskSleep => '¿Por qué cambia mi sueño durante el ciclo?';

  @override
  String get bdAskMood => '¿Por qué cambia mi ánimo durante el ciclo?';

  @override
  String get cvPredicted => 'Prevista';

  @override
  String get cvFertile => 'Fértil';

  @override
  String get cvMayStart => 'Puede empezar';

  @override
  String get cvEstimates =>
      'Los días previstos, la ventana fértil y la ovulación son estimaciones.';

  @override
  String get appName => 'Petaly';

  @override
  String get commonContinue => 'Continuar';

  @override
  String get commonDone => 'Listo';

  @override
  String get commonCancel => 'Cancelar';

  @override
  String get commonSave => 'Guardar';

  @override
  String get commonBack => 'Atrás';

  @override
  String get commonClose => 'Cerrar';

  @override
  String get commonSkipForNow => 'Omitir por ahora';

  @override
  String get commonGotIt => 'Entendido';

  @override
  String get commonTryAgain => 'Inténtalo de nuevo.';

  @override
  String get commonToday => 'Hoy';

  @override
  String get settingsLanguage => 'Idioma';

  @override
  String get settingsLanguageSystem => 'Idioma del teléfono';

  @override
  String get settingsLanguageSheetTitle => 'Elige tu idioma';

  @override
  String settingsLanguageSystemHint(String language) {
    return 'Sigue tu teléfono: $language';
  }

  @override
  String get logPrevDay => 'Día anterior';

  @override
  String get logNextDay => 'Día siguiente';

  @override
  String logCycleDay(int day) {
    return 'Día $day del ciclo';
  }

  @override
  String get logSearchHint => 'Buscar síntomas, ánimo, pruebas…';

  @override
  String get logSearchClear => 'Borrar búsqueda';

  @override
  String logNoMatch(String query) {
    return 'Nada coincide con «$query». Prueba otra palabra.';
  }

  @override
  String get logCategories => 'Categorías';

  @override
  String get logEdit => 'Editar';

  @override
  String get logEditCategories => 'Editar categorías';

  @override
  String get logSaveDay => 'Guardar el día';

  @override
  String get logSavedToday => 'Guardado para hoy.';

  @override
  String logSavedOn(String date) {
    return 'Guardado: $date.';
  }

  @override
  String get logSaveDayError =>
      'No se pudo guardar este día. Inténtalo de nuevo.';

  @override
  String get logSaveStorageError =>
      'No se pudo guardar. Puede que tu teléfono no tenga espacio. Libera algo de espacio e inténtalo de nuevo.';

  @override
  String get logCatPeriod => 'Regla';

  @override
  String get logCatMood => 'Estado de ánimo';

  @override
  String get logCatSymptoms => 'Síntomas';

  @override
  String get logCatDischarge => 'Flujo vaginal';

  @override
  String get logCatSex => 'Sexo y deseo sexual';

  @override
  String get logCatActivity => 'Actividad física';

  @override
  String get logCatTests => 'Pruebas';

  @override
  String get logCatPills => 'Pastillas';

  @override
  String get logCatWater => 'Agua';

  @override
  String get logCatWeight => 'Peso';

  @override
  String get logCatTemperature => 'Temperatura basal';

  @override
  String get logCatNotes => 'Notas';

  @override
  String get logKwPeriod => 'flujo inicio sangrado';

  @override
  String get logKwWater => 'beber vasos';

  @override
  String get logKwWeight => 'kg lb';

  @override
  String get logKwTemperature => 'temperatura corporal';

  @override
  String get logKwTests => 'ovulación embarazo prueba';

  @override
  String get logKwPills => 'añadir píldora anticonceptiva';

  @override
  String get logPeriodStarted => 'La regla empezó este día';

  @override
  String get logOvulationTest => 'Resultado de la prueba de ovulación';

  @override
  String get logPregnancyTest => 'Resultado de la prueba de embarazo';

  @override
  String get logWaterServing => '1 vaso = 250 ml';

  @override
  String get logWaterLess => 'Un vaso menos';

  @override
  String get logWaterMore => 'Un vaso más';

  @override
  String logWaterGoal(int goal) {
    String _temp0 = intl.Intl.pluralLogic(
      goal,
      locale: localeName,
      other: '/ $goal vasos',
      one: '/ 1 vaso',
    );
    return '$_temp0';
  }

  @override
  String logWaterValue(int count, int goal) {
    String _temp0 = intl.Intl.pluralLogic(
      goal,
      locale: localeName,
      other: '$count de $goal vasos',
      one: '$count de 1 vaso',
    );
    return '$_temp0';
  }

  @override
  String get logWeightPrompt => 'Registra tu peso';

  @override
  String get logWeightPicker => 'Tu peso';

  @override
  String get logTempPrompt => 'Registra tu temperatura';

  @override
  String get logClearWeight => 'Borrar el peso';

  @override
  String get logEditWeight => 'Editar el peso';

  @override
  String get logClearTemp => 'Borrar la temperatura basal';

  @override
  String get logEditTemp => 'Editar la temperatura basal';

  @override
  String get logUnitKg => 'kg';

  @override
  String get logUnitLb => 'lb';

  @override
  String get logBirthControl => 'Píldora anticonceptiva';

  @override
  String get logOtherPills => 'Otras pastillas';

  @override
  String get logAddPill => 'Añadir pastilla';

  @override
  String get logEditPills => 'Editar pastillas';

  @override
  String get logNotesHintToday => '¿Algo más sobre hoy?';

  @override
  String get logNotesHintDay => '¿Algo más sobre este día?';

  @override
  String get logLayoutHint =>
      'Arrastra para reordenar. Desactiva lo que no registres.';

  @override
  String logReorder(String category) {
    return 'Mover $category';
  }

  @override
  String get logAlwaysOn => 'Siempre visible';

  @override
  String logShowCategory(String category) {
    return 'Mostrar $category';
  }

  @override
  String get logResetDefault => 'Restablecer el orden';

  @override
  String get logPillsHint =>
      'Vitaminas, hierro, analgésicos… Añade los que tomas y márcalos en tu registro.';

  @override
  String get logPillName => 'Nombre de la pastilla';

  @override
  String get logPillDuplicate => 'Esta pastilla ya está en tu lista.';

  @override
  String get logNoPills => 'Aún no hay pastillas.';

  @override
  String logRemovePill(String pill) {
    return 'Quitar $pill';
  }

  @override
  String get remPatterns => 'Aviso de síntomas';

  @override
  String get remPatternsHint =>
      'La mañana en que un síntoma habitual podría volver (según tus patrones).';

  @override
  String get notifPatternBody =>
      'Sueles registrarlo en este momento del ciclo. Planea algo amable para ti hoy.';

  @override
  String get ciGood => '😊 Bien';

  @override
  String get ciOkay => '😐 Normal';

  @override
  String get ciLow => '😔 Baja';

  @override
  String notifPatternTitle(String symptom) {
    return '$symptom: podría volver hoy';
  }

  @override
  String get hlRowHint => 'Sueño, pasos y peso';

  @override
  String get hlIntro =>
      'Conéctate para ver tu sueño y tus pasos junto a tu ciclo, y añadir tu peso a tus registros automáticamente. Petaly solo lee estos datos. Se quedan en tu teléfono, salvo que actives la copia de seguridad de tu cuenta.';

  @override
  String get hlConnect => 'Conectar';

  @override
  String get hlConnected => 'Conectado';

  @override
  String get hlDisconnect => 'Desconectar';

  @override
  String get hlRevokeNote =>
      'Para quitar el acceso por completo, abre los ajustes de Salud del teléfono.';

  @override
  String get hlDenied =>
      'No se dio acceso. Puedes permitirlo en los ajustes de Salud del teléfono.';

  @override
  String get hlUnavailable =>
      'Los datos de salud no están disponibles en este teléfono. En Android, instala Health Connect.';

  @override
  String get hlCardTitle => 'Desde tus datos de salud';

  @override
  String get hlNoData => 'Aún no hay sueño ni pasos registrados hoy.';

  @override
  String hlSleep(int hours, int minutes) {
    return '$hours h $minutes min de sueño';
  }

  @override
  String hlSteps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pasos',
      one: '1 paso',
    );
    return '$_temp0';
  }

  @override
  String hlWeightsAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pesos añadidos a tus registros',
      one: '1 peso añadido a tus registros',
    );
    return '$_temp0';
  }

  @override
  String get ins2AvgCycle => 'Duración media del ciclo';

  @override
  String get ins2AvgPeriod => 'Duración media de la regla';

  @override
  String get ins2Variation => 'Variación del ciclo';

  @override
  String get ins2Regular => 'Regular';

  @override
  String get ins2Irregular => 'Irregular';

  @override
  String get ins2NeedMore => 'Faltan 3 ciclos';

  @override
  String get ins2InfoCycle =>
      'Un ciclo va del primer día de la regla al día anterior a la siguiente. En adultas, lo habitual es de 21 a 35 días, con pequeñas variaciones de un mes a otro.';

  @override
  String get ins2InfoPeriod =>
      'El sangrado suele durar de 2 a 7 días. Si dura más de 7 días o es muy abundante, conviene comentarlo con un médico.';

  @override
  String get ins2InfoVariation =>
      'La diferencia entre tu ciclo reciente más largo y el más corto. Hasta 7 días se considera regular. El estrés, los viajes, una enfermedad o cambios de peso pueden hacerlo variar.';

  @override
  String get ins2GotIt => 'Entendido';

  @override
  String get ins2Trends => 'Tendencia de los ciclos';

  @override
  String get ins2TrendEmpty =>
      'Registra 2 reglas para ver cómo cambia la duración de tu ciclo.';

  @override
  String get ins2Band => 'Rango habitual (21–35 días)';

  @override
  String get ins2LegOvulation => 'Ovulación';

  @override
  String get ins2Last3 => 'Últimos 3';

  @override
  String get ins2All => 'Todos';

  @override
  String get ins2History => 'Historial de ciclos';

  @override
  String get ins2Report => 'Informe para el médico';

  @override
  String get ins2ReportBody =>
      'Un resumen claro de tus ciclos y síntomas para compartir en tu próxima cita.';

  @override
  String get ins2ReportCta => 'Crear informe';

  @override
  String get ins2AskTitle => '¿Dudas sobre tu ciclo?';

  @override
  String get ins2AskBody =>
      'Petaly explica tus propios datos con palabras sencillas.';

  @override
  String get repPreview => 'Vista previa del informe';

  @override
  String get repShare => 'Compartir PDF';

  @override
  String get repTitle => 'Informe del ciclo';

  @override
  String get repSummary => 'Resumen';

  @override
  String get repCycles => 'Ciclos';

  @override
  String get repColStart => 'Inicio';

  @override
  String get repColCycle => 'Ciclo';

  @override
  String get repColPeriod => 'Regla';

  @override
  String get repInProgress => 'en curso';

  @override
  String get repSymptoms => 'Síntomas más registrados';

  @override
  String get repMoods => 'Estados de ánimo más registrados';

  @override
  String get repNone => 'Aún no hay registros.';

  @override
  String get repDisclaimer =>
      'Hecho con Petaly a partir de los registros de la usuaria. Las predicciones son estimaciones. Este informe no es un diagnóstico.';

  @override
  String get repNoData => 'Registra al menos una regla para crear un informe.';

  @override
  String get repError => 'No se pudo crear el informe. Inténtalo de nuevo.';

  @override
  String ins2Based(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Basado en $count ciclos registrados',
      one: 'Basado en 1 ciclo registrado',
      zero: 'Registra tus reglas para ver tus datos',
    );
    return '$_temp0';
  }

  @override
  String ins2VarDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days días',
      one: '1 día',
      zero: 'Sin variación',
    );
    return '$_temp0';
  }

  @override
  String ins2TrendAllIn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Tus últimos $count ciclos completos estuvieron dentro del rango habitual.',
      one: 'Tu último ciclo completo estuvo dentro del rango habitual.',
    );
    return '$_temp0';
  }

  @override
  String ins2TrendSomeOut(int out, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      out,
      locale: localeName,
      other:
          '$out de tus últimos $total ciclos estuvieron fuera del rango habitual. Si se repite, habla con un médico.',
      one:
          '1 de tus últimos $total ciclos estuvo fuera del rango habitual. Puede pasar; si se repite, habla con un médico.',
    );
    return '$_temp0';
  }

  @override
  String repCoverage(String from, String to) {
    return 'Periodo: $from – $to';
  }

  @override
  String repCreated(String date) {
    return 'Creado el $date';
  }

  @override
  String repFor(String name) {
    return 'Para $name';
  }

  @override
  String repTimesDays(int count, int from, int to) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count veces · días $from–$to del ciclo',
      one: '1 vez · día $from del ciclo',
    );
    return '$_temp0';
  }

  @override
  String get insCycleSetting => 'Duración del ciclo (ajuste)';

  @override
  String get iv3Typical => 'Tu ciclo típico';

  @override
  String get iv3Cycle => 'Ciclo';

  @override
  String get iv3Period => 'Regla';

  @override
  String get iv3Variation => 'Variación';

  @override
  String get iv3Glance => 'Tu ciclo de un vistazo';

  @override
  String get iv3GlanceNote =>
      'Según tu ciclo medio. Los días fértiles y la ovulación son estimaciones.';

  @override
  String get iv3ByPhase => 'Cómo te sientes a lo largo del ciclo';

  @override
  String get iv3ByPhaseSub =>
      'El estado de ánimo y el síntoma que más registras en cada fase, según tus propios registros.';

  @override
  String get iv3ByPhaseEmpty =>
      'Registra tu estado de ánimo o tus síntomas algunos días en cada fase para ver aquí tu propio patrón.';

  @override
  String get iv3NothingYet => 'Aún no hay registros';

  @override
  String get iv3AskPattern => 'Preguntar a Petaly sobre mi patrón';

  @override
  String get iv3AskPatternQ =>
      '¿Por qué me siento distinta en cada fase de mi ciclo?';

  @override
  String get iv3MostLogged => 'Lo más registrado';

  @override
  String get iv3Symptoms => 'Síntomas';

  @override
  String get iv3Moods => 'Ánimo';

  @override
  String get iv3More => 'Ir más allá';

  @override
  String get iv3TodayPin => 'Hoy';

  @override
  String iv3DaysUnit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'días',
      one: 'día',
    );
    return '$_temp0';
  }

  @override
  String get iv4Unlock => 'Ver con Premium';

  @override
  String get iv4MoodTitle => 'Tu ánimo en el tiempo';

  @override
  String get iv4Last30 => 'Últimos 30 días';

  @override
  String get iv4MoodEmpty =>
      'Registra tu ánimo algunos días para ver aquí tu curva.';

  @override
  String get iv4FeelTitle => 'Cuándo aparece lo que sientes';

  @override
  String get iv4FeelSub =>
      'Con qué frecuencia registraste cada uno en cada día de tu ciclo.';

  @override
  String get iv4Often => 'A menudo';

  @override
  String get iv4Rarely => 'Rara vez';

  @override
  String get iv4FeelEmpty =>
      'Registra ánimo o síntomas durante un ciclo para ver este gráfico.';

  @override
  String get iv4TimeTitle => 'Tus síntomas, ciclo a ciclo';

  @override
  String get iv4TimeSub =>
      'Cada marca es un día en que lo registraste, en tus últimos ciclos.';

  @override
  String get iv4TimeEmpty =>
      'Registra síntomas durante un ciclo para ver este gráfico.';

  @override
  String get iv4CycleDay => 'Día del ciclo';

  @override
  String get iv4Now => 'Ahora';

  @override
  String iv4Logs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count veces',
      one: '1 vez',
    );
    return '$_temp0';
  }

  @override
  String get lblMoodCalm => 'Tranquila';

  @override
  String get lblMoodHappy => 'Feliz';

  @override
  String get lblMoodEnergetic => 'Con energía';

  @override
  String get lblMoodLow => 'Decaída';

  @override
  String get lblMoodIrritable => 'Irritable';

  @override
  String get lblMoodAnxious => 'Ansiosa';

  @override
  String get lblMoodSensitive => 'Sensible';

  @override
  String get lblMoodSwings => 'Cambios de humor';

  @override
  String get lblSymNone => 'Todo bien';

  @override
  String get lblSymCramps => 'Calambres';

  @override
  String get lblSymHeadache => 'Dolor de cabeza';

  @override
  String get lblSymBloating => 'Hinchazón';

  @override
  String get lblSymFatigue => 'Cansancio';

  @override
  String get lblSymAcne => 'Acné';

  @override
  String get lblSymBackPain => 'Dolor de espalda';

  @override
  String get lblSymNausea => 'Náuseas';

  @override
  String get lblSymCravings => 'Antojos';

  @override
  String get lblSymTenderBreasts => 'Pechos sensibles';

  @override
  String get lblSymAbdominalPain => 'Dolor abdominal';

  @override
  String get lblSymInsomnia => 'Insomnio';

  @override
  String get lblSymDizziness => 'Mareos';

  @override
  String get lblSymDiarrhea => 'Diarrea';

  @override
  String get lblSymConstipation => 'Estreñimiento';

  @override
  String get lblSymJointPain => 'Dolor articular';

  @override
  String get lblFlowNone => 'Nada';

  @override
  String get lblFlowLight => 'Ligero';

  @override
  String get lblFlowMedium => 'Medio';

  @override
  String get lblFlowHeavy => 'Abundante';

  @override
  String get lblDisNone => 'Sin flujo';

  @override
  String get lblDisCreamy => 'Cremoso';

  @override
  String get lblDisWatery => 'Acuoso';

  @override
  String get lblDisSticky => 'Pegajoso';

  @override
  String get lblDisEggWhite => 'Clara de huevo';

  @override
  String get lblDisSpotting => 'Manchado';

  @override
  String get lblDisUnusual => 'Inusual';

  @override
  String get lblSexNone => 'Sin relaciones';

  @override
  String get lblSexProtected => 'Sexo con protección';

  @override
  String get lblSexUnprotected => 'Sexo sin protección';

  @override
  String get lblSexMasturbation => 'Masturbación';

  @override
  String get lblSexHighDrive => 'Libido alta';

  @override
  String get lblSexNeutralDrive => 'Libido normal';

  @override
  String get lblSexLowDrive => 'Libido baja';

  @override
  String get lblActNone => 'Sin ejercicio';

  @override
  String get lblActWalking => 'Caminar';

  @override
  String get lblActYoga => 'Yoga';

  @override
  String get lblActGym => 'Gimnasio';

  @override
  String get lblActRunning => 'Correr';

  @override
  String get lblActCycling => 'Ciclismo';

  @override
  String get lblActSwimming => 'Natación';

  @override
  String get lblActDancing => 'Baile';

  @override
  String get lblActTeamSports => 'Deportes de equipo';

  @override
  String get lblPillOnTime => 'Tomada a tiempo';

  @override
  String get lblPillLate => 'Tomada tarde';

  @override
  String get lblPillMissed => 'Olvidada';

  @override
  String get lblTestPositive => 'Positivo';

  @override
  String get lblTestNegative => 'Negativo';

  @override
  String get lblTestUnclear => 'No claro';

  @override
  String get lblTestFaintLine => 'Línea tenue';

  @override
  String get lblGoalTrack => 'Seguir mi ciclo';

  @override
  String get lblGoalBody => 'Entender mi energía';

  @override
  String get lblGoalTrying => 'Buscando embarazo';

  @override
  String get lblGoalPregnancy => 'Seguir mi embarazo';

  @override
  String get lblHealthTrack => 'Seguir mi ciclo';

  @override
  String get lblHealthSymptoms => 'Entender mis síntomas';

  @override
  String get lblHealthLearn => 'Aprender sobre mi salud';

  @override
  String get lblHealthPregnancy => 'Planificar un embarazo';

  @override
  String get lblFocusCycle => 'Seguimiento del ciclo';

  @override
  String get lblFocusSymptoms => 'Análisis de síntomas';

  @override
  String get lblFocusPregnancy => 'Mi embarazo';

  @override
  String get lblPatternRegular => 'Regular';

  @override
  String get lblPatternIrregular => 'Irregular';

  @override
  String get lblPatternNone => 'Sin regla por ahora';

  @override
  String get logCatOther => 'Otros';

  @override
  String get lblOthStress => 'Estrés';

  @override
  String get lblOthTravel => 'Viaje';

  @override
  String get lblOthMeditation => 'Meditación';

  @override
  String get lblOthJournaling => 'Escribir un diario';

  @override
  String get lblOthPelvic => 'Ejercicios de suelo pélvico';

  @override
  String get lblOthBreathing => 'Ejercicios de respiración';

  @override
  String get lblOthIllness => 'Enfermedad o lesión';

  @override
  String get lblOthAlcohol => 'Alcohol';

  @override
  String get lblOthPoorSleep => 'Dormí mal';

  @override
  String get logKwOther => 'hábitos estilo de vida';

  @override
  String get logViewChart => 'Ver gráfico';

  @override
  String get chartLast90 => 'Últimos 90 días';

  @override
  String get chartEmpty => 'Registra al menos 2 días para ver tu gráfico.';

  @override
  String get chartTempNote =>
      'Tras la ovulación, la temperatura suele subir unos 0,2–0,5 °C y se mantiene hasta la siguiente regla. Mídela cada mañana a la misma hora, antes de levantarte. No es un método anticonceptivo.';

  @override
  String get chartWeightNote =>
      'El peso puede subir un poco antes y durante la regla, sobre todo por líquidos. Mira la tendencia, no un solo día.';

  @override
  String get chartPeriodBand => 'Días de regla';

  @override
  String get patTitle => 'Patrones de mis síntomas';

  @override
  String get patCurrent => 'Actual';

  @override
  String get patLegPeriod => 'Regla';

  @override
  String get patLegFertile => 'Días fértiles';

  @override
  String get patLegLogged => 'Registrado';

  @override
  String get patAsk => 'Preguntar a Petaly';

  @override
  String get patEmptyTitle => 'Registra tus síntomas para:';

  @override
  String get patEmpty1 => 'Verlos a lo largo de tus ciclos';

  @override
  String get patEmpty2 => 'Detectar cuándo vuelven';

  @override
  String get patEmpty3 => 'Entenderlos con Petaly';

  @override
  String patPeriod(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other:
          'Lo registraste durante la regla en $count de tus últimos $total ciclos.',
    );
    return '$_temp0';
  }

  @override
  String patAfter(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other:
          'Lo registraste en los días después de la regla en $count de tus últimos $total ciclos.',
    );
    return '$_temp0';
  }

  @override
  String patFertile(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other:
          'Lo registraste alrededor de tu ventana fértil en $count de tus últimos $total ciclos.',
    );
    return '$_temp0';
  }

  @override
  String patBefore(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other:
          'Lo registraste entre tu ventana fértil y la siguiente regla en $count de tus últimos $total ciclos.',
    );
    return '$_temp0';
  }

  @override
  String patNotYet(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Registrado $count veces por ahora. Regístralo en 2 ciclos para ver un patrón.',
      one: 'Registrado 1 vez por ahora. Regístralo en 2 ciclos para ver un patrón.',
    );
    return '$_temp0';
  }

  @override
  String patQuestion(String symptom) {
    return 'Suelo registrar «$symptom» en el mismo momento de mi ciclo. ¿Por qué puede ser y qué ayuda?';
  }

  @override
  String patPage(int index, int total) {
    return '$index de $total';
  }

  @override
  String get msgFromLuma => 'De Petaly';

  @override
  String get msgEmpty =>
      'Petaly te escribirá aquí a lo largo de tu ciclo y cuando registres síntomas.';

  @override
  String get msgToday => 'Hoy';

  @override
  String get msgYesterday => 'Ayer';

  @override
  String get msgUnread => 'No leído';

  @override
  String get msgThPeriod => 'Ha llegado tu regla';

  @override
  String get msgThFollicular => 'Vuelve la energía';

  @override
  String get msgThFertile => 'Es tu ventana fértil';

  @override
  String get msgThOvulation => 'Es el momento de la ovulación';

  @override
  String get msgThLuteal => 'Tu fase lútea';

  @override
  String get msgSymAsk => '¿Qué tan fuerte es hoy?';

  @override
  String get msgMild => 'Leve';

  @override
  String get msgStrong => 'Fuerte';

  @override
  String get msgSevere => 'Muy fuerte';

  @override
  String get msgRespMild => 'Qué bien que sea leve. Esto suele ayudar:';

  @override
  String get msgRespStrong =>
      'Siento que hoy sea fuerte. Descansa si puedes. En la farmacia pueden aconsejarte un analgésico adecuado. Esto también suele ayudar:';

  @override
  String get msgRespSevere =>
      'Si es muy fuerte, repentino o distinto de lo habitual, contacta con un médico. Busca ayuda urgente si hay dolor intenso con fiebre, desmayo o sangrado muy abundante.';

  @override
  String get msgSymPreview =>
      'Una pregunta rápida y algunas ideas que pueden ayudar.';

  @override
  String get msgAskMore => 'Preguntar más a Petaly';

  @override
  String get msgThanks => 'Gracias';

  @override
  String get msgTyping => 'Petaly está escribiendo…';

  @override
  String get msgTipCramps =>
      'Calor en el bajo vientre, estiramientos suaves o un paseo corto pueden aliviar los cólicos.';

  @override
  String get msgTipHeadache =>
      'Bebe agua, descansa en un lugar tranquilo y con poca luz, y mantén comidas y sueño regulares.';

  @override
  String get msgTipBloating =>
      'Menos sal, comidas pequeñas, mucha agua y un paseo suave suelen ayudar con la hinchazón.';

  @override
  String get msgTipFatigue =>
      'Acuéstate un poco antes, come alimentos ricos en hierro como lentejas o espinacas, y toma luz natural.';

  @override
  String get msgTipAcne =>
      'Lava tu piel con suavidad dos veces al día, evita tocar los granos y elige productos no comedogénicos.';

  @override
  String get msgTipBackPain =>
      'El calor, los estiramientos suaves y cambiar a menudo de postura pueden aliviar el dolor de espalda.';

  @override
  String get msgTipNausea =>
      'Comer poco y a menudo, el jengibre y el aire fresco pueden ayudar. Busca ayuda médica si no toleras los líquidos.';

  @override
  String get msgTipCravings =>
      'Las comidas regulares con proteína y fibra mantienen la energía estable; un pequeño capricho también está bien.';

  @override
  String msgSymTitle(String symptom) {
    return '$symptom: un breve repaso';
  }

  @override
  String msgSymIntro(String symptom) {
    return '¡Hola! Registraste: $symptom. Veámoslo juntas.';
  }

  @override
  String get ncTitle => 'Notificaciones';

  @override
  String get ncNew => 'Nuevo';

  @override
  String get ncEarlier => 'Anteriores';

  @override
  String get ncUpcoming => 'Próximamente';

  @override
  String get ncEmpty => 'Estás al día.';

  @override
  String get ncReminderSettings => 'Ajustes de recordatorios';

  @override
  String get ncNoUpcoming =>
      'Activa los recordatorios para planificar tus registros y avisos del ciclo.';

  @override
  String ncNextPeriod(String date) {
    return 'Próxima regla (estimación): $date';
  }

  @override
  String ncNextFertile(String date) {
    return 'Ventana fértil desde el $date (estimación)';
  }

  @override
  String ncDailyAt(String time) {
    return 'Recordatorio diario a las $time';
  }

  @override
  String ncPillAt(String time) {
    return 'Recordatorio de la píldora a las $time';
  }

  @override
  String ncBellNew(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Notificaciones, $count nuevas',
      one: 'Notificaciones, 1 nueva',
      zero: 'Notificaciones',
    );
    return '$_temp0';
  }

  @override
  String get onbGetStarted => 'Empezar';

  @override
  String get onbIAgree => 'Acepto';

  @override
  String get onbGoToDashboard => 'Ir a mi panel';

  @override
  String get onbSkipDontRemember => 'No lo recuerdo';

  @override
  String get onbSkipNotSure => 'No estoy segura';

  @override
  String get onbSkipFeelGood => 'Hoy me siento bien';

  @override
  String get onbSaveError =>
      'No se pudieron guardar tus respuestas. Inténtalo de nuevo.';

  @override
  String get onbWelcomeTagline => 'Conoce tu cuerpo.\nAma tu camino.';

  @override
  String get onbWelcomeSubtitle =>
      'Sigue tu ciclo, entiende\ntu salud y siéntete genial.';

  @override
  String get onbPrivacyTitle => 'Tu cuerpo.\nTus datos.';

  @override
  String get onbPrivacySubtitle => 'Petaly está pensada para tu privacidad.';

  @override
  String get onbPrivacyFactPhone =>
      'Tus registros se guardan en este teléfono.';

  @override
  String get onbPrivacyFactShare =>
      'No se comparte nada salvo que preguntes al asistente, y antes te pedimos permiso.';

  @override
  String get onbPrivacyFactDelete => 'Borra todo cuando quieras en Ajustes.';

  @override
  String get onbPrivacyData =>
      'Acepto que Petaly trate mis datos de salud (regla, síntomas y notas) para que la app funcione para mí.';

  @override
  String get onbPrivacyEstimates =>
      'Entiendo que las predicciones son estimaciones, no consejo médico ni un método anticonceptivo.';

  @override
  String get onbAcceptAll => 'Aceptar todo';

  @override
  String get onbNameTitle => '¿Cómo quieres\nque te llamemos?';

  @override
  String get onbNameSubtitle => 'Opcional. Tu nombre se queda en la app.';

  @override
  String get onbNameHint => 'Nombre o apodo';

  @override
  String onbGreet(String name) {
    return '¡Qué gusto conocerte,\n$name!';
  }

  @override
  String get onbFocusTitle => '¿En qué quieres\ncentrarte?';

  @override
  String get onbFocusSubtitle => 'Puedes cambiarlo cuando quieras.';

  @override
  String get onbFocusCycle => 'Mi\nciclo';

  @override
  String get onbFocusSymptoms => 'Mis\nsíntomas';

  @override
  String get onbFocusPregnancy => 'Mi\nembarazo';

  @override
  String get onbGoalsTitle => '¿Cuáles son tus\nobjetivos de salud?';

  @override
  String get onbGoalsSubtitle => 'Elige lo que te importa.';

  @override
  String get onbGoalTrack => 'Seguir\nmi ciclo';

  @override
  String get onbGoalSymptoms => 'Entender\nmis síntomas';

  @override
  String get onbGoalLearn => 'Aprender sobre\nmi salud';

  @override
  String get onbGoalPregnancy => 'Planificar\nun embarazo';

  @override
  String get onbFeelingTitle => '¿Cómo te sientes\nal intentarlo?';

  @override
  String get onbFeelingSubtitle =>
      'Cualquier respuesta está bien. Nos ayuda a elegir el tono adecuado.';

  @override
  String get onbFeelingExcited => 'Ilusionada';

  @override
  String get onbFeelingExcitedDetail =>
      'Genial. Te mostraremos las estimaciones de tu ventana fértil y te explicaremos cada fase sobre la marcha.';

  @override
  String get onbFeelingUnsure => 'Un poco insegura';

  @override
  String get onbFeelingUnsureDetail =>
      'Es muy común. Lo mantendremos sencillo y te explicaremos qué significa cada día de tu ciclo.';

  @override
  String get onbFeelingWorried => 'Preocupada o estresada';

  @override
  String get onbFeelingWorriedDetail =>
      'No estás sola. El estrés es común cuando lo intentas. Petaly se centra en información clara y tranquila.';

  @override
  String get onbFeelingMixed => 'Un poco de todo';

  @override
  String get onbFeelingMixedDetail =>
      'Todo es válido. Puedes registrar cómo te sientes cada día y ver cómo cambia con tu ciclo.';

  @override
  String get onbTimingTitle => '¿Cuándo te gustaría\nquedarte embarazada?';

  @override
  String get onbTimingAsap => 'Lo antes posible';

  @override
  String get onbTimingNoRush => 'Sin prisa, solo aprendiendo';

  @override
  String get onbDurationTitle => '¿Cuánto tiempo llevas\nintentándolo?';

  @override
  String get onbDurationStarting => 'Acabo de empezar';

  @override
  String get onbDurationUnder3 => 'Menos de 3 meses';

  @override
  String get onbDuration3to6 => 'De 3 a 6 meses';

  @override
  String get onbDuration6to12 => 'De 6 a 12 meses';

  @override
  String get onbDurationOverYear => 'Más de un año';

  @override
  String get onbDueTitle => '¿Cuál es tu fecha\nprevista de parto?';

  @override
  String get onbDueSubtitle => 'La fecha que te dio tu médico\no tu matrona.';

  @override
  String get onbDuePlaceholder => 'Elige tu fecha de parto';

  @override
  String get onbDueSheetTitle => 'Tu fecha de parto';

  @override
  String get onbRegularTitle => '¿Tu ciclo es\nregular?';

  @override
  String get onbRegularSubtitle =>
      'Esto cambia cuánto confiamos\nen las estimaciones.';

  @override
  String get onbRegularRegularHint => 'Más o menos la misma duración cada vez';

  @override
  String get onbRegularRegularDetail =>
      'Genial. Podemos estimar tu próxima regla a partir de la duración de tu ciclo, y la estimación mejora a medida que registras.';

  @override
  String get onbRegularIrregularHint => 'La duración cambia más de unos días';

  @override
  String get onbRegularIrregularDetail =>
      'Al principio seremos prudentes con las predicciones y aprenderemos tu ritmo con las reglas que registres.';

  @override
  String get onbRegularNoneHint =>
      'Por ejemplo, tras dar a luz o con algunos medicamentos';

  @override
  String get onbRegularNoneDetail =>
      'No pasa nada. Puedes registrar cómo te sientes y añadir una regla cuando llegue.';

  @override
  String get onbLastTitle => '¿Cuándo empezó\ntu última regla?';

  @override
  String get onbLastSubtitle => 'Así podemos estimar\ntu próxima regla.';

  @override
  String get onbLastPlaceholder => 'Elige una fecha';

  @override
  String get onbLastSheetTitle => 'Primer día de tu última regla';

  @override
  String get onbPeriodLengthTitle => '¿Cuántos días\nte dura la regla?';

  @override
  String get onbPeriodLengthSubtitle =>
      'Cuenta los días con cualquier sangrado.';

  @override
  String get onbCycleLengthTitle => '¿Cuánto dura\ntu ciclo?';

  @override
  String get onbCycleLengthSubtitle =>
      'De media, un ciclo dura\nentre 21 y 35 días.';

  @override
  String get onbFeelTitle => '¿Cómo te sientes\nhoy?';

  @override
  String onbFeelTitleNamed(String name) {
    return '$name, ¿cómo te\nsientes hoy?';
  }

  @override
  String get onbFeelSubtitle =>
      'Elige los que quieras. Será tu primer registro.';

  @override
  String get onbRemindersTitle => '¿Quieres recibir\nrecordatorios suaves?';

  @override
  String get onbRemindersSubtitle =>
      'Mantente al tanto de tu ciclo\ny tu bienestar diario.';

  @override
  String get onbRemindersToggle => 'Activar notificaciones';

  @override
  String get onbRemindersFooter =>
      'Puedes cambiarlo cuando quieras\nen Ajustes.';

  @override
  String get onbAssistantTitle =>
      'Tus preguntas de salud,\nrespondidas con cariño.';

  @override
  String get onbAssistantSubtitle =>
      'Recibe explicaciones personalizadas\ne información fiable.';

  @override
  String get onbAskTry => 'Prueba a preguntar:';

  @override
  String get onbAskTired => '«¿Por qué estoy cansada?»';

  @override
  String get onbAskNormal => '«¿Qué es normal durante mi ciclo?»';

  @override
  String get onbAllSetTitle => '¡Todo listo!';

  @override
  String get onbAllSetBody =>
      'Te damos la bienvenida a Petaly.\nCuidemos de tu salud\njuntas.';

  @override
  String onbStepOf(int step, int total) {
    return 'Paso $step de $total';
  }

  @override
  String get onbFewerDays => 'Menos días';

  @override
  String get onbMoreDays => 'Más días';

  @override
  String onbDaysUnit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'días',
      one: 'día',
    );
    return '$_temp0';
  }

  @override
  String onbDaysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count días',
      one: '1 día',
    );
    return '$_temp0';
  }

  @override
  String get onbSplashOpening => 'Petaly se está abriendo';

  @override
  String get onbSplashTagline => 'Tu ciclo, explicado.';

  @override
  String get onbSplashErrorTitle => 'No se pudo abrir Petaly';

  @override
  String get onbSplashErrorBody =>
      'Tus registros siguen guardados en este teléfono. Inténtalo de nuevo y, si sigue pasando, reinicia el teléfono.';

  @override
  String get onbSplashTryAgain => 'Reintentar';

  @override
  String pwHeadlineTrial(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days días',
      one: '1 día',
    );
    return 'Prueba Petaly Premium gratis durante $_temp0';
  }

  @override
  String get pwNoPaymentToday => 'Hoy no pagas nada';

  @override
  String get pwTodayTitle => 'Hoy';

  @override
  String get pwTodayBody => 'Empieza tu acceso completo a Premium, gratis.';

  @override
  String get pwAnytimeTitle => 'Cuando quieras';

  @override
  String get pwAnytimeBody =>
      'Cancela en los ajustes de la App Store. No se cobra nada antes de que termine la prueba.';

  @override
  String pwChargeTitle(int day) {
    return 'Día $day';
  }

  @override
  String pwChargeBody(String rate) {
    return 'Tu suscripción empieza a $rate y se renueva automáticamente, salvo que canceles al menos 24 horas antes de que termine la prueba.';
  }

  @override
  String get pwIncluded => 'Qué incluye';

  @override
  String get pwBestValue => 'Mejor precio';

  @override
  String get pwPatternsLocked =>
      'Premium te muestra en qué momento del ciclo suelen volver tus síntomas.';

  @override
  String get pwPatternsUnlock => 'Ver mis patrones';

  @override
  String get pgTri1 => 'Primer trimestre';

  @override
  String get pgTri2 => 'Segundo trimestre';

  @override
  String get pgTri3 => 'Tercer trimestre';

  @override
  String get pgThisWeek => 'Esta semana';

  @override
  String get pgYourBaby => 'Tu bebé';

  @override
  String get pgYourBody => 'Tu cuerpo';

  @override
  String get pgTip => 'Consejo de la semana';

  @override
  String get pgWarnTitle => 'Cuándo pedir ayuda';

  @override
  String get pgWarn =>
      'Llama enseguida a tu médico o a tu maternidad si tienes sangrado, dolor fuerte de vientre, pérdida de líquido, dolor de cabeza intenso o visión borrosa, fiebre, o si tu bebé se mueve menos de lo normal.';

  @override
  String get pgPickWeek => 'Elige tu semana de embarazo';

  @override
  String get pgPickWeekHint =>
      'Calcularemos tu fecha prevista de parto. Puedes cambiarla cuando quieras.';

  @override
  String get pgUseDueDate => 'Sé mi fecha prevista de parto';

  @override
  String get pgSave => 'Guardar';

  @override
  String get pgEmptyTitle => 'Sigue tu embarazo semana a semana';

  @override
  String get pgEmptyBody =>
      'Añade tu semana actual o tu fecha prevista de parto para ver cómo crece tu bebé.';

  @override
  String get pgAdd => 'Añadir semana o fecha';

  @override
  String get pgChange => 'Cambiar semana o fecha';

  @override
  String get pgDetails => 'Ver esta semana';

  @override
  String get pgPast =>
      'Tu fecha prevista ya pasó. Si tu bebé ya llegó, ¡enhorabuena! Puedes cambiar tu objetivo en Ajustes.';

  @override
  String get pgUnitCm => 'cm';

  @override
  String get pgUnitG => 'g';

  @override
  String get pgUnitKg => 'kg';

  @override
  String get pgAbout => 'unos';

  @override
  String get pgFruitPoppySeed => 'una semilla de amapola';

  @override
  String get pgFruitSesameSeed => 'una semilla de sésamo';

  @override
  String get pgFruitLentil => 'una lenteja';

  @override
  String get pgFruitBlueberry => 'un arándano';

  @override
  String get pgFruitOlive => 'una aceituna';

  @override
  String get pgFruitCherry => 'una cereza';

  @override
  String get pgFruitStrawberry => 'una fresa';

  @override
  String get pgFruitChestnut => 'una castaña';

  @override
  String get pgFruitKiwi => 'un kiwi';

  @override
  String get pgFruitLemon => 'un limón';

  @override
  String get pgFruitPeach => 'un melocotón';

  @override
  String get pgFruitApple => 'una manzana';

  @override
  String get pgFruitAvocado => 'un aguacate';

  @override
  String get pgFruitPear => 'una pera';

  @override
  String get pgFruitBellPepper => 'un pimiento';

  @override
  String get pgFruitMango => 'un mango';

  @override
  String get pgFruitBanana => 'un plátano';

  @override
  String get pgFruitCarrot => 'una zanahoria';

  @override
  String get pgFruitSweetPotato => 'un boniato';

  @override
  String get pgFruitGrapefruit => 'un pomelo';

  @override
  String get pgFruitCorn => 'una mazorca de maíz';

  @override
  String get pgFruitBroccoli => 'un brócoli';

  @override
  String get pgFruitLettuce => 'una lechuga';

  @override
  String get pgFruitCucumber => 'un pepino';

  @override
  String get pgFruitEggplant => 'una berenjena';

  @override
  String get pgFruitSquash => 'una calabaza moscada';

  @override
  String get pgFruitCoconut => 'un coco';

  @override
  String get pgFruitPineapple => 'una piña';

  @override
  String get pgFruitCantaloupe => 'un melón cantalupo';

  @override
  String get pgFruitCabbage => 'una col';

  @override
  String get pgFruitPumpkin => 'una calabaza pequeña';

  @override
  String get pgFruitHoneydew => 'un melón verde';

  @override
  String get pgFruitRomaine => 'una lechuga romana';

  @override
  String get pgFruitWatermelon => 'una sandía pequeña';

  @override
  String get pgS0Baby =>
      'El diminuto embrión se instala en el revestimiento del útero. Empieza a formarse el tubo neural, futuro cerebro y médula espinal.';

  @override
  String get pgS0Body =>
      'Quizá notes un retraso de la regla, pechos sensibles, cansancio o cólicos leves. Un test de embarazo casero suele detectar ya la hormona.';

  @override
  String get pgS0Tip =>
      'Si aún no lo has hecho, empieza un suplemento diario de ácido fólico y pide una primera cita con tu médico o matrona.';

  @override
  String get pgS1Baby =>
      'El corazón empieza a latir y aparecen pequeños brotes que serán brazos y piernas. La cara empieza a tomar forma.';

  @override
  String get pgS1Body =>
      'Las náuseas, llamadas a menudo náuseas matutinas, pueden aparecer a cualquier hora. El cansancio y las ganas de orinar más a menudo también son comunes.';

  @override
  String get pgS1Tip =>
      'Comer poco y a menudo y tomar tentempiés secos puede aliviar las náuseas. Busca ayuda médica si no toleras los líquidos.';

  @override
  String get pgS2Baby =>
      'Se forman todos los órganos principales. Los dedos de manos y pies se separan, y el bebé hace pequeños movimientos que aún no notas.';

  @override
  String get pgS2Body =>
      'Tu cintura puede empezar a ensancharse. Las náuseas suelen aliviarse hacia el final del primer trimestre.';

  @override
  String get pgS2Tip =>
      'Pregunta por las pruebas de cribado del primer trimestre y la ecografía de datación.';

  @override
  String get pgS3Baby =>
      'Los huesos se endurecen y el bebé puede hacer gestos con la cara.';

  @override
  String get pgS3Body =>
      'Muchas personas tienen más energía en el segundo trimestre, y la barriga puede empezar a notarse.';

  @override
  String get pgS3Tip =>
      'El ejercicio suave y regular, como caminar o nadar, suele ser bueno para ti y tu bebé.';

  @override
  String get pgS4Baby =>
      'El bebé ya puede oír sonidos. Un vello fino y una capa protectora cubren su piel.';

  @override
  String get pgS4Body =>
      'Quizá notes los primeros movimientos, a menudo entre las semanas 16 y 22.';

  @override
  String get pgS4Tip =>
      'La ecografía morfológica de mitad del embarazo suele hacerse entre las semanas 18 y 22.';

  @override
  String get pgS5Baby =>
      'El bebé gana peso, alterna sueño y vigilia, y sus movimientos se hacen más fuertes.';

  @override
  String get pgS5Body =>
      'El dolor de espalda, los calambres en las piernas y el ardor de estómago pueden aparecer a medida que crece la barriga.';

  @override
  String get pgS5Tip =>
      'Dormir de lado, con una almohada entre las rodillas, puede ser más cómodo.';

  @override
  String get pgS6Baby =>
      'Los pulmones siguen desarrollándose y los ojos pueden abrirse y cerrarse. El bebé reacciona a la luz y al sonido.';

  @override
  String get pgS6Body =>
      'Puede que te falte el aire o notes los pies hinchados. Por estas semanas suele ofrecerse una prueba de glucosa.';

  @override
  String get pgS6Tip =>
      'A partir de la semana 28, aprende a conocer el patrón habitual de movimientos de tu bebé.';

  @override
  String get pgS7Baby =>
      'El bebé acumula grasa, que le ayudará a regular su temperatura después de nacer.';

  @override
  String get pgS7Body =>
      'Las contracciones de práctica pueden endurecer tu barriga de vez en cuando, y dormir puede costar más.';

  @override
  String get pgS7Tip =>
      'Empieza a pensar en tus preferencias para el parto y en quién te acompañará.';

  @override
  String get pgS8Baby =>
      'La mayoría de los órganos están maduros; los pulmones son de los últimos en terminar. Muchos bebés se colocan cabeza abajo.';

  @override
  String get pgS8Body =>
      'Es común notar presión en la parte baja del vientre y ganas frecuentes de orinar cuando el bebé baja.';

  @override
  String get pgS8Tip =>
      'Prepara la bolsa para el hospital y ten a mano los teléfonos importantes.';

  @override
  String get pgS9Baby =>
      'Desde la semana 37 se considera que el bebé está a término y listo para la vida fuera del útero.';

  @override
  String get pgS9Body =>
      'Atenta a las señales de parto: contracciones regulares que se hacen más fuertes o la rotura de aguas.';

  @override
  String get pgS9Tip =>
      'Descansa cuando puedas y llama a tu maternidad si crees que ha empezado el parto.';

  @override
  String get pgS10Baby =>
      'Pasar de la fecha prevista es común. El bebé sigue creciendo y se controla más de cerca.';

  @override
  String get pgS10Body =>
      'Tu equipo médico puede hablarte de controles adicionales y de cuándo plantear inducir el parto.';

  @override
  String get pgS10Tip =>
      'Sigue atenta a los movimientos y llama a tu maternidad enseguida si disminuyen.';

  @override
  String pgWeek(int week) {
    return 'Semana $week';
  }

  @override
  String pgWeekDay(int week, int day) {
    String _temp0 = intl.Intl.pluralLogic(
      day,
      locale: localeName,
      other: 'Semana $week, día $day',
      zero: 'Semana $week',
    );
    return '$_temp0';
  }

  @override
  String pgSizeOf(String fruit) {
    return 'Del tamaño de $fruit';
  }

  @override
  String pgDaysToGo(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Faltan $days días',
      one: 'Falta 1 día',
      zero: 'Es hoy',
    );
    return '$_temp0';
  }

  @override
  String pgDue(String date) {
    return 'Fecha prevista: $date';
  }

  @override
  String pgProgress(int week) {
    return '$week de 40 semanas';
  }

  @override
  String pgAskQ(int week) {
    return 'Estoy en la semana $week de embarazo. ¿Qué es normal sentir esta semana y qué puede ayudar?';
  }

  @override
  String get progSection => 'Programas de 7 días';

  @override
  String get progStart => 'Empezar el programa';

  @override
  String get progDoneButton => 'Marcar hoy como hecho';

  @override
  String get progDoneToday => 'Hecho por hoy. ¡Hasta mañana!';

  @override
  String get progComplete => '¡Programa completado! 🎉';

  @override
  String get progCompleteBody =>
      'Lo mantuviste 7 días. Quédate con lo que más te ayudó.';

  @override
  String get progStop => 'Dejar el programa';

  @override
  String get progAgain => 'Empezar de nuevo';

  @override
  String get progSleepName => 'Dormir mejor antes de la regla';

  @override
  String get progSleepDesc =>
      '7 pasos pequeños para noches más tranquilas y un sueño más profundo.';

  @override
  String get progSleepD1T => 'Fija una hora para desconectar';

  @override
  String get progSleepD1B =>
      'Elige un momento 30 minutos antes de dormir para bajar la luz y dejar las pantallas.';

  @override
  String get progSleepD2T => 'Fresco, oscuro, tranquilo';

  @override
  String get progSleepD2B =>
      'Esta noche deja tu habitación un poco más fresca y oscura. La temperatura corporal suele subir antes de la regla.';

  @override
  String get progSleepD3T => 'Toque de queda de cafeína';

  @override
  String get progSleepD3B =>
      'Nada de cafeína después de las 14 h hoy, y fíjate en cómo te duermes.';

  @override
  String get progSleepD4T => 'Un paseo corto al atardecer';

  @override
  String get progSleepD4B =>
      'Diez minutos de paseo suave al atardecer pueden ayudarte a dormir más profundamente.';

  @override
  String get progSleepD5T => 'Una cena rica en magnesio';

  @override
  String get progSleepD5B =>
      'Añade verduras de hoja, frutos secos o legumbres a la cena. A muchas personas les resulta relajante.';

  @override
  String get progSleepD6T => 'Escríbelo';

  @override
  String get progSleepD6B =>
      'Dedica cinco minutos a escribir las tareas de mañana para que tu mente descanse.';

  @override
  String get progSleepD7T => 'Mantén el ritmo';

  @override
  String get progSleepD7B =>
      'Acuéstate y levántate a la misma hora, incluso el fin de semana. ¡Has creado una rutina!';

  @override
  String get progPmsName => 'Aliviar el SPM de forma natural';

  @override
  String get progPmsDesc =>
      '7 días de pequeños hábitos para la semana antes de la regla.';

  @override
  String get progPmsD1T => 'Reconoce tus señales';

  @override
  String get progPmsD1B =>
      'Registra cómo te sientes hoy. Conocer tus señales es el primer paso.';

  @override
  String get progPmsD2T => 'Menos sal, más agua';

  @override
  String get progPmsD2B =>
      'Elige alimentos frescos en lugar de snacks salados y bebe agua durante el día para aliviar la hinchazón.';

  @override
  String get progPmsD3T => 'Muévete con suavidad';

  @override
  String get progPmsD3B =>
      'Veinte minutos de paseo, yoga o baile pueden mejorar el ánimo y aliviar los cólicos.';

  @override
  String get progPmsD4T => 'Comidas regulares';

  @override
  String get progPmsD4B =>
      'Haz comidas regulares con proteína y fibra para mantener estables la energía y los antojos.';

  @override
  String get progPmsD5T => 'Exhala el estrés';

  @override
  String get progPmsD5B =>
      'Prueba la respiración 4-7-8 durante dos minutos: inhala 4, mantén 7, exhala 8.';

  @override
  String get progPmsD6T => 'Calor y descanso';

  @override
  String get progPmsD6B =>
      'Planea una noche acogedora: una bebida caliente, una bolsa de calor y acostarte pronto.';

  @override
  String get progPmsD7T => 'Planifica';

  @override
  String get progPmsD7B =>
      'Apunta lo que más te ayudó esta semana y planéalo para los días antes de tu próxima regla.';

  @override
  String progDayOf(int day) {
    return 'Día $day de 7';
  }

  @override
  String get rcCard => 'Tu último ciclo en resumen';

  @override
  String get rcInRange => 'Está dentro del rango habitual de 21 a 35 días.';

  @override
  String get rcOutRange =>
      'Está fuera de los 21 a 35 días habituales. Puede pasar un ciclo así; si se repite, habla con un médico.';

  @override
  String get rcPeriodBody => 'Una regla suele durar de 2 a 7 días.';

  @override
  String get rcLoggedBody =>
      'Cada día que registras hace tus estimaciones y patrones más precisos.';

  @override
  String get rcMoodBody =>
      'El ánimo suele seguir a tus hormonas a lo largo del ciclo.';

  @override
  String get rcEndT => 'Lista para un nuevo ciclo';

  @override
  String get rcEndB =>
      'Tus estimaciones están actualizadas. Nos vemos en el próximo resumen.';

  @override
  String rcLengthT(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Tu ciclo duró $days días',
      one: 'Tu ciclo duró 1 día',
    );
    return '$_temp0';
  }

  @override
  String rcPeriodT(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Tu regla duró $days días',
      one: 'Tu regla duró 1 día',
    );
    return '$_temp0';
  }

  @override
  String rcLoggedT(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Registraste $days días',
      one: 'Registraste 1 día',
      zero: 'Ningún día registrado esta vez',
    );
    return '$_temp0';
  }

  @override
  String rcSymptomT(String symptom) {
    return 'Lo más registrado: $symptom';
  }

  @override
  String rcSymptomB(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Registrado $count veces. Pregunta a Petaly qué puede ayudar la próxima vez.',
      one: 'Registrado una vez. Pregunta a Petaly qué puede ayudar la próxima vez.',
    );
    return '$_temp0';
  }

  @override
  String rcMoodT(String mood) {
    return 'Tu estado de ánimo más común: $mood';
  }

  @override
  String get setTitle => 'Ajustes';

  @override
  String get setPremiumActive => 'Activo';

  @override
  String get setPremiumSoon =>
      'Próximamente · El seguimiento sigue siendo gratis';

  @override
  String get setManageSubscription => 'Gestionar suscripción';

  @override
  String get setPrivacyPolicy => 'Política de privacidad';

  @override
  String get setTerms => 'Condiciones de uso';

  @override
  String get setDefaultCycle => 'Duración del ciclo por defecto';

  @override
  String get setPeriodLength => 'Duración de la regla';

  @override
  String get setLengthsHint =>
      'Se usa hasta que registres 2 ciclos o más. Después se usa tu promedio real.';

  @override
  String get setDailyPlan => 'Plan diario';

  @override
  String get setTrackingGoal => 'Objetivo de seguimiento';

  @override
  String get setGoalRoutine => 'Crear una rutina diaria';

  @override
  String get setTimeToMove => 'Tiempo para moverte';

  @override
  String setMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String get setFoodPreference => 'Preferencia alimentaria';

  @override
  String get setFoodEverything => 'Todo';

  @override
  String get setFoodVegetarian => 'Vegetariana';

  @override
  String get setFoodVegan => 'Vegana';

  @override
  String get setEnergyMode => 'Modo energía';

  @override
  String get setEnergyModeHint =>
      'Planifica según tu registro diario y pausa las estimaciones del ciclo.';

  @override
  String get setRemindersAllOff => 'Todos desactivados';

  @override
  String setRemindersOn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count activados',
      one: '1 activado',
    );
    return '$_temp0';
  }

  @override
  String get setUnits => 'Unidades';

  @override
  String get setUnitsImperial => 'lb y °F';

  @override
  String get setUnitsMetric => 'kg y °C';

  @override
  String get setDataLocal => 'Tus datos se quedan en este teléfono';

  @override
  String get setDataLocalHint => 'No se sube ni se comparte nada.';

  @override
  String get setExport => 'Exportar mis datos';

  @override
  String get setExportHint =>
      'Una hoja de cálculo (CSV) y una copia completa (JSON).';

  @override
  String get setExportEmpty =>
      'Aún no hay nada que exportar. Primero registra un día.';

  @override
  String get setExportSubject => 'Mis datos de Petaly';

  @override
  String get setExportFailed =>
      'No se pudo abrir el menú para compartir. Inténtalo de nuevo.';

  @override
  String get setDeleteAll => 'Borrar todos mis datos';

  @override
  String get setDeleteTitle => '¿Borrar todo?';

  @override
  String get setDeleteBody =>
      'Esto borra todas las reglas, registros y ajustes de este teléfono. No se puede deshacer.';

  @override
  String get setDeleteConfirm => 'Borrar todo';

  @override
  String setFooter(String version) {
    return 'Petaly $version · Tus registros se guardan en este dispositivo.';
  }

  @override
  String get remTitle => 'Recordatorios';

  @override
  String get remIntro =>
      'Solo los que actives. Sin anuncios ni marketing, nunca.';

  @override
  String get remBlocked =>
      'Las notificaciones de Petaly están desactivadas. Actívalas en Ajustes del teléfono → Petaly → Notificaciones y vuelve a intentarlo.';

  @override
  String get remSectionCycle => 'Tu ciclo';

  @override
  String get remPregnancyPaused =>
      'Los recordatorios del ciclo están en pausa mientras sigues tu embarazo.';

  @override
  String get remPeriodSoon => 'Regla próxima';

  @override
  String remPeriodSoonHint(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days días antes de que pueda empezar',
      one: '1 día antes de que pueda empezar',
    );
    return '$_temp0';
  }

  @override
  String get remPeriodStart => '¿Te ha venido la regla?';

  @override
  String get remPeriodStartHint => 'El día más probable';

  @override
  String get remFertile => 'Ventana fértil';

  @override
  String get remFertileOff =>
      'Necesita estimaciones (el modo energía está activado)';

  @override
  String get remFertileHint => 'Cuando pueda empezar (estimación)';

  @override
  String get remCycleAt => 'Recordatorios del ciclo a las';

  @override
  String get remSectionDaily => 'Cada día';

  @override
  String get remDaily => 'Registro diario';

  @override
  String remAt(String time) {
    return 'A las $time';
  }

  @override
  String get remTime => 'Hora';

  @override
  String get remPill => 'Recordatorio de la píldora';

  @override
  String get remSectionPrivacy => 'Privacidad';

  @override
  String get remDiscreet => 'Texto discreto';

  @override
  String get remDiscreetHint => 'La pantalla de bloqueo nunca dice «regla».';

  @override
  String get remFooter =>
      'Los recordatorios se programan en este teléfono. No se envía nada a ningún servidor.';

  @override
  String get remPickTitle => 'Recordármelo a las';

  @override
  String remChangeTime(String label, String time) {
    return '$label $time. Cambiar';
  }

  @override
  String get remDaysBefore => 'Días antes';

  @override
  String get remOneLess => 'Un día menos';

  @override
  String get remOneMore => 'Un día más';

  @override
  String remPreviewLabel(String title, String body) {
    return 'Vista previa de la pantalla de bloqueo: $title. $body';
  }

  @override
  String get remNow => 'ahora';

  @override
  String get notifDailyTitle => '¿Cómo te sientes hoy?';

  @override
  String get notifDailyBody =>
      'Un registro de 10 segundos ayuda a Petaly a conocer tus patrones.';

  @override
  String get notifDailyQuiet => 'Es hora de tu registro.';

  @override
  String get notifPillTitle => 'Recordatorio de la píldora';

  @override
  String get notifPillBody => 'Es hora de tomar tu píldora.';

  @override
  String get notifPillQuiet => 'Tu recordatorio diario.';

  @override
  String get notifPeriodSoonTitle => 'Tu regla podría empezar pronto';

  @override
  String notifPeriodSoonBody(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other:
          'Podría empezar en aproximadamente $days días. Es una estimación basada en tus ciclos.',
      one: 'Podría empezar en aproximadamente 1 día. Es una estimación basada en tus ciclos.',
    );
    return '$_temp0';
  }

  @override
  String get notifGentle => 'Un recordatorio amable de Petaly.';

  @override
  String get notifPeriodStartTitle => '¿Te ha venido la regla?';

  @override
  String get notifPeriodStartBody =>
      'Regístralo en Petaly y tus estimaciones se actualizan al instante.';

  @override
  String get notifQuickCheckIn => 'Es hora de un registro rápido.';

  @override
  String get notifFertileTitle => 'Tu ventana fértil podría empezar hoy';

  @override
  String get notifFertileBody =>
      'Es una estimación, no un método anticonceptivo.';

  @override
  String get notifTrialTitle => 'Tu prueba gratuita termina en 2 días';

  @override
  String get notifTrialBody =>
      'Tu prueba gratuita termina en 2 días. No se te cobrará si cancelas antes.';

  @override
  String get notifTrialQuiet =>
      'Un recordatorio sobre tu cuenta. Abre Petaly para ver los detalles.';

  @override
  String get premTitle => 'Petaly Premium';

  @override
  String get premClose => 'Cerrar Premium';

  @override
  String get premHeadlineActive => 'Tu espacio para entenderte mejor';

  @override
  String get premHeadline => 'Un poco más de claridad,\ncon Petaly Premium';

  @override
  String get premFree =>
      'El seguimiento de tu ciclo sigue siendo gratis. Siempre.';

  @override
  String get premBenefitAi => 'Más espacio para tus preguntas';

  @override
  String get premBenefitAiDetail => 'Muchas más preguntas, cada día';

  @override
  String get premBenefitInsights => 'Una mirada más cercana a tus patrones';

  @override
  String get premBenefitInsightsDetail =>
      'Todo tu historial de ciclos y patrones de síntomas';

  @override
  String get premBenefitReport => 'Un momento para repasar tu semana';

  @override
  String get premBenefitReportDetail =>
      'Un resumen semanal con IA y un PDF para tu médico';

  @override
  String get premPlannedUsd => 'Planes previstos · USD';

  @override
  String get premPlannedTag => 'Previsto · USD';

  @override
  String get premYearly => 'Anual';

  @override
  String get premMonthly => 'Mensual';

  @override
  String premPerYear(String price) {
    return '$price/año';
  }

  @override
  String premPerMonth(String price) {
    return '$price/mes';
  }

  @override
  String premAboutMonthly(String price) {
    return 'unos $price/mes';
  }

  @override
  String premTrialYear(int days, String price) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days días',
      one: '1 día',
    );
    return 'Prueba gratuita de $_temp0, después $price/año. Cancela cuando quieras en Ajustes. Se renueva automáticamente salvo que canceles al menos 24 horas antes de que termine la prueba.';
  }

  @override
  String premRenewYear(String price) {
    return '$price/año. Se renueva automáticamente. Cancela cuando quieras en Ajustes.';
  }

  @override
  String premTrialMonth(int days, String price) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days días',
      one: '1 día',
    );
    return 'Prueba gratuita de $_temp0, después $price/mes. Cancela cuando quieras en Ajustes. Se renueva automáticamente salvo que canceles al menos 24 horas antes de que termine la prueba.';
  }

  @override
  String premRenewMonth(String price) {
    return '$price/mes. Se renueva automáticamente. Cancela cuando quieras en Ajustes.';
  }

  @override
  String premPlannedOffer(String price) {
    return 'Oferta anual prevista: prueba gratuita de 7 días, después $price/año. Cancela cuando quieras en Ajustes. La tienda confirma si cumples los requisitos.';
  }

  @override
  String get premSoon =>
      'No se pudieron cargar los planes. Revisa tu conexión e inténtalo de nuevo.';

  @override
  String get premActiveNote => 'Premium está activo en tu cuenta.';

  @override
  String get premActiveButton => 'Premium activo';

  @override
  String get premStartTrial => 'Empezar prueba gratuita';

  @override
  String get premContinue => 'Continuar con Premium';

  @override
  String get premRestore => 'Restaurar compras';

  @override
  String get premRestored => 'Compras restauradas.';

  @override
  String get premNoSubscription => 'No se encontró ninguna suscripción activa.';

  @override
  String get premTerms => 'Condiciones';

  @override
  String get premPrivacy => 'Privacidad';

  @override
  String get premLinkUnavailable =>
      'Esta página aún no está disponible. Inténtalo más tarde.';

  @override
  String get premErrProcessing =>
      'Tu compra aún se está procesando. Prueba a restaurar las compras en un momento.';

  @override
  String get premErrNotFound =>
      'No se encontró ninguna suscripción Premium activa para esta cuenta de la tienda.';

  @override
  String get premErrUnreachable =>
      'No se pudo conectar con la tienda. Revisa tu conexión e inténtalo de nuevo.';

  @override
  String get premErrPurchaseFailed =>
      'No se pudo completar la compra. Inténtalo de nuevo.';

  @override
  String get premErrRestoreFailed =>
      'No se pudieron restaurar las compras. Revisa tu conexión e inténtalo de nuevo.';

  @override
  String get premErrUnavailable =>
      'Las compras aún no están disponibles en este dispositivo. Inténtalo más tarde.';

  @override
  String get coreEstimate => 'Estimación';

  @override
  String get corePhasePeriod => 'Regla';

  @override
  String get corePhaseFollicular => 'Fase folicular';

  @override
  String get corePhaseFertile => 'Ventana fértil (estimación)';

  @override
  String get corePhaseOvulation => 'Ovulación (estimación)';

  @override
  String get corePhaseLuteal => 'Fase lútea';

  @override
  String get corePeriodStartQuestion => '¿Cuándo empezó tu regla?';

  @override
  String get coreSavedToday => 'Inicio de la regla guardado para hoy.';

  @override
  String coreSavedOn(String date) {
    return 'Inicio de la regla guardado para el $date.';
  }

  @override
  String get coreSavedOnTime =>
      'Guardado. Justo el día estimado. Predicciones actualizadas.';

  @override
  String coreSavedEarlier(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other:
          'Guardado. Llegó $days días antes de lo estimado. Predicciones actualizadas.',
      one: 'Guardado. Llegó 1 día antes de lo estimado. Predicciones actualizadas.',
    );
    return '$_temp0';
  }

  @override
  String coreSavedLater(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other:
          'Guardado. Llegó $days días después de lo estimado. Predicciones actualizadas.',
      one: 'Guardado. Llegó 1 día después de lo estimado. Predicciones actualizadas.',
    );
    return '$_temp0';
  }

  @override
  String get coreSaveFailed => 'No se pudo guardar. Inténtalo de nuevo.';

  @override
  String get coreChooseDate => 'Elige una fecha';

  @override
  String coreDateChange(String date) {
    return 'Fecha, $date. Cambiar';
  }

  @override
  String get corePrevMonth => 'Mes anterior';

  @override
  String get coreNextMonth => 'Mes siguiente';

  @override
  String get coreProgress => 'Progreso';

  @override
  String coreStep(int current, int total) {
    return 'Paso $current de $total';
  }

  @override
  String corePart(int current, int total) {
    return 'Parte $current de $total';
  }

  @override
  String coreDaysUnit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'días',
      one: 'día',
    );
    return '$_temp0';
  }

  @override
  String coreDaysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count días',
      one: '1 día',
    );
    return '$_temp0';
  }

  @override
  String get svViewProfile => 'Ver perfil';

  @override
  String get svAddName => 'Añade tu nombre';

  @override
  String get svExperienceTitle => 'Tu experiencia Petaly';

  @override
  String svModeChanged(String mode) {
    return 'Ahora: $mode';
  }

  @override
  String get svPremiumBody =>
      'Análisis más detallados y más respuestas. El seguimiento sigue siendo gratis.';

  @override
  String get svPremiumCta => 'Ver Premium';

  @override
  String get svSecCycle => 'Tu ciclo';

  @override
  String get svSecApp => 'App';

  @override
  String get svSecPrivacy => 'Privacidad y datos';

  @override
  String get svSecSubscription => 'Suscripción';

  @override
  String get svSecAbout => 'Ayuda e información';

  @override
  String get svCycleOvulation => 'Ciclo y ovulación';

  @override
  String svCycleSummary(int cycle, int period) {
    return 'Ciclo de $cycle días · regla de $period días';
  }

  @override
  String get svPrivacyHint => 'En este teléfono · exportar · borrar';

  @override
  String get svAbout => 'Acerca de Petaly';

  @override
  String svAboutHint(String version) {
    return 'Versión $version';
  }

  @override
  String get svProtectedTitle => 'Tus datos están protegidos';

  @override
  String get svProtectedBody =>
      'Tus registros se quedan en este teléfono. Sin anuncios, sin venta de datos, y puedes borrarlo todo cuando quieras.';

  @override
  String get svLearnMore => 'Más información';

  @override
  String get svProfileTitle => 'Perfil';

  @override
  String get svChooseAvatar => 'Elige una imagen';

  @override
  String get svAvatarInitial => 'Inicial';

  @override
  String get svNameLabel => 'Tu nombre';

  @override
  String get svNameHint => 'Nombre o apodo';

  @override
  String get svNameSaved => 'Nombre guardado.';

  @override
  String get svLifestyle => 'Estilo de vida';

  @override
  String get svLifestyleHint => 'Se usa para las ideas de tu plan diario.';

  @override
  String get svPrivacyTitle => 'Privacidad y datos';

  @override
  String get svFactPhone => 'Tus registros se guardan en este teléfono.';

  @override
  String get svFactNoAds => 'Sin anuncios ni seguimiento publicitario.';

  @override
  String get svFactConsent => 'Nada sale de tu teléfono sin preguntarte antes.';

  @override
  String get svFactDelete => 'Puedes borrarlo todo cuando quieras.';

  @override
  String get svLegal => 'Legal';

  @override
  String get svAboutBody =>
      'Petaly te ayuda a entender tu ciclo. Ofrece estimaciones e información, no consejo médico ni diagnóstico, y no es un método anticonceptivo. Si algo te preocupa, habla con un médico o una enfermera.';

  @override
  String get svLicenses => 'Licencias de código abierto';

  @override
  String get svCredits =>
      'Ilustraciones y algunos iconos: obras originales de Petaly. Iconos: Iconsax (MIT).';

  @override
  String get svPregnancyDueTitle => '¿Cuándo sales de cuentas?';

  @override
  String svAvatarPortrait(int n) {
    return 'Retrato $n';
  }

  @override
  String get svAiConsent => 'Asistente de IA';

  @override
  String get svAiConsentOn =>
      'Activado: tu pregunta y un resumen de tus registros se envían a Google cuando preguntas';

  @override
  String get svAiConsentOff =>
      'Desactivado: no se envía nada. Petaly te preguntará antes de tu próxima pregunta';

  @override
  String get shellToday => 'Hoy';

  @override
  String get shellCalendar => 'Calendario';

  @override
  String get shellInsights => 'Análisis';

  @override
  String get shellAdvice => 'Consejos';

  @override
  String get shellMessages => 'Mensajes';

  @override
  String get phasePeriod => 'Regla';

  @override
  String get phaseFollicular => 'Fase folicular';

  @override
  String get phaseFertile => 'Ventana fértil (estimación)';

  @override
  String get phaseOvulation => 'Ovulación (estimación)';

  @override
  String get phaseLuteal => 'Fase lútea';

  @override
  String get phaseShortFertile => 'Ventana fértil';

  @override
  String get phaseShortOvulation => 'Ovulación';

  @override
  String get phaseHintMenstruation =>
      'La energía suele bajar durante la regla. El descanso y el calor pueden aliviar los cólicos.';

  @override
  String get phaseHintFollicular =>
      'Muchas personas sienten más energía ahora que sube el estrógeno.';

  @override
  String get phaseHintFertile =>
      'Esta es tu ventana fértil estimada. No es un método anticonceptivo.';

  @override
  String get phaseHintOvulation =>
      'La ovulación podría ocurrir alrededor de hoy. Es una estimación, no un método anticonceptivo.';

  @override
  String get phaseHintLuteal =>
      'La energía suele bajar en los días antes de la regla. Acostarte antes puede ayudarte.';

  @override
  String get todayStatusEnergy => 'Organízate según tu energía';

  @override
  String get todayStatusNoData => 'Añade tu última regla para ver tu ciclo';

  @override
  String todayStatusPeriodDay(int day) {
    return 'Día $day de la regla';
  }

  @override
  String todayStatusRange(int from, int to) {
    String _temp0 = intl.Intl.pluralLogic(
      to,
      locale: localeName,
      other: 'Tu regla podría empezar en $from–$to días',
      one: 'Tu regla podría empezar en $from–$to día',
    );
    return '$_temp0';
  }

  @override
  String todayStatusInDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Tu regla podría empezar en $days días',
      one: 'Tu regla podría empezar en 1 día',
    );
    return '$_temp0';
  }

  @override
  String todaySubEstimatedFor(String date) {
    return 'Estimación: $date';
  }

  @override
  String get todaySubVaries =>
      'Tus ciclos varían, así que es una ventana, no una fecha.';

  @override
  String get todayStatusTomorrow => 'Tu regla podría empezar mañana';

  @override
  String get todayStatusToday => 'Regla prevista para hoy';

  @override
  String get todaySubExpectedToday =>
      'Es una estimación. Regístrala cuando empiece.';

  @override
  String get todayStatusAnyDay => 'Tu regla puede llegar cualquier día';

  @override
  String todaySubPastEstimate(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other:
          '$days días después de la estimación, aún dentro de tu ventana habitual.',
      one: '1 día después de la estimación, aún dentro de tu ventana habitual.',
    );
    return '$_temp0';
  }

  @override
  String todayStatusLate(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Tu regla lleva $days días de retraso sobre la estimación',
      one: 'Tu regla lleva 1 día de retraso sobre la estimación',
    );
    return '$_temp0';
  }

  @override
  String get todaySubLate =>
      'El estrés, los viajes o una enfermedad pueden retrasar la regla. Si podrías estar embarazada, un test te lo dirá.';

  @override
  String get todayEditPeriod => 'Editar regla';

  @override
  String get todayLogPeriodStart => 'Registrar inicio de regla';

  @override
  String get todayLogFeels => 'Registrar cómo te sientes';

  @override
  String get todaySymptoms => 'Síntomas';

  @override
  String get todayLogTest => 'Registrar test';

  @override
  String get todayDailyInsights => 'Mis claves del día';

  @override
  String get todayDailyGuides => 'Guías diarias';

  @override
  String get todayJournal => 'Mi diario';

  @override
  String get todayPatterns => 'Mis patrones';

  @override
  String get todayCycleHistory => 'Historial de ciclos';

  @override
  String get todayRingDay => 'Día';

  @override
  String get todaySettingsTooltip => 'Ajustes';

  @override
  String get todayOpenCalendar => 'Abrir calendario';

  @override
  String get todayEnergyToday => 'Energía de hoy';

  @override
  String get todayFutureSnack => 'Puedes registrar hoy o días anteriores.';

  @override
  String get todayFertileEst => 'Ventana fértil (est.)';

  @override
  String get todayOvulationEst => 'Ovulación (est.)';

  @override
  String get todayEstimatesOnly =>
      'Solo estimaciones. No es un método anticonceptivo.';

  @override
  String todayDayCount(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days días',
      one: '1 día',
    );
    return '$_temp0';
  }

  @override
  String get todayConfLearning => 'Aprendiendo';

  @override
  String get todayConfLow => 'Confianza baja';

  @override
  String get todayConfGood => 'Confianza buena';

  @override
  String get todayConfHigh => 'Confianza alta';

  @override
  String get todayNextPeriod => 'Próxima regla';

  @override
  String todayMostLikely(String date) {
    return 'Lo más probable: $date';
  }

  @override
  String todayNextSem(
    String from,
    String to,
    String likely,
    String confidence,
  ) {
    return 'Próxima regla probable entre el $from y el $to, lo más probable el $likely. $confidence.';
  }

  @override
  String get todayEnergyModeNote =>
      'El modo energía está activado, así que Hoy no muestra una fecha concreta.';

  @override
  String get todayHowEstimate => 'Cómo lo calculamos';

  @override
  String get todayHowLumaEstimates => 'Cómo calcula Petaly';

  @override
  String todayWhyLearning(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other:
          'Según la duración de ciclo que elegiste ($days días). Registra tu próxima regla y Petaly empezará a aprender tu ritmo.',
      one: 'Según la duración de ciclo que elegiste (1 día). Registra tu próxima regla y Petaly empezará a aprender tu ritmo.',
    );
    return '$_temp0';
  }

  @override
  String todaySpanRange(int from, int to) {
    String _temp0 = intl.Intl.pluralLogic(
      to,
      locale: localeName,
      other: '$from–$to días',
      one: '$from–$to día',
    );
    return '$_temp0';
  }

  @override
  String todayWhyVaries(int n, String span) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other:
          'Tus últimos $n ciclos duraron $span, así que la ventana es más amplia. Es habitual y se afinará a medida que registres.',
      one:
          'Tu último ciclo duró $span, así que la ventana es más amplia. Es habitual y se afinará a medida que registres.',
    );
    return '$_temp0';
  }

  @override
  String todayWhyFewBased(int n, String span) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Según $n ciclos registrados ($span).',
      one: 'Según 1 ciclo registrado ($span).',
    );
    return '$_temp0';
  }

  @override
  String todayWhyFewMore(int more) {
    String _temp0 = intl.Intl.pluralLogic(
      more,
      locale: localeName,
      other: 'Registra $more más para afinarla.',
      one: 'Registra 1 más para afinarla.',
    );
    return '$_temp0';
  }

  @override
  String todayWhySteady(int n, String span) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Según tus últimos $n ciclos ($span).',
      one: 'Según tu último ciclo ($span).',
    );
    return '$_temp0';
  }

  @override
  String get todayExpOwnTitle => 'A partir de tus propias reglas';

  @override
  String get todayExpOwnBody =>
      'Promediamos tus últimos 6 ciclos. Antes de eso, usamos la duración de ciclo que elegiste.';

  @override
  String get todayExpWindowTitle => 'Una ventana, no un solo día';

  @override
  String get todayExpWindowBody =>
      'Los ciclos se mueven unos días, así que mostramos los días en que es probable que empiece tu regla. Cuanto más varían tus ciclos, más amplia es.';

  @override
  String get todayExpSureTitle => 'Qué tan seguros estamos';

  @override
  String get todayExpSureBody =>
      'Aprendiendo: aún no hay un ciclo completo. Baja: 1–2 ciclos o ciclos muy variables. Buena y alta: 3 o más ciclos estables.';

  @override
  String get todayExpLearnTitle => 'Aprende a medida que registras';

  @override
  String get todayExpLearnBody =>
      'Cada regla que registras actualiza la ventana al instante.';

  @override
  String get todayExpDisclaimer =>
      'Solo estimaciones, no son consejo médico ni un método anticonceptivo.';

  @override
  String get todayPlanTitle => 'Tu plan del día';

  @override
  String get todayPlanEnergyQ => '¿Cómo está tu energía?';

  @override
  String get todayPlanLow => 'Baja';

  @override
  String get todayPlanSteady => 'Estable';

  @override
  String get todayPlanHigh => 'Alta';

  @override
  String todayPlanMove(int minutes) {
    return 'Moverse · $minutes min';
  }

  @override
  String get todayPlanMeal => 'Idea de comida';

  @override
  String get todayPlanCare => 'Autocuidado';

  @override
  String todayPlanSwap(String title) {
    return 'Cambiar: $title';
  }

  @override
  String get todayPlanStop => 'Para si algo te duele.';

  @override
  String get todayPlanUndone => 'Marcar como pendiente';

  @override
  String get todayPlanDone => 'Marcar como hecho';

  @override
  String get todayIdeaMoveStrollTitle => 'Un paseo tranquilo al aire libre';

  @override
  String get todayIdeaMoveStrollSteps =>
      'Elige una ruta llana. Camina a un ritmo relajado y baja el ritmo en los últimos minutos.';

  @override
  String get todayIdeaMoveChairTitle => 'Movilidad suave en una silla';

  @override
  String get todayIdeaMoveChairSteps =>
      'Siéntate cómoda, gira los hombros y haz círculos con los tobillos. Alterna marchas lentas sentada con pausas.';

  @override
  String get todayIdeaMoveLoopTitle => 'Una vuelta por tu barrio';

  @override
  String get todayIdeaMoveLoopSteps =>
      'Empieza caminando tranquila. Acelera hasta un ritmo cómodo y termina despacio.';

  @override
  String get todayIdeaMoveStretchTitle => 'Una pausa para estirar de pie';

  @override
  String get todayIdeaMoveStretchSteps =>
      'Marcha suavemente en el sitio. Alterna estiramientos laterales y estiramientos suaves de gemelos, con pausas entre movimientos.';

  @override
  String get todayIdeaMoveBriskTitle => 'Intervalos de caminata rápida';

  @override
  String get todayIdeaMoveBriskSteps =>
      'Camina suave para calentar. Alterna un minuto de paso rápido con un minuto de paso tranquilo. Enfría despacio.';

  @override
  String get todayIdeaMoveCircuitTitle => 'Un circuito en el salón';

  @override
  String get todayIdeaMoveCircuitSteps =>
      'Calienta marchando suave. Alterna levantarte de una silla, flexiones contra la pared y pasos laterales, descansando entre rondas.';

  @override
  String get todayIdeaMealChickpeaTitle => 'Bol de garbanzos al limón';

  @override
  String get todayIdeaMealChickpeaSteps =>
      'Enjuaga los garbanzos y corta el pepino en rodajas. Mezcla con arroz cocido, zumo de limón y aceite de oliva.';

  @override
  String get todayIdeaMealOatsTitle => 'Avena con crema de cacahuete';

  @override
  String get todayIdeaMealOatsSteps =>
      'Cuece la avena en agua a fuego lento hasta que esté suave. Añade crema de cacahuete y plátano en rodajas.';

  @override
  String get todayIdeaMealLentilTitle => 'Tostada de lentejas y tomate';

  @override
  String get todayIdeaMealLentilSteps =>
      'Calienta lentejas cocidas con tomate picado. Sírvelas sobre pan tostado y añade hierbas frescas.';

  @override
  String get todayIdeaMealAvocadoTitle => 'Tostada de aguacate y lima';

  @override
  String get todayIdeaMealAvocadoSteps =>
      'Machaca el aguacate con zumo de lima. Úntalo en una tostada y añade tomate en rodajas.';

  @override
  String get todayIdeaMealYogurtTitle => 'Bol de yogur con frutos rojos';

  @override
  String get todayIdeaMealYogurtSteps =>
      'Pon yogur natural en un bol. Añade frutos rojos, avena y un poco de canela.';

  @override
  String get todayIdeaMealTunaTitle => 'Wrap de atún y pepino';

  @override
  String get todayIdeaMealTunaSteps =>
      'Mezcla atún en lata con zumo de limón y aceite de oliva. Añade pepino en rodajas y enróllalo en una tortilla.';

  @override
  String get todayIdeaCareOutsideTitle => 'Un minuto tranquilo al aire libre';

  @override
  String get todayIdeaCareOutsideSteps =>
      'Sal fuera o siéntate junto a una ventana. Fíjate en tres sonidos a tu alrededor y relaja los hombros.';

  @override
  String get todayIdeaCareEveningTitle => 'Prepara una noche tranquila';

  @override
  String get todayIdeaCareEveningSteps =>
      'Elige una hora para desconectar. Ten a mano algo reconfortante para leer y baja una luz cercana.';

  @override
  String get todayIdeaCarePauseTitle => 'Una pausa entre tareas';

  @override
  String get todayIdeaCarePauseSteps =>
      'Deja el móvil a un lado, siéntate cómoda y date un minuto antes de empezar la siguiente tarea.';

  @override
  String get todayPregJournal => 'Tu diario de embarazo';

  @override
  String get todayPregDueToday => 'Tu fecha prevista de parto es hoy';

  @override
  String get todayPregTimeline => 'Tu embarazo paso a paso';

  @override
  String todayPregDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Faltan $days días para tu fecha prevista',
      one: 'Falta 1 día para tu fecha prevista',
    );
    return '$_temp0';
  }

  @override
  String todayPregDueDate(String date) {
    return 'Fecha prevista de parto · $date';
  }

  @override
  String get todayPregDueHelp => 'Fecha prevista de parto';

  @override
  String get todayPregAddDue => 'Añadir fecha prevista de parto';

  @override
  String get todayPregEditDue => 'Editar fecha prevista';

  @override
  String get todayPregClear => 'Borrar fecha';

  @override
  String get calGoToday => 'Ir a hoy';

  @override
  String get calMonth => 'Mes';

  @override
  String get calYear => 'Año';

  @override
  String get calPrevMonth => 'Mes anterior';

  @override
  String get calNextMonth => 'Mes siguiente';

  @override
  String get calPrevYear => 'Año anterior';

  @override
  String get calNextYear => 'Año siguiente';

  @override
  String get calPredictionsUpdated => 'Predicciones actualizadas';

  @override
  String get calSaveError =>
      'No se pudieron guardar los días de tu regla. Inténtalo de nuevo.';

  @override
  String get calLegendPredicted => 'Regla prevista';

  @override
  String get calLegendPossible => 'Puede empezar (ventana amplia)';

  @override
  String get calPredictedEst => 'Regla prevista (estimación)';

  @override
  String calCycleDay(int day) {
    return 'Día $day del ciclo';
  }

  @override
  String get calPeriodStarted => 'Inicio de la regla';

  @override
  String calFlow(String flow) {
    return 'Flujo: $flow';
  }

  @override
  String calOvulationTest(String result) {
    return 'Test de ovulación: $result';
  }

  @override
  String calPregnancyTest(String result) {
    return 'Test de embarazo: $result';
  }

  @override
  String calWater(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vasos de agua',
      one: '1 vaso de agua',
    );
    return '$_temp0';
  }

  @override
  String get calFutureEmpty => 'Podrás registrar este día cuando llegue.';

  @override
  String get calNothingLogged => 'No hay síntomas ni actividades registrados.';

  @override
  String get calLogDay => 'Registrar este día';

  @override
  String get calEditDay => 'Editar este día';

  @override
  String get calStatPeriodDays => 'Días de regla registrados';

  @override
  String get calStatCycles => 'Ciclos registrados';

  @override
  String get calNoDataBanner =>
      'Registra tu última regla para ver las predicciones.';

  @override
  String get calTapDays => 'Toca los días en que tuviste la regla.';

  @override
  String calDaysSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count días seleccionados',
      one: '1 día seleccionado',
    );
    return '$_temp0';
  }

  @override
  String get calSaving => 'Guardando…';

  @override
  String get calFooterHint =>
      'Toca un día para editarlo. Los días futuros aún no se pueden registrar.';

  @override
  String get calSemSeparator => ', ';

  @override
  String get calSemLogged => 'regla registrada';

  @override
  String get calSemPredicted => 'regla prevista';

  @override
  String get calSemPossible => 'la regla puede empezar';

  @override
  String get calSemFertile => 'ventana fértil estimada';

  @override
  String get calSemOvulation => 'ovulación estimada';

  @override
  String get calSemToday => 'hoy';

  @override
  String get calSemHasLog => 'con registro';

  @override
  String get calSemUnavailable => 'no disponible';

  @override
  String get insNeeds3 => 'Faltan 3 ciclos';

  @override
  String get insVeryRegular => 'Muy regular';

  @override
  String get insFairlyRegular => 'Bastante regular';

  @override
  String get insIrregular => 'Irregular';

  @override
  String get insAvgCycle => 'Ciclo medio';

  @override
  String get insPeriodSetting => 'Duración de la regla (ajuste)';

  @override
  String get insAvgPeriod => 'Duración media de la regla';

  @override
  String get insCyclesLogged => 'Ciclos registrados';

  @override
  String get insRegularity => 'Regularidad';

  @override
  String insUnitDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'días',
      one: 'día',
    );
    return '$_temp0';
  }

  @override
  String get insLog2 => 'Registra 2 reglas para ver la duración de tu ciclo.';

  @override
  String get insUntilThen =>
      'Hasta entonces, las cifras de arriba vienen de tus ajustes.';

  @override
  String get insTopSymptoms => 'Síntomas más registrados';

  @override
  String get insSymptomsEmpty =>
      'Registra tus síntomas unos días para ver patrones.';

  @override
  String get insTopMoods => 'Estados de ánimo más registrados';

  @override
  String get insMoodsEmpty =>
      'Registra tu estado de ánimo unos días para ver patrones.';

  @override
  String insDaySoFar(int day) {
    return 'Día $day por ahora';
  }

  @override
  String get insYourCycles => 'Tus ciclos';

  @override
  String get insShowFewer => 'Ver menos';

  @override
  String get insSeeAll => 'Ver todo';

  @override
  String get insDashHint =>
      'Cada raya es un día. Las rayas rosa oscuro son días de regla.';

  @override
  String insSemPeriodDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count días de regla',
      one: '1 día de regla',
    );
    return '$_temp0';
  }

  @override
  String get insPeriodLength => 'Duración de la regla';

  @override
  String insPeriodsLast(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Tu regla dura $days días de media',
      one: 'Tu regla dura 1 día de media',
    );
    return '$_temp0';
  }

  @override
  String get msgReview => 'Revisa tu registro';

  @override
  String get msgReviewSub =>
      'Abre el estado de ánimo y los síntomas que registraste hoy.';

  @override
  String get msgCheckin => 'Tu registro diario';

  @override
  String get msgCheckinSub => 'Registra cómo te sientes hoy.';

  @override
  String get msgCalendar => 'Tu calendario del ciclo';

  @override
  String get msgCalendarSub => 'Consulta días anteriores y edita un registro.';

  @override
  String get msgGuides => 'Guías para tu día';

  @override
  String get msgGuidesSub =>
      'Lee sobre tu calendario, el movimiento y las comidas.';

  @override
  String get tdAskDefault => '¿Por qué te sientes así hoy? Pregunta a Petaly';

  @override
  String get tdAskPeriodQ =>
      '¿Qué puede ayudarme a sentirme mejor durante la regla?';

  @override
  String get tdLogSymptoms => 'Registra tus síntomas';

  @override
  String get tdLoggedToday => 'Registrado hoy';

  @override
  String get tdSymptomsToExpect => 'Síntomas que pueden aparecer';

  @override
  String get tdChanceTitle => 'Probabilidad de embarazo hoy';

  @override
  String get tdChanceLow => 'Baja';

  @override
  String get tdChanceMedium => 'Media';

  @override
  String get tdChanceHigh => 'Alta';

  @override
  String get tdChanceLowBody =>
      'Estás fuera de tu ventana fértil estimada. La probabilidad es menor, pero nunca cero.';

  @override
  String get tdChanceHighBody =>
      'Estás en tu ventana fértil estimada. Los espermatozoides viven hasta 5 días y el óvulo, cerca de 1 día tras la ovulación.';

  @override
  String get tdStEstimateT => 'Solo una estimación';

  @override
  String get tdStEstimateB =>
      'Estos días se estiman a partir de tus registros y pueden fallar. Petaly no es un método anticonceptivo.';

  @override
  String get tdStMen1T => 'Durante la regla';

  @override
  String get tdStMen1B =>
      'Los cólicos, el cansancio y el dolor lumbar son comunes los primeros días, mientras el útero elimina su revestimiento.';

  @override
  String get tdStMen2T => 'Lo que puede ayudar';

  @override
  String get tdStMen2B =>
      'Calor en el vientre, movimiento suave, suficiente agua y alimentos ricos en hierro como lentejas o espinacas.';

  @override
  String get tdStMen3T => 'Cuándo ir al médico';

  @override
  String get tdStMen3B =>
      'Si empapas una compresa o un tampón cada hora durante varias horas, tienes un dolor intenso o te mareas, consulta a un médico.';

  @override
  String get tdStFol1T => 'Vuelve la energía';

  @override
  String get tdStFol1B =>
      'El estrógeno sube después de la regla. Muchas personas se sienten más ligeras, centradas y sociables.';

  @override
  String get tdStFol2T => 'Piel y ánimo';

  @override
  String get tdStFol2B =>
      'En esta fase la piel suele verse más limpia y el ánimo más estable.';

  @override
  String get tdStFol3T => 'Aprovéchalo';

  @override
  String get tdStFol3B =>
      'Buen momento para empezar un hábito nuevo o un entrenamiento más intenso, si te apetece.';

  @override
  String get tdStFer1T => 'Tus días fértiles';

  @override
  String get tdStFer1B =>
      'El flujo puede volverse más claro y resbaladizo, y el deseo puede aumentar.';

  @override
  String get tdStFer2T => 'Pequeñas señales';

  @override
  String get tdStFer2B =>
      'Algunas notan una leve hinchazón, sensibilidad en los pechos o una punzada breve a un lado del bajo vientre.';

  @override
  String get tdStOvu1T => 'Alrededor de la ovulación';

  @override
  String get tdStOvu1B =>
      'Se libera un óvulo. Algunas sienten una punzada breve a un lado del bajo vientre.';

  @override
  String get tdStOvu2T => 'Señales del cuerpo';

  @override
  String get tdStOvu2B =>
      'Es común un flujo claro y elástico, y después la temperatura corporal sube un poco.';

  @override
  String get tdStLut1T => 'Antes de la regla';

  @override
  String get tdStLut1B =>
      'La progesterona sube y luego ambas hormonas bajan. Son comunes la hinchazón, los antojos, los pechos sensibles y los cambios de ánimo.';

  @override
  String get tdStLut2T => 'Lo que puede ayudar';

  @override
  String get tdStLut2B =>
      'Comidas regulares, menos sal y cafeína, buen descanso y movimiento suave pueden aliviar el SPM.';

  @override
  String get tdStLut3T => 'Cuándo ir al médico';

  @override
  String get tdStLut3B =>
      'Si los cambios de ánimo son muy fuertes o afectan tu día a día, habla con un médico. Hay ayuda.';

  @override
  String get tdStoryClose => 'Cerrar';

  @override
  String get tdStoryNext => 'Siguiente';

  @override
  String get tdStoryPrev => 'Anterior';

  @override
  String get tdStoryAsk => 'Preguntar a Petaly';

  @override
  String get tdMyCycles => 'Mis ciclos';

  @override
  String get tdPrevCycle => 'Duración del ciclo anterior';

  @override
  String get tdPrevPeriod => 'Duración de la regla anterior';

  @override
  String get tdNormal => 'Normal';

  @override
  String get tdOutside => 'Fuera del rango habitual';

  @override
  String get tdRangesNote =>
      'Rangos habituales: ciclo de 21 a 35 días, regla de 2 a 7 días. Solo información, no un diagnóstico.';

  @override
  String get tdCyclesEmpty =>
      'Registra dos reglas para ver aquí la duración de tu ciclo.';

  @override
  String get tdLogPast => 'Registrar reglas pasadas';

  @override
  String tdAskSymptom(String symptom) {
    return '¿$symptom hoy? Pregunta a Petaly por qué';
  }

  @override
  String tdAskSymptomQ(String symptom) {
    return 'Hoy registré: $symptom. ¿Por qué puede ser y qué puede ayudar?';
  }

  @override
  String tdAskPeriod(int day) {
    return '¿Día $day de tu regla? Pregunta a Petaly qué ayuda';
  }

  @override
  String tdStoryOf(int index, int total) {
    return 'Historia $index de $total';
  }

  @override
  String get tdGreetMorning => 'Buenos días';

  @override
  String get tdGreetAfternoon => 'Buenas tardes';

  @override
  String get tdGreetEvening => 'Buenas noches';

  @override
  String tdGreetName(String greeting, String name) {
    return '$greeting, $name';
  }

  @override
  String get tdNoteTitle => 'La nota de Petaly';

  @override
  String get tdFeelTitle => '¿Cómo te sientes hoy?';

  @override
  String get tdFeelSaved => 'Guardado para hoy';

  @override
  String get tdAskWhy => 'Pregúntale a Petaly por qué';

  @override
  String get tdAskPill => 'Pregúntale a Petaly lo que quieras';

  @override
  String tdCycleDay(int day) {
    return 'Día $day del ciclo';
  }

  @override
  String get tdPhaseTrack => 'Las fases de tu ciclo';

  @override
  String get tdPhPeriod => 'Regla';

  @override
  String get tdPhFollicular => 'Folicular';

  @override
  String get tdPhOvulation => 'Ovulación';

  @override
  String get tdPhLuteal => 'Lútea';

  @override
  String get ttcFertileTitle => 'Tu ventana fértil está abierta';

  @override
  String get ttcFertileBody =>
      'Son tus mejores días para intentarlo. Los test de ovulación pueden mostrar el pico hormonal 24 a 36 horas antes de ovular.';

  @override
  String get ttcSoonBody =>
      'Empieza los test de ovulación unos días antes, a la misma hora cada día.';

  @override
  String get ttcTestInBody =>
      'Los test son más fiables desde el día en que te toca la regla, salvo que llegue antes.';

  @override
  String get ttcTestNow => 'Ya puedes hacerte un test de embarazo';

  @override
  String get ttcTestNowBody =>
      'Te toca la regla. La mayoría de los test son fiables desde hoy, y la orina de la mañana da el resultado más claro.';

  @override
  String get ttcPositiveTitle => '¿Un test de embarazo positivo?';

  @override
  String get ttcPositiveBody =>
      '¡Enhorabuena! Incluso una línea tenue suele indicar embarazo. Pide cita para confirmarlo y deja que Petaly siga tu embarazo.';

  @override
  String get ttcSwitch => 'Cambiar a modo embarazo';

  @override
  String get ttcLogOvu => 'Registrar test de ovulación';

  @override
  String get ttcLogPreg => 'Registrar test de embarazo';

  @override
  String get ttcStripTitle => 'Lee tu test de ovulación';

  @override
  String get ttcStripHint =>
      'Desliza hasta que la línea de test se parezca a la de tu tira.';

  @override
  String get ttcControl => 'Línea de control';

  @override
  String get ttcTestLine => 'Línea de test';

  @override
  String get ttcStripNeg => 'Más clara que la línea de control: negativo.';

  @override
  String get ttcStripClose =>
      'Casi igual de oscura: puede que empiece tu pico. Repite el test más tarde hoy.';

  @override
  String get ttcStripPos =>
      'Igual de oscura o más: positivo. La ovulación es probable en las próximas 24 a 36 horas.';

  @override
  String get ttcStripDone => 'Listo';

  @override
  String get ttcReadStrip => 'Leer mi tira';

  @override
  String ttcSoonTitle(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Ventana fértil en $days días',
      one: 'Ventana fértil mañana',
    );
    return '$_temp0';
  }

  @override
  String ttcTestIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Test de embarazo en $days días',
      one: 'Test de embarazo mañana',
    );
    return '$_temp0';
  }

  @override
  String ttcTests(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count test de ovulación este ciclo',
      one: '1 test de ovulación este ciclo',
      zero: 'Ningún test de ovulación este ciclo',
    );
    return '$_temp0';
  }

  @override
  String ttcLhPositive(String date) {
    return 'Positivo el $date. La ovulación suele llegar en 1 a 2 días (estimación).';
  }

  @override
  String get wrTitle => 'Tu informe semanal';

  @override
  String get wrLockedBody =>
      'Cada semana, Petaly lee tus registros y escribe un breve resumen personal: qué cambió, qué destacó y un consejo para la semana siguiente.';

  @override
  String get wrCreate => 'Escribir mi informe';

  @override
  String get wrWriting => 'Petaly está escribiendo tu informe…';

  @override
  String get wrNotEnough =>
      'Registra al menos 2 días esta semana para recibir tu informe.';

  @override
  String get wrUpdate => 'Actualizar el informe';

  @override
  String get wrNote =>
      'Escrito por IA a partir de tus registros. Solo información, no consejo médico.';

  @override
  String wrWeekOf(String date) {
    return 'Semana del $date';
  }

  @override
  String get wgEmpty => 'Abre Petaly para registrar tu regla';

  @override
  String get wgUpdate => 'Abre Petaly para actualizar';

  @override
  String get wgPeriodToday => 'La regla puede empezar hoy';

  @override
  String get wgDiscreetToday => 'Próximo: hoy';

  @override
  String get wgEnergy => 'Organiza tu día según tu energía';

  @override
  String get wgName => 'Tu ciclo hoy';

  @override
  String get wgDescription =>
      'Día del ciclo, fase y próxima regla de un vistazo.';

  @override
  String wgDay(int day) {
    return 'Día $day';
  }

  @override
  String wgPeriodIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Regla en $days días',
      one: 'Regla en 1 día',
    );
    return '$_temp0';
  }

  @override
  String wgDiscreetIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Próximo en $days días',
      one: 'Próximo en 1 día',
    );
    return '$_temp0';
  }

  @override
  String wgPeriodDay(int day) {
    return 'Regla · día $day';
  }

  @override
  String wgLate(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Regla con $days días de retraso',
      one: 'Regla con 1 día de retraso',
    );
    return '$_temp0';
  }
}
