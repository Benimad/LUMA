// The Advice library in Spanish. Same ids, order, categories, art, sources
// and related links as `articles.dart`. Education only, never diagnosis.

import 'package:cycle_app/features/advice/data/article.dart';

const _nhs = 'NHS';
const _acog = 'ACOG';
const _mayo = 'Mayo Clinic';
const _owh = "Office on Women's Health";
const _who = 'WHO';
const _cdc = 'CDC';
const _fda = 'FDA';

/// Every article in Spanish, in the same order as the English list.
const List<Article> articlesEs = [
  // ---------------------------------------------------------------- cycle
  Article(
    id: 'cycle-phases',
    title: "Las cuatro fases de tu ciclo",
    category: ArticleCategory.cycle,
    summary:
        "Tu ciclo es mucho más que tu regla. Esto es lo que hace tu cuerpo en "
        "cada fase y por qué puedes sentirte distinta de una semana a otra.",
    emoji: 'blossom',
    sections: [
      ArticleSection(
        paragraphs: [
          "Un ciclo menstrual empieza el primer día de tu regla y termina el "
              "día antes de la siguiente. Durante ese tiempo, las hormonas "
              "estrógeno y progesterona suben y bajan. Esos cambios están "
              "detrás de muchos de los altibajos que notas en tu cuerpo y en "
              "tu estado de ánimo.",
        ],
      ),
      ArticleSection(
        heading: "Fase menstrual",
        paragraphs: [
          "Es tu regla. El revestimiento del útero se desprende porque no ha "
              "comenzado un embarazo. Los niveles hormonales están bajos, así "
              "que algunas personas se sienten cansadas o necesitan descansar "
              "más. El sangrado suele durar entre 2 y 7 días.",
        ],
      ),
      ArticleSection(
        heading: "Fase folicular",
        paragraphs: [
          "La fase folicular también empieza el día 1 y dura hasta la "
              "ovulación. El estrógeno sube poco a poco mientras madura un "
              "óvulo en uno de los ovarios, y el revestimiento del útero "
              "vuelve a formarse. Muchas personas notan más energía a medida "
              "que avanza esta fase.",
        ],
      ),
      ArticleSection(
        heading: "Ovulación",
        paragraphs: [
          "Hacia la mitad del ciclo, un pico de hormona luteinizante (LH) "
              "hace que un ovario libere un óvulo. El óvulo puede ser "
              "fecundado durante aproximadamente un día. Algunas personas "
              "sienten una punzada en un lado de la parte baja del vientre o "
              "notan un flujo transparente y elástico.",
        ],
      ),
      ArticleSection(
        heading: "Fase lútea",
        paragraphs: [
          "Después de la ovulación, la progesterona sube para preparar el "
              "útero para un posible embarazo. Si no comienza un embarazo, "
              "ambas hormonas bajan y empieza tu regla. Es durante esta bajada "
              "cuando pueden aparecer síntomas premenstruales como hinchazón, "
              "sensibilidad en los pechos o bajo estado de ánimo.",
        ],
      ),
      ArticleSection(
        heading: "Cada ciclo es un poco diferente",
        paragraphs: [
          "La duración de las fases varía de una persona a otra y de un mes a "
              "otro. La fase folicular es la que más cambia, por eso las "
              "fechas de ovulación de una app son siempre estimaciones. "
              "Registrar cómo te sientes te ayuda a ver tu propio patrón con "
              "el tiempo.",
        ],
      ),
    ],
    doctorNote:
        "Habla con un médico si tus reglas cambian mucho de repente, si "
        "desaparecen durante 3 meses o más y no estás embarazada, o si "
        "sangras entre reglas o después de tener relaciones sexuales.",
    sources: [
      ArticleSource(_owh, 'Your menstrual cycle'),
      ArticleSource(_nhs, 'Periods and fertility in the menstrual cycle'),
      ArticleSource(_mayo, "Menstrual cycle: What's normal, what's not"),
    ],
    related: ['cycle-normal', 'fertile-window', 'mood-cycle'],
  ),
  Article(
    id: 'cycle-normal',
    title: "¿Qué se considera un ciclo normal?",
    category: ArticleCategory.cycle,
    summary:
        "Veintiocho días es un promedio, no una regla. Conoce los rangos "
        "habituales de duración del ciclo, duración de la regla y flujo.",
    emoji: 'regular',
    sections: [
      ArticleSection(
        paragraphs: [
          "Quizá hayas oído que un ciclo dura 28 días. Esa cifra es solo un "
              "promedio. Los ciclos sanos tienen duraciones diversas, y el "
              "tuyo puede cambiar un poco de un mes a otro.",
        ],
      ),
      ArticleSection(
        heading: "Los rangos habituales",
        bullets: [
          "Duración del ciclo: en la mayoría de las personas adultas, entre "
              "unos 21 y 35 días, contando desde el primer día de una regla "
              "hasta el primer día de la siguiente.",
          "En los primeros años después de la primera regla, los ciclos "
              "pueden ser más largos y menos regulares. Esto suele "
              "estabilizarse con el tiempo.",
          "Duración de la regla: normalmente de 2 a 7 días.",
          "Variación: es habitual una diferencia de unos días entre ciclos.",
        ],
      ),
      ArticleSection(
        heading: "Flujo y color",
        paragraphs: [
          "El flujo suele ser más abundante los dos primeros días y más "
              "ligero después. La sangre puede ser rojo vivo, rojo oscuro o "
              "marrón, sobre todo al principio o al final de la regla. Los "
              "coágulos pequeños pueden ser normales en los días de más flujo.",
        ],
      ),
      ArticleSection(
        heading: "Por qué ayuda llevar un registro",
        paragraphs: [
          "Lo más importante es lo que es normal para ti. Cuando registras tus "
              "reglas durante unos meses, es más fácil notar un cambio real y "
              "describirlo con claridad si alguna vez hablas con un médico o "
              "una enfermera.",
        ],
      ),
    ],
    doctorNote:
        "Consulta a un médico si tus ciclos suelen durar menos de 21 días o "
        "más de 35, si una regla dura más de 7 días, si tus reglas "
        "desaparecen durante 3 meses o más, o si sangras entre reglas, "
        "después de tener relaciones sexuales o después de la menopausia.",
    sources: [
      ArticleSource(_nhs, 'Periods'),
      ArticleSource(_acog, 'Abnormal Uterine Bleeding'),
      ArticleSource(_mayo, "Menstrual cycle: What's normal, what's not"),
    ],
    related: ['cycle-irregular', 'period-heavy', 'cycle-phases'],
  ),
  Article(
    id: 'cycle-irregular',
    title: "Por qué tu ciclo cambia de un mes a otro",
    category: ArticleCategory.cycle,
    summary:
        "Que la regla se adelante o se retrase es habitual. Estas son algunas "
        "razones cotidianas por las que tu ciclo puede variar, y las señales "
        "que conviene revisar.",
    emoji: 'irregular',
    sections: [
      ArticleSection(
        paragraphs: [
          "Tu ciclo responde a lo que ocurre en tu vida y en tu cuerpo. Una "
              "regla que llega unos días antes o después de vez en cuando no "
              "suele ser motivo de preocupación.",
        ],
      ),
      ArticleSection(
        heading: "Razones habituales",
        bullets: [
          "Estrés, viajes o cambios de rutina, que pueden retrasar la "
              "ovulación.",
          "Cambios grandes de peso, de alimentación o de ejercicio.",
          "Una enfermedad, incluso un resfriado fuerte.",
          "Empezar, dejar o cambiar un anticonceptivo hormonal.",
          "La lactancia.",
          "Los años después de la primera regla y los años antes de la "
              "menopausia (perimenopausia).",
          "Un embarazo. Si has tenido relaciones sexuales y tu regla se "
              "retrasa, una prueba de embarazo es un buen primer paso.",
        ],
      ),
      ArticleSection(
        heading: "Cuando puede ser otra cosa",
        paragraphs: [
          "Algunas afecciones pueden hacer que los ciclos sean irregulares, "
              "como el síndrome de ovario poliquístico (SOP) o los problemas "
              "de tiroides. Solo un médico puede comprobarlo. Es útil llevar "
              "las fechas que has registrado.",
        ],
      ),
      ArticleSection(
        heading: "Lo que puede mostrar tu registro",
        paragraphs: [
          "Un mes poco habitual dice poco. Varios meses de registros muestran "
              "si tu ciclo varía un poco o cambia mucho. Además, cuando tus "
              "ciclos varían, las predicciones de Petaly se convierten en "
              "estimaciones con un margen más amplio.",
        ],
      ),
      ArticleSection(
        heading: "Un buen hábito",
        paragraphs: [
          "Registra el inicio de cada regla, aunque se adelante o se retrase. "
              "Con el tiempo, Petaly puede mostrarte el rango en el que suelen "
              "caer tus ciclos.",
        ],
      ),
    ],
    doctorNote:
        "Consulta a un médico si tus reglas desaparecen durante 3 meses o más "
        "y no estás embarazada, si la duración de tus ciclos cambia mucho de "
        "un mes a otro, si sangras entre reglas o después de tener relaciones "
        "sexuales, o si además notas más vello, acné o cambios de peso que no "
        "puedes explicar.",
    sources: [
      ArticleSource(_nhs, 'Irregular periods'),
      ArticleSource(_nhs, 'Stopped or missed periods'),
      ArticleSource(_owh, 'Period problems'),
    ],
    related: ['stress-cycle', 'cycle-normal', 'pregnancy-signs'],
  ),

  // -------------------------------------------------------------- periods
  Article(
    id: 'period-cramps',
    title: "Dolores menstruales: por qué aparecen",
    category: ArticleCategory.periods,
    summary:
        "Los dolores menstruales son habituales, pero no deberían frenar tu "
        "vida. Qué los causa, qué ayuda a muchas personas y cuándo hacerte "
        "una revisión.",
    emoji: 'cramps',
    sections: [
      ArticleSection(
        paragraphs: [
          "El dolor de regla es uno de los motivos más comunes por los que la "
              "gente busca consejo. A menudo empieza justo antes del sangrado "
              "o al comenzar, y suele ser más fuerte el primer o el segundo "
              "día.",
        ],
      ),
      ArticleSection(
        heading: "Por qué ocurre",
        paragraphs: [
          "Durante la regla, el útero se contrae para ayudar a desprender su "
              "revestimiento. Unas sustancias llamadas prostaglandinas "
              "provocan estas contracciones. Niveles más altos pueden causar "
              "dolores más fuertes, que se notan en la parte baja del "
              "vientre, la espalda o los muslos.",
        ],
      ),
      ArticleSection(
        heading: "Lo que ayuda a muchas personas",
        bullets: [
          "Calor en el vientre o la espalda, como una bolsa de agua caliente "
              "o un baño caliente.",
          "Movimiento suave, como caminar, estirarte o hacer yoga.",
          "Descansar y darte un masaje suave en la parte baja del vientre.",
          "Analgésicos sin receta. En la farmacia te pueden decir cuál te "
              "conviene y cómo tomarlo de forma segura.",
        ],
      ),
      ArticleSection(
        heading: "Un dolor que no es habitual",
        paragraphs: [
          "A veces las reglas dolorosas están relacionadas con afecciones como "
              "la endometriosis o los miomas. Algunas señales son un dolor que "
              "empeora con el tiempo, un dolor que dura más allá de la regla o "
              "dolor durante las relaciones sexuales. Vale la pena hablarlo "
              "con un médico, no aguantarlo sin más.",
        ],
      ),
      ArticleSection(
        heading: "Registra tu dolor",
        paragraphs: [
          "Registrar los dolores y su intensidad te ayuda a ver si el dolor se "
              "mantiene igual, mejora o empeora con los meses. Es información "
              "útil para compartir con un médico.",
        ],
      ),
    ],
    doctorNote:
        "Consulta a un médico si el dolor te impide ir a clase, al trabajo o "
        "hacer tus actividades diarias, si los analgésicos no te ayudan, si "
        "el dolor es nuevo o va a peor, o si además tienes dolor durante las "
        "relaciones sexuales, fiebre o un flujo vaginal poco habitual.",
    sources: [
      ArticleSource(_nhs, 'Period pain'),
      ArticleSource(_acog, 'Dysmenorrhea: Painful Periods'),
      ArticleSource(_mayo, 'Menstrual cramps'),
    ],
    related: ['period-heavy', 'move-cycle', 'period-pms'],
  ),
  Article(
    id: 'period-heavy',
    title: "¿Cuánto es demasiado abundante?",
    category: ArticleCategory.periods,
    summary:
        "Las reglas abundantes son frecuentes y a menudo tienen tratamiento. "
        "Unas señales sencillas pueden ayudarte a saber si tu flujo es más "
        "abundante de lo habitual.",
    emoji: 'drop',
    sections: [
      ArticleSection(
        paragraphs: [
          "Es difícil saber cómo es una regla abundante cuando solo conoces la "
              "tuya. El sangrado menstrual abundante es frecuente y conviene "
              "conocer sus señales, porque puede dejarte cansada y con el "
              "hierro bajo.",
        ],
      ),
      ArticleSection(
        heading: "Señales de que tu flujo puede ser abundante",
        bullets: [
          "Empapar una compresa o un tampón cada hora durante varias horas "
              "seguidas.",
          "Necesitar dos productos a la vez o tener que cambiarte por la "
              "noche.",
          "Expulsar coágulos del tamaño de una moneda o más grandes.",
          "Una regla que dura más de 7 días.",
          "Organizar tus días en función de la regla, o mancharte la ropa.",
          "Sentirte muy cansada o con falta de aire durante la regla.",
        ],
      ),
      ArticleSection(
        heading: "Posibles causas",
        paragraphs: [
          "A veces no hay una causa clara. Otras veces, las reglas abundantes "
              "están relacionadas con miomas, pólipos, endometriosis, un "
              "trastorno de la coagulación, problemas de tiroides o algunos "
              "tipos de anticonceptivos. Un médico puede estudiarlo y "
              "explicarte las opciones.",
        ],
      ),
      ArticleSection(
        heading: "Registrarlo ayuda",
        paragraphs: [
          "Registrar el nivel de flujo cada día da una imagen más clara que la "
              "memoria. Puede ayudarte a explicar lo que te pasa en una "
              "consulta.",
        ],
      ),
      ArticleSection(
        heading: "No tienes que aguantarlo",
        paragraphs: [
          "Mucha gente cree que las reglas abundantes son algo con lo que hay "
              "que vivir. No es así. Hay varias formas de controlarlas, y un "
              "médico puede ayudarte a encontrar la que te vaya bien.",
        ],
      ),
    ],
    doctorNote:
        "Consulta a un médico si las reglas abundantes afectan a tu día a día "
        "o notas alguna de las señales anteriores. Busca ayuda urgente si "
        "empapas más de una compresa o un tampón por hora durante más de 2 "
        "horas, o si te sientes a punto de desmayarte o mareada.",
    sources: [
      ArticleSource(_nhs, 'Heavy periods'),
      ArticleSource(_acog, 'Heavy Menstrual Bleeding'),
      ArticleSource(_cdc, 'Heavy Menstrual Bleeding'),
    ],
    related: ['iron-periods', 'period-products', 'cycle-normal'],
  ),
  Article(
    id: 'period-pms',
    title: "SPM: los días antes de tu regla",
    category: ArticleCategory.periods,
    summary:
        "La hinchazón, los pechos doloridos, el bajo estado de ánimo o los "
        "antojos en la semana antes de la regla son habituales. Te contamos "
        "qué hay detrás.",
    emoji: 'worried',
    sections: [
      ArticleSection(
        paragraphs: [
          "El síndrome premenstrual (SPM) es el nombre de los síntomas físicos "
              "y emocionales que aparecen una o dos semanas antes de la regla "
              "y se alivian cuando empieza el sangrado. La mayoría de las "
              "personas que menstrúan notan al menos algunos.",
        ],
      ),
      ArticleSection(
        heading: "Síntomas habituales",
        bullets: [
          "Hinchazón, sensibilidad en los pechos, dolores de cabeza o granos.",
          "Cansancio o problemas para dormir.",
          "Antojos de comida.",
          "Irritabilidad, ansiedad, tristeza o cambios de humor.",
        ],
      ),
      ArticleSection(
        heading: "Por qué ocurre",
        paragraphs: [
          "El SPM está relacionado con la subida y bajada de las hormonas "
              "después de la ovulación. No se entiende del todo por qué "
              "algunas personas lo notan mucho y otras casi nada.",
        ],
      ),
      ArticleSection(
        heading: "Cosas que pueden ayudar",
        bullets: [
          "Moverte con regularidad, aunque sean paseos cortos.",
          "Comidas regulares, y menos sal, cafeína y alcohol en los días "
              "antes de la regla.",
          "Dormir lo suficiente y tener tiempo para desconectar.",
          "Registrar tus síntomas durante 2 o 3 ciclos para ver tu patrón.",
        ],
      ),
      ArticleSection(
        heading: "Cuando es más que SPM",
        paragraphs: [
          "Para algunas personas, los síntomas son tan intensos que afectan al "
              "trabajo, a sus relaciones o a cómo se ven a sí mismas. Puede "
              "tratarse de un trastorno disfórico premenstrual (TDPM). Es una "
              "afección real, y hay apoyo disponible.",
        ],
      ),
      ArticleSection(
        heading: "Tu registro como guía",
        paragraphs: [
          "Cuando sabes qué días suelen ser más difíciles, puedes "
              "organizarte: acostarte antes, tener menos carga de trabajo o "
              "pasar un fin de semana más tranquilo.",
        ],
      ),
    ],
    doctorNote:
        "Consulta a un médico si los síntomas te complican el día a día o no "
        "se alivian cuando empieza la regla. Si alguna vez tienes "
        "pensamientos de hacerte daño, contacta de inmediato con los "
        "servicios de emergencia o con una línea de ayuda en crisis.",
    sources: [
      ArticleSource(_nhs, 'PMS (premenstrual syndrome)'),
      ArticleSource(_acog, 'Premenstrual Syndrome (PMS)'),
      ArticleSource(_owh, 'Premenstrual syndrome (PMS)'),
    ],
    related: ['mood-cycle', 'bloating', 'period-cramps'],
  ),
  Article(
    id: 'period-products',
    title: "Compresas, tampones, copas y bragas menstruales",
    category: ArticleCategory.periods,
    summary:
        "No hay una única opción correcta. Una guía rápida de los principales "
        "productos menstruales y de cómo usarlos de forma segura.",
    emoji: 'hibiscus',
    sections: [
      ArticleSection(
        paragraphs: [
          "El mejor producto menstrual es el que te resulta cómodo y se adapta "
              "a tu día. Muchas personas usan más de uno, por ejemplo una copa "
              "durante el día y bragas menstruales por la noche.",
        ],
      ),
      ArticleSection(
        heading: "Las opciones principales",
        bullets: [
          "Las compresas se pegan a la ropa interior. Cámbialas cada pocas "
              "horas, o antes si las notas llenas.",
          "Los tampones se colocan dentro de la vagina. Usa la menor "
              "absorbencia que necesites y cámbialos cada 4 a 8 horas.",
          "Las copas y los discos menstruales recogen la sangre en lugar de "
              "absorberla. Vacíalos y lávalos según las instrucciones del "
              "fabricante.",
          "Las bragas menstruales tienen una capa absorbente y se lavan "
              "después de usarlas. Van bien para los días de flujo ligero o "
              "como protección extra.",
        ],
      ),
      ArticleSection(
        heading: "Sobre el síndrome de shock tóxico",
        paragraphs: [
          "El síndrome de shock tóxico (SST) es una infección rara pero grave "
              "que se ha relacionado con los tampones y otros productos que "
              "se llevan dentro del cuerpo. Cambiar los productos con "
              "regularidad y usar la menor absorbencia que necesites reduce "
              "el riesgo.",
        ],
      ),
      ArticleSection(
        heading: "Un hábito útil",
        paragraphs: [
          "La frecuencia con la que cambias de producto también es una forma "
              "sencilla de valorar tu flujo. Si necesitas cambiarte mucho más "
              "a menudo que antes, vale la pena anotarlo en tu registro.",
        ],
      ),
      ArticleSection(
        heading: "Comodidad y precio",
        paragraphs: [
          "Los productos reutilizables, como las copas y las bragas "
              "menstruales, cuestan más al principio, pero con el tiempo "
              "pueden ahorrar dinero y residuos. Prueba lo que se adapte a tu "
              "cuerpo, tu presupuesto y tu rutina. Puedes cambiar de opinión "
              "en cualquier momento.",
        ],
      ),
    ],
    doctorNote:
        "Busca ayuda médica urgente si de repente te sientes muy mal mientras "
        "usas un tampón o una copa, con fiebre alta, una erupción parecida a "
        "una quemadura solar, vómitos, diarrea o mareos. Retira el producto "
        "de inmediato.",
    sources: [
      ArticleSource(_fda, 'The Facts on Tampons—and How to Use Them Safely'),
      ArticleSource(_nhs, 'Toxic shock syndrome'),
    ],
    related: ['period-heavy', 'period-cramps', 'cycle-normal'],
  ),

  // ------------------------------------------------------------- symptoms
  Article(
    id: 'bloating',
    title: "Hinchazón alrededor de la regla",
    category: ArticleCategory.symptoms,
    summary:
        "Esa sensación de tirantez e hinchazón suele ir y venir con tu ciclo. "
        "Por qué ocurre y algunas formas suaves de aliviarla.",
    emoji: 'bloating',
    sections: [
      ArticleSection(
        paragraphs: [
          "Muchas personas se sienten hinchadas en los días antes de la regla "
              "y durante ella. Puedes notar el vientre lleno, tirante o "
              "inflamado, y los vaqueros pueden quedarte distintos durante "
              "unos días.",
        ],
      ),
      ArticleSection(
        heading: "Por qué ocurre",
        paragraphs: [
          "Los cambios hormonales de la segunda mitad del ciclo pueden hacer "
              "que el cuerpo retenga más agua. También pueden ralentizar un "
              "poco la digestión, lo que puede sumar gases y una sensación de "
              "pesadez.",
        ],
      ),
      ArticleSection(
        heading: "Cosas suaves que puedes probar",
        bullets: [
          "Haz comidas más pequeñas y frecuentes, y come despacio.",
          "Modera los alimentos muy salados, que pueden aumentar la "
              "retención de líquidos.",
          "Bebe agua a lo largo del día.",
          "Muévete un poco. Un paseo después de comer puede ayudar.",
          "Fíjate en si las bebidas con gas o ciertos alimentos lo empeoran.",
        ],
      ),
      ArticleSection(
        heading: "Usa tu registro",
        paragraphs: [
          "Si la hinchazón aparece en el mismo momento de cada ciclo y "
              "desaparece cuando empieza la regla, probablemente está "
              "relacionada con tus hormonas. Una hinchazón que se mantiene "
              "casi todos los días, sea cual sea el día del ciclo, es "
              "distinta y conviene revisarla.",
        ],
      ),
      ArticleSection(
        heading: "Suele pasar",
        paragraphs: [
          "La hinchazón relacionada con el ciclo suele aliviarse uno o dos "
              "días después de que empiece el sangrado. Ropa cómoda y un poco "
              "de paciencia pueden hacer esos días más llevaderos.",
        ],
      ),
    ],
    doctorNote:
        "Consulta a un médico si te sientes hinchada casi todos los días "
        "durante 3 semanas o más, o si la hinchazón viene acompañada de una "
        "pérdida de peso que no puedes explicar, sangre en las heces, dolor "
        "de barriga persistente o sensación de saciedad muy rápida.",
    sources: [
      ArticleSource(_nhs, 'Bloating'),
      ArticleSource(_nhs, 'PMS (premenstrual syndrome)'),
    ],
    related: ['period-pms', 'move-cycle', 'headaches'],
  ),
  Article(
    id: 'headaches',
    title: "Los dolores de cabeza y tu ciclo",
    category: ArticleCategory.symptoms,
    summary:
        "Algunos dolores de cabeza siguen un ritmo mensual. Cómo influyen las "
        "hormonas y cómo un simple diario puede ayudarte a ti y a tu médico.",
    emoji: 'headache',
    sections: [
      ArticleSection(
        paragraphs: [
          "Si tus dolores de cabeza parecen llegar alrededor de la regla, no "
              "son imaginaciones tuyas. En algunas personas, las crisis de "
              "migraña están relacionadas con el ciclo menstrual.",
        ],
      ),
      ArticleSection(
        heading: "La relación con las hormonas",
        paragraphs: [
          "El estrógeno baja justo antes de que empiece la regla. En las "
              "personas sensibles a ello, esta bajada puede desencadenar un "
              "dolor de cabeza o una crisis de migraña, a menudo desde 2 días "
              "antes hasta 3 días después del inicio del sangrado.",
        ],
      ),
      ArticleSection(
        heading: "Lleva un diario de dolores de cabeza",
        paragraphs: [
          "Registra los días en que tienes dolor de cabeza junto con tu regla. "
              "Después de 2 o 3 ciclos puede aparecer un patrón. Este registro "
              "es muy útil si hablas de ello con un médico.",
        ],
      ),
      ArticleSection(
        heading: "Hábitos diarios que pueden ayudar",
        bullets: [
          "Comidas regulares y suficiente agua.",
          "Una rutina de sueño estable, también los fines de semana.",
          "Fijarte en otros desencadenantes, como saltarte comidas o el "
              "estrés.",
        ],
      ),
      ArticleSection(
        heading: "Migraña y anticoncepción",
        paragraphs: [
          "Si tienes migraña con aura (por ejemplo, luces parpadeantes o "
              "líneas en zigzag antes del dolor de cabeza), díselo a la "
              "persona que te receta el anticonceptivo, porque puede influir "
              "en qué métodos son adecuados.",
        ],
      ),
      ArticleSection(
        heading: "Descansa cuando lo necesites",
        paragraphs: [
          "Durante una crisis, a muchas personas les ayuda estar en una "
              "habitación oscura y tranquila. Si los dolores de cabeza "
              "afectan a menudo a tu trabajo o tus estudios, es un buen "
              "motivo para pedir ayuda, no algo que haya que aguantar.",
        ],
      ),
    ],
    doctorNote:
        "Consulta a un médico si los dolores de cabeza son frecuentes, "
        "intensos o están cambiando. Busca ayuda de emergencia ante un dolor "
        "de cabeza repentino y muy intenso, o un dolor de cabeza con rigidez "
        "de cuello y fiebre, confusión, debilidad, dificultad para hablar o "
        "pérdida de visión.",
    sources: [
      ArticleSource(_nhs, 'Migraine'),
      ArticleSource(_nhs, 'Headaches'),
    ],
    related: ['sleep-cycle', 'period-pms', 'stress-cycle'],
  ),
  Article(
    id: 'discharge',
    title: "El flujo vaginal a lo largo del mes",
    category: ArticleCategory.symptoms,
    summary:
        "El flujo vaginal es normal y cambia a lo largo del ciclo. Qué es lo "
        "habitual y qué cambios conviene revisar.",
    emoji: 'sparkles',
    sections: [
      ArticleSection(
        paragraphs: [
          "El flujo vaginal es un líquido que producen el cuello del útero y "
              "la vagina. Mantiene la vagina limpia e hidratada y ayuda a "
              "protegerla de infecciones. Su cantidad y su textura cambian "
              "con tus hormonas.",
        ],
      ),
      ArticleSection(
        heading: "Un patrón habitual",
        bullets: [
          "Justo después de la regla: poco o nada, o algo pegajoso.",
          "Antes de la ovulación: más cremoso y luego más húmedo.",
          "Alrededor de la ovulación: transparente, resbaladizo y elástico, "
              "parecido a la clara de huevo cruda.",
          "Después de la ovulación: más espeso y en menor cantidad.",
        ],
      ),
      ArticleSection(
        heading: "Cuidar la zona",
        paragraphs: [
          "La vagina se limpia sola. Basta con lavar la parte externa con agua "
              "o con un jabón suave sin perfume. Las duchas vaginales y los "
              "productos perfumados pueden alterar su equilibrio natural.",
        ],
      ),
      ArticleSection(
        heading: "Cambios a los que prestar atención",
        paragraphs: [
          "Conviene prestar atención a un cambio que sea nuevo para ti, como "
              "un olor fuerte a pescado, un color verde, amarillo o gris, una "
              "textura blanca y espesa parecida al requesón, o picor y "
              "molestias.",
        ],
      ),
      ArticleSection(
        heading: "El flujo y tus días fértiles",
        paragraphs: [
          "El flujo transparente y elástico de la ovulación ayuda a los "
              "espermatozoides a desplazarse. Algunas personas lo usan como "
              "una señal de su ventana fértil. Es una estimación, como "
              "cualquier otra señal, y por sí solo no es un método fiable "
              "para evitar un embarazo.",
        ],
        bullets: [
          "Un ligero manchado aislado puede ocurrir, pero regístralo para ver "
              "si se repite.",
        ],
      ),
    ],
    doctorNote:
        "Acude a un médico o a un centro de salud sexual si tu flujo cambia "
        "de color, olor o textura, o si viene con picor, ardor, dolor al "
        "orinar, dolor pélvico o sangrado entre reglas o después de tener "
        "relaciones sexuales.",
    sources: [
      ArticleSource(_nhs, 'Vaginal discharge'),
      ArticleSource(_owh, 'Vaginal yeast infections'),
    ],
    related: ['fertile-window', 'cycle-phases', 'ovulation-tests'],
  ),
  Article(
    id: 'sleep-cycle',
    title: "El sueño a lo largo de tu ciclo",
    category: ArticleCategory.symptoms,
    summary:
        "Es habitual dormir peor antes de la regla. Cómo afectan las hormonas "
        "a tu sueño y pequeños hábitos que lo favorecen.",
    emoji: 'moon',
    sections: [
      ArticleSection(
        paragraphs: [
          "Algunas personas duermen bien todo el mes. Otras notan un sueño más "
              "ligero y entrecortado en los días antes de la regla, o tienen "
              "más sueño de lo normal durante ella.",
        ],
      ),
      ArticleSection(
        heading: "Qué cambia",
        paragraphs: [
          "Después de la ovulación, la progesterona sube y tu temperatura "
              "corporal aumenta ligeramente. Con el cuerpo más caliente puede "
              "costar más dormirse y mantener el sueño. Los dolores "
              "menstruales, los dolores de cabeza y el bajo estado de ánimo "
              "antes de la regla también pueden dificultar el descanso.",
        ],
      ),
      ArticleSection(
        heading: "Hábitos que favorecen el sueño",
        bullets: [
          "Acuéstate y levántate más o menos a la misma hora cada día.",
          "Mantén tu habitación fresca, oscura y silenciosa.",
          "Reduce la cafeína por la tarde y por la noche.",
          "Deja las pantallas un rato antes de acostarte.",
          "Las noches de mucho flujo, usa una protección de confianza para no "
              "preocuparte por las fugas.",
        ],
      ),
      ArticleSection(
        heading: "Fíjate en tu patrón",
        paragraphs: [
          "Registrar tu sueño y tu energía durante unos ciclos puede mostrar "
              "si las malas noches se concentran antes de la regla. Saberlo "
              "puede ayudarte a planificar una semana más tranquila.",
        ],
      ),
      ArticleSection(
        heading: "Descansar también cuenta",
        paragraphs: [
          "Si duermes poco, una tarde más tranquila y un breve descanso "
              "durante el día pueden ayudarte a pasar la jornada. Sé amable "
              "contigo misma en los días de poca energía.",
        ],
      ),
    ],
    doctorNote:
        "Consulta a un médico si duermes mal durante varias semanas y eso "
        "afecta a tu día a día, si roncas fuerte o dejas de respirar mientras "
        "duermes, o si el bajo estado de ánimo te quita el sueño.",
    sources: [
      ArticleSource(_nhs, 'Insomnia'),
      ArticleSource(_owh, 'Premenstrual syndrome (PMS)'),
    ],
    related: ['mood-cycle', 'headaches', 'stress-cycle'],
  ),

  // ------------------------------------------------------------ fertility
  Article(
    id: 'fertile-window',
    title: "Tu ventana fértil, explicada",
    category: ArticleCategory.fertility,
    summary:
        "El embarazo solo es posible algunos días del ciclo. Cómo funciona la "
        "ventana fértil y por qué las fechas de una app son estimaciones.",
    emoji: 'seedling',
    sections: [
      ArticleSection(
        paragraphs: [
          "La ventana fértil es el momento de cada ciclo en que las relaciones "
              "sexuales pueden dar lugar a un embarazo. Dura unos 6 días: los "
              "5 días antes de la ovulación y el propio día de la ovulación.",
        ],
      ),
      ArticleSection(
        heading: "Por qué son esos días",
        paragraphs: [
          "Los espermatozoides pueden vivir dentro del cuerpo hasta unos 5 "
              "días. Un óvulo vive entre 12 y 24 horas aproximadamente después "
              "de ser liberado. Por eso, el embarazo es más probable cuando "
              "los espermatozoides ya están esperando cuando llega el óvulo.",
        ],
      ),
      ArticleSection(
        heading: "Cómo saber cuándo ovulas",
        paragraphs: [
          "La ovulación suele ocurrir entre 12 y 16 días antes de la siguiente "
              "regla, no siempre el día 14. Algunas señales son un flujo "
              "transparente y elástico, una prueba de ovulación positiva o un "
              "pequeño aumento mantenido de la temperatura corporal después "
              "de la ovulación.",
        ],
      ),
      ArticleSection(
        heading: "Estimaciones, no garantías",
        paragraphs: [
          "Petaly estima tu ventana fértil a partir de las fechas de regla que "
              "registras. La ovulación puede cambiar de un ciclo a otro, así "
              "que la estimación puede no ser exacta, sobre todo cuando los "
              "ciclos son irregulares. No es un método anticonceptivo.",
        ],
      ),
      ArticleSection(
        heading: "Señales que puedes observar",
        paragraphs: [
          "Combinar señales puede hacer que tu estimación sea más útil. "
              "Algunas personas registran a la vez el flujo, las pruebas de "
              "ovulación y las fechas de la regla. Cada señal por separado "
              "tiene sus límites, así que fíjate en el patrón a lo largo de "
              "varios ciclos.",
        ],
      ),
    ],
    doctorNote:
        "Si quieres evitar un embarazo, habla con un médico, una enfermera o "
        "en la farmacia sobre métodos anticonceptivos. Si buscas un embarazo "
        "y tus ciclos son muy irregulares, pide consejo a un médico pronto.",
    sources: [
      ArticleSource(_mayo, 'Ovulation signs: When is conception most likely?'),
      ArticleSource(
        _acog,
        'Fertility Awareness-Based Methods of Family Planning',
      ),
      ArticleSource(_nhs, 'Periods and fertility in the menstrual cycle'),
    ],
    related: ['ovulation-tests', 'ttc-first-steps', 'discharge'],
  ),
  Article(
    id: 'ovulation-tests',
    title: "Cómo funcionan las pruebas de ovulación",
    category: ArticleCategory.fertility,
    summary:
        "Las pruebas de ovulación caseras detectan un pico hormonal antes de "
        "la ovulación. Cuándo empezar a hacerlas y cómo leer los resultados.",
    emoji: 'eyes',
    sections: [
      ArticleSection(
        paragraphs: [
          "Las pruebas de ovulación, también llamadas pruebas de LH o test de "
              "ovulación, analizan tu orina en busca de hormona luteinizante "
              "(LH). La LH sube de golpe entre 1 y 2 días antes de que un "
              "ovario libere un óvulo.",
        ],
      ),
      ArticleSection(
        heading: "Cuándo hacer la prueba",
        bullets: [
          "Empieza unos días antes de cuando esperas ovular. Con un ciclo de "
              "28 días, suele ser hacia el día 10 u 11.",
          "Haz la prueba más o menos a la misma hora cada día y sigue las "
              "instrucciones del kit sobre el momento y la bebida.",
          "Sigue haciendo pruebas hasta obtener un resultado positivo.",
        ],
      ),
      ArticleSection(
        heading: "Cómo leer el resultado",
        paragraphs: [
          "Un resultado positivo significa que el pico de LH ha empezado y que "
              "es probable que ovules en el siguiente día más o menos. El día "
              "de la prueba positiva y el día siguiente son los más fértiles.",
        ],
      ),
      ArticleSection(
        heading: "Límites que conviene conocer",
        paragraphs: [
          "Una prueba positiva no demuestra que se haya liberado un óvulo. "
              "Algunas afecciones, como el SOP, pueden dar resultados "
              "positivos muchos días. Algunos medicamentos también pueden "
              "afectar a los resultados, así que lee el prospecto. Puedes "
              "registrar las pruebas en Petaly para verlas junto a tu ciclo.",
        ],
      ),
      ArticleSection(
        heading: "Consejos para resultados más claros",
        paragraphs: [
          "Lee el resultado dentro del tiempo indicado en el prospecto, porque "
              "las líneas pueden cambiar después. Si tus ciclos varían mucho, "
              "quizá tengas que empezar antes y usar más pruebas.",
        ],
      ),
    ],
    doctorNote:
        "Habla con un médico si nunca obtienes un resultado positivo durante "
        "varios ciclos, si tus reglas son muy irregulares o si llevas un año "
        "intentando quedarte embarazada (o 6 meses si tienes 35 años o más).",
    sources: [
      ArticleSource(_mayo, 'Ovulation signs: When is conception most likely?'),
      ArticleSource(_nhs, 'Trying to get pregnant'),
    ],
    related: ['fertile-window', 'ttc-first-steps', 'cycle-irregular'],
  ),
  Article(
    id: 'ttc-first-steps',
    title: "Buscar un embarazo: primeros pasos",
    category: ArticleCategory.fertility,
    summary:
        "¿Piensas en tener un bebé? Unos pasos sencillos antes y durante la "
        "búsqueda pueden favorecer un buen comienzo.",
    emoji: 'heart',
    sections: [
      ArticleSection(
        paragraphs: [
          "Quedarse embarazada puede llevar tiempo, incluso cuando todo "
              "funciona bien. La mayoría de las parejas que tienen relaciones "
              "sexuales regulares sin anticonceptivos lo consiguen en un año.",
        ],
      ),
      ArticleSection(
        heading: "Antes de empezar",
        bullets: [
          "Toma un suplemento diario de ácido fólico (lo habitual es 400 "
              "microgramos) desde antes de empezar a buscar el embarazo hasta "
              "la semana 12 de embarazo. Ayuda a prevenir algunos defectos "
              "congénitos del cerebro y la columna.",
          "Consulta con un médico o en la farmacia sobre cualquier "
              "medicamento que tomes.",
          "Deja de fumar y elimina el alcohol si puedes.",
          "Pregunta si tus vacunas y revisiones de salud están al día.",
        ],
      ),
      ArticleSection(
        heading: "Mientras lo intentas",
        paragraphs: [
          "Tener relaciones sexuales cada 2 o 3 días a lo largo del ciclo hace "
              "que sea probable que haya espermatozoides durante la ventana "
              "fértil. No hace falta calcularlo a la perfección. Registrar tus "
              "reglas te ayuda a ver la duración habitual de tu ciclo.",
        ],
      ),
      ArticleSection(
        heading: "Cuidaos mutuamente",
        paragraphs: [
          "Buscar un bebé puede ser emocionalmente intenso. Está bien tomarte "
              "descansos del seguimiento si empieza a sentirse como una "
              "presión.",
        ],
      ),
      ArticleSection(
        heading: "Una rutina saludable para ambos",
        paragraphs: [
          "Comer bien, mantenerse activo, tener un peso saludable y limitar el "
              "alcohol puede favorecer la fertilidad de todas las personas "
              "implicadas, no solo de quien llevaría el embarazo.",
        ],
      ),
    ],
    doctorNote:
        "Consulta a un médico si llevas 12 meses intentándolo (o 6 meses si "
        "tienes 35 años o más), o antes si tus reglas son irregulares o no "
        "tienes regla, o si sabes que tienes una afección que puede afectar "
        "a la fertilidad.",
    sources: [
      ArticleSource(_nhs, 'Trying to get pregnant'),
      ArticleSource(_cdc, 'Folic Acid'),
      ArticleSource(_acog, 'Evaluating Infertility'),
    ],
    related: ['fertile-window', 'pregnancy-signs', 'ovulation-tests'],
  ),

  // ------------------------------------------------------------ pregnancy
  Article(
    id: 'pregnancy-signs',
    title: "Primeros signos de embarazo y cuándo hacer la prueba",
    category: ArticleCategory.pregnancy,
    summary:
        "La falta de la regla es el signo más conocido, pero no el único. "
        "Cuándo una prueba casera da la respuesta más fiable.",
    emoji: 'hourglass',
    sections: [
      ArticleSection(
        paragraphs: [
          "El inicio del embarazo puede parecerse mucho a los días antes de la "
              "regla, por lo que es difícil distinguirlo solo por los "
              "síntomas.",
        ],
      ),
      ArticleSection(
        heading: "Posibles primeros signos",
        bullets: [
          "Falta de la regla.",
          "Náuseas, con o sin vómitos.",
          "Pechos doloridos o sensibles.",
          "Mucho cansancio.",
          "Necesidad de orinar más a menudo.",
          "Un ligero manchado hacia la fecha en que debía venir la regla.",
        ],
      ),
      ArticleSection(
        heading: "Cuándo hacer una prueba",
        paragraphs: [
          "Las pruebas de embarazo caseras detectan en la orina una hormona "
              "llamada hCG. La mayoría son más fiables a partir del primer día "
              "de retraso de la regla. Hacer la prueba antes puede dar un "
              "resultado negativo aunque estés embarazada. Si la regla sigue "
              "sin llegar, repite la prueba unos días después.",
        ],
      ),
      ArticleSection(
        heading: "Próximos pasos",
        paragraphs: [
          "Si la prueba es positiva, contacta con un médico, una matrona o un "
              "centro de salud para empezar el seguimiento del embarazo. Si no "
              "tienes claro cómo te sientes con el resultado, también pueden "
              "hablar contigo de tus opciones.",
        ],
      ),
      ArticleSection(
        heading: "Si el resultado es negativo",
        paragraphs: [
          "Una prueba negativa sin regla puede ser igualmente un embarazo muy "
              "inicial, o tu ciclo puede simplemente venir con retraso. Repite "
              "la prueba en unos días y habla con un médico si la regla no "
              "llega.",
        ],
      ),
    ],
    doctorNote:
        "Busca ayuda médica urgente si podrías estar embarazada y tienes "
        "sangrado con un dolor intenso en un lado del vientre, dolor en la "
        "punta del hombro o sensación de desmayo. Pueden ser signos de un "
        "embarazo ectópico.",
    sources: [
      ArticleSource(_nhs, 'Signs and symptoms of pregnancy'),
      ArticleSource(_nhs, 'Doing a pregnancy test'),
      ArticleSource(_nhs, 'Ectopic pregnancy'),
    ],
    related: ['pregnancy-first-weeks', 'ttc-first-steps', 'cycle-irregular'],
  ),
  Article(
    id: 'pregnancy-first-weeks',
    title: "Las primeras semanas tras una prueba positiva",
    category: ArticleCategory.pregnancy,
    summary:
        "Una lista tranquila para las primeras semanas: a quién contactar, "
        "qué empezar y qué evitar.",
    emoji: 'baby',
    sections: [
      ArticleSection(
        paragraphs: [
          "Una prueba positiva puede traer alegría, preocupación o ambas "
              "cosas. No tienes que resolverlo todo a la vez. Estos pasos "
              "cubren lo básico.",
        ],
      ),
      ArticleSection(
        heading: "Pide tu primera cita",
        paragraphs: [
          "Contacta con un médico, una matrona o un centro de salud para "
              "empezar el seguimiento del embarazo. Las revisiones tempranas "
              "ayudan a detectar cualquier cosa que necesite atención y te "
              "dan un lugar donde hacer tus preguntas.",
        ],
      ),
      ArticleSection(
        heading: "Lo básico del día a día",
        bullets: [
          "Sigue tomando ácido fólico al menos hasta la semana 12.",
          "Evita el alcohol y el tabaco. No se conoce ninguna cantidad segura "
              "de alcohol durante el embarazo.",
          "Consulta todos los medicamentos y suplementos con un médico o en "
              "la farmacia.",
          "Pregunta qué alimentos evitar, como algunos quesos sin pasteurizar "
              "y la carne poco hecha.",
          "Toma poca cafeína.",
        ],
      ),
      ArticleSection(
        heading: "Sensaciones habituales al principio",
        paragraphs: [
          "El cansancio, las náuseas y la sensibilidad en los pechos son "
              "habituales en las primeras semanas. Las comidas pequeñas y "
              "frecuentes y el descanso pueden ayudar. Tu equipo médico puede "
              "sugerirte más opciones si las náuseas son difíciles de llevar.",
        ],
      ),
      ArticleSection(
        heading: "Cuida también tu mente",
        paragraphs: [
          "Una gran noticia puede traer sentimientos encontrados. Es normal "
              "sentirte ilusionada un día y preocupada al siguiente. Habla con "
              "personas de confianza y cuéntale a tu equipo médico si la "
              "preocupación o el bajo estado de ánimo no se van.",
        ],
        bullets: [
          "Apunta tus preguntas antes de las citas para no olvidarlas.",
        ],
      ),
    ],
    doctorNote:
        "Contacta con urgencia con un médico o una matrona si tienes "
        "sangrado, calambres o un dolor intenso, si no puedes retener nada de "
        "comida ni de bebida, o si tienes fiebre alta.",
    sources: [
      ArticleSource(_nhs, 'Vitamins, supplements and nutrition in pregnancy'),
      ArticleSource(_acog, 'Nutrition During Pregnancy'),
      ArticleSource(_cdc, 'Folic Acid'),
    ],
    related: ['pregnancy-signs', 'iron-periods', 'move-cycle'],
  ),

  // ----------------------------------------------------------------- mind
  Article(
    id: 'mood-cycle',
    title: "Por qué tu estado de ánimo cambia con tu ciclo",
    category: ArticleCategory.mind,
    summary:
        "Sentirte radiante una semana y apagada la siguiente es habitual. "
        "Cómo pueden influir las hormonas y formas de tratarte con cariño.",
    emoji: 'thinking',
    sections: [
      ArticleSection(
        paragraphs: [
          "El estado de ánimo depende de muchas cosas: el sueño, el estrés, "
              "las relaciones, la salud y más. Tu ciclo es una de ellas. "
              "Muchas personas notan patrones cuando empiezan a registrar "
              "cómo se sienten.",
        ],
      ),
      ArticleSection(
        heading: "Un patrón habitual",
        paragraphs: [
          "Algunas personas se sienten con más energía y más sociables cuando "
              "sube el estrógeno antes de la ovulación. En los días antes de "
              "la regla, cuando bajan las hormonas, pueden sentirse más "
              "irritables, con ganas de llorar o con ansiedad. No todo el "
              "mundo tiene este patrón, y eso también es normal.",
        ],
      ),
      ArticleSection(
        heading: "Formas de cuidarte",
        bullets: [
          "Planifica días más ligeros cuando esperes sentirte baja, si puedes.",
          "Mueve tu cuerpo de una forma que disfrutes.",
          "Mantén horarios regulares de comidas y de sueño.",
          "Habla de cómo te sientes con alguien de confianza.",
          "Registra tu estado de ánimo para ver si sigue tu ciclo.",
        ],
      ),
      ArticleSection(
        heading: "No son «solo las hormonas»",
        paragraphs: [
          "Tus sentimientos son reales, sea cual sea su causa. Si el bajo "
              "estado de ánimo dura casi todo el mes, puede que no esté "
              "relacionado con tu ciclo, y merece atención por sí mismo.",
        ],
      ),
      ArticleSection(
        heading: "Habla de ello",
        paragraphs: [
          "Contarles tu patrón a las personas cercanas puede ayudarles a "
              "entenderte mejor y hacer que los días difíciles se sientan "
              "menos solitarios.",
        ],
      ),
    ],
    doctorNote:
        "Consulta a un médico si el bajo estado de ánimo o la ansiedad duran "
        "más de 2 semanas, si te complican el día a día o si los cambios de "
        "humor antes de la regla son intensos. Si tienes pensamientos de "
        "hacerte daño, contacta de inmediato con los servicios de emergencia "
        "o con una línea de ayuda en crisis.",
    sources: [
      ArticleSource(_nhs, 'PMS (premenstrual syndrome)'),
      ArticleSource(_owh, 'Premenstrual syndrome (PMS)'),
    ],
    related: ['stress-cycle', 'period-pms', 'sleep-cycle'],
  ),
  Article(
    id: 'stress-cycle',
    title: "El estrés y tu ciclo",
    category: ArticleCategory.mind,
    summary:
        "Un mes estresante puede alterar tu regla. Cómo se relacionan el "
        "estrés y el ciclo, y pequeñas formas de aligerar la carga.",
    emoji: 'lotus',
    sections: [
      ArticleSection(
        paragraphs: [
          "Los exámenes, una mudanza, una pérdida o un mes con mucho trabajo "
              "pueden notarse en tu ciclo. Es habitual que la regla se "
              "retrase después de una época estresante.",
        ],
      ),
      ArticleSection(
        heading: "Cómo afecta el estrés a tu ciclo",
        paragraphs: [
          "El cerebro controla las hormonas que desencadenan la ovulación. El "
              "estrés continuado puede retrasar la ovulación, lo que retrasa "
              "la regla. Un estrés muy alto, junto con comer poco o hacer "
              "mucho ejercicio, puede hacer que la regla desaparezca durante "
              "un tiempo.",
        ],
      ),
      ArticleSection(
        heading: "Pequeñas formas de aliviar el estrés",
        bullets: [
          "Respiración lenta: inspira contando hasta 4 y espira contando "
              "hasta 6, durante unos minutos.",
          "Un paseo corto al aire libre.",
          "Comidas regulares y dormir lo suficiente.",
          "Decir que no a una cosa esta semana.",
          "Hablarlo con una amiga, un familiar o un profesional.",
        ],
      ),
      ArticleSection(
        heading: "Descarta primero lo evidente",
        paragraphs: [
          "Si tu regla se retrasa y has tenido relaciones sexuales, hazte una "
              "prueba de embarazo antes de atribuirlo al estrés.",
        ],
      ),
      ArticleSection(
        heading: "Obsérvalo en tu registro",
        paragraphs: [
          "Añade una nota en tu registro cuando tengas una semana estresante. "
              "Más adelante podrás ver si tu ciclo cambió después. Patrones "
              "como este hacen que tu cuerpo parezca menos impredecible.",
        ],
        bullets: [
          "El estrés también puede hacer que el SPM y los dolores menstruales "
              "se sientan más fuertes.",
        ],
      ),
    ],
    doctorNote:
        "Consulta a un médico si tus reglas desaparecen durante 3 meses o más "
        "y no estás embarazada, o si te cuesta sobrellevar el estrés. Hay "
        "apoyo disponible, y pedirlo es un paso valiente.",
    sources: [
      ArticleSource(_nhs, 'Stopped or missed periods'),
      ArticleSource(_mayo, 'Stress management'),
    ],
    related: ['mood-cycle', 'cycle-irregular', 'sleep-cycle'],
  ),

  // ------------------------------------------------------------ nutrition
  Article(
    id: 'iron-periods',
    title: "Hierro, reglas y cansancio",
    category: ArticleCategory.nutrition,
    summary:
        "El sangrado mensual gasta hierro. Señales de que podrías tenerlo bajo "
        "y alimentos ricos en hierro.",
    emoji: 'herb',
    sections: [
      ArticleSection(
        paragraphs: [
          "El hierro ayuda a la sangre a transportar oxígeno por todo el "
              "cuerpo. Cada regla gasta una parte, y las reglas abundantes son "
              "una causa frecuente de hierro bajo en las personas que "
              "menstrúan.",
        ],
      ),
      ArticleSection(
        heading: "Señales de que podrías tenerlo bajo",
        bullets: [
          "Cansancio y falta de energía que no se arreglan descansando.",
          "Falta de aire o palpitaciones fuertes.",
          "Piel pálida, dolores de cabeza o sensación de frío.",
        ],
      ),
      ArticleSection(
        heading: "Alimentos ricos en hierro",
        bullets: [
          "Carne roja, aves y pescado.",
          "Alubias, lentejas y garbanzos.",
          "Verduras de hoja verde oscuro.",
          "Cereales de desayuno y panes enriquecidos con hierro.",
          "Frutos secos, fruta deshidratada y semillas.",
        ],
      ),
      ArticleSection(
        heading: "Ayuda a tu cuerpo a aprovecharlo",
        paragraphs: [
          "La vitamina C, presente en los cítricos, los pimientos y los "
              "tomates, ayuda al cuerpo a absorber el hierro de los alimentos "
              "vegetales. El té y el café pueden reducir la absorción, así que "
              "intenta tomarlos entre comidas en lugar de con ellas.",
        ],
      ),
      ArticleSection(
        heading: "Sobre los suplementos",
        paragraphs: [
          "No empieces a tomar pastillas de hierro sin consejo médico. Un "
              "simple análisis de sangre puede mostrar si las necesitas, y el "
              "exceso de hierro puede ser perjudicial.",
        ],
      ),
      ArticleSection(
        heading: "Ideas sencillas para las comidas",
        paragraphs: [
          "Un chili de alubias con pimientos, una sopa de lentejas con un "
              "chorrito de limón o cereales enriquecidos con un vaso de zumo "
              "de naranja combinan hierro con vitamina C.",
        ],
        bullets: [
          "Si no comes carne, incluye alubias, lentejas, tofu y alimentos "
              "enriquecidos casi todos los días.",
        ],
      ),
    ],
    doctorNote:
        "Consulta a un médico si te sientes cansada todo el tiempo, con falta "
        "de aire o mareada, o si tienes reglas abundantes. Un análisis de "
        "sangre puede comprobar tus niveles de hierro.",
    sources: [
      ArticleSource(_nhs, 'Iron deficiency anaemia'),
      ArticleSource(_mayo, 'Iron deficiency anemia'),
      ArticleSource(_who, 'Anaemia'),
    ],
    related: ['period-heavy', 'move-cycle', 'pregnancy-first-weeks'],
  ),
  Article(
    id: 'move-cycle',
    title: "Moverte con tu ciclo",
    category: ArticleCategory.nutrition,
    summary:
        "Puedes hacer ejercicio en todas las fases. Cómo escuchar tu energía y "
        "por qué moverte con regularidad puede aliviar los síntomas de la "
        "regla.",
    emoji: 'tulip',
    sections: [
      ArticleSection(
        paragraphs: [
          "No hay ninguna fase del ciclo en la que tengas que dejar de "
              "moverte. A muchas personas la actividad regular les ayuda con "
              "los dolores menstruales, el estado de ánimo y el sueño.",
        ],
      ),
      ArticleSection(
        heading: "Escucha tu energía",
        bullets: [
          "Durante la regla: los paseos suaves, los estiramientos o el yoga "
              "pueden sentarte mejor. Haz más si te apetece.",
          "En la fase folicular: la energía suele subir; es un buen momento "
              "para algo nuevo o más intenso.",
          "Antes de la regla: quizá prefieras entrenamientos más constantes "
              "y tranquilos.",
        ],
      ),
      ArticleSection(
        heading: "Cuánto es bueno",
        paragraphs: [
          "La recomendación general para adultos es de al menos 150 minutos "
              "de actividad moderada a la semana, como caminar a paso ligero "
              "o ir en bici, más actividades de fortalecimiento muscular 2 "
              "días. Todo movimiento cuenta, y las sesiones cortas suman.",
        ],
      ),
      ArticleSection(
        heading: "Comer bien importa",
        paragraphs: [
          "Entrenar duro sin comer lo suficiente puede hacer que la regla "
              "desaparezca. La falta de regla en una persona activa es una "
              "señal para bajar el ritmo y hacerse una revisión, no un signo "
              "de estar en forma.",
        ],
      ),
      ArticleSection(
        heading: "Haz que sea agradable",
        paragraphs: [
          "El mejor ejercicio es el que sigues haciendo. Bailar, nadar, "
              "caminar con una amiga o un entrenamiento corto en casa: todo "
              "cuenta. En los días más difíciles, cinco minutos de "
              "estiramientos ya son un logro.",
        ],
      ),
    ],
    doctorNote:
        "Consulta a un médico si tus reglas desaparecen o se vuelven "
        "irregulares cuando entrenas mucho, si el ejercicio te causa dolor en "
        "el pecho o desmayos, o antes de empezar una nueva rutina si tienes "
        "alguna afección de salud o estás embarazada.",
    sources: [
      ArticleSource(_who, 'Physical activity'),
      ArticleSource(_nhs, 'Period pain'),
      ArticleSource(_acog, 'Exercise During Pregnancy'),
    ],
    related: ['period-cramps', 'iron-periods', 'mood-cycle'],
  ),

  // ------------------------------------------------------------------ app
  Article(
    id: 'app-calendar',
    title: "Lee tu calendario del ciclo",
    category: ArticleCategory.app,
    summary: "Cómo aparecen los días registrados y estimados en Calendario.",
    emoji: 'calendar',
    sections: [
      ArticleSection(
        paragraphs: [
          "Abre Calendario y elige un día. La fecha que registras como inicio "
              "de la regla es la base de tu historial de ciclos. La leyenda "
              "distingue las reglas registradas de las fechas estimadas.",
          "Usa la vista anual para ir a un mes anterior. Selecciona un día "
              "pasado para actualizar su registro.",
        ],
      ),
    ],
    related: ['app-journal', 'cycle-normal'],
  ),
  Article(
    id: 'app-low-energy',
    title: "Planifica un día de poca energía",
    category: ArticleCategory.app,
    summary: "Usa el nivel de energía en Hoy para crear un plan más ligero.",
    emoji: 'fatigue',
    sections: [
      ArticleSection(
        paragraphs: [
          "En Hoy, selecciona el nivel de energía que mejor encaje contigo. "
              "Abre la idea de movimiento para ver los pasos o cámbiala por "
              "otra opción.",
          "Elige tu tiempo de movimiento en Ajustes. Un plan de diez minutos "
              "es una opción incluso los días en que sueles elegir treinta.",
        ],
      ),
    ],
    related: ['move-cycle', 'app-meals'],
  ),
  Article(
    id: 'app-journal',
    title: "Empieza un diario de síntomas",
    category: ArticleCategory.app,
    summary:
        "Registra tu estado de ánimo y tus síntomas, y luego revísalos en "
        "Análisis.",
    emoji: 'book',
    sections: [
      ArticleSection(
        paragraphs: [
          "Elige un día en Calendario. Registra el estado de ánimo y los "
              "síntomas que recuerdes, y añade una nota si algo necesita más "
              "contexto.",
          "Abre Análisis para revisar tus registros juntos. Registrar el "
              "mismo detalle en días distintos hace que sea más fácil mirar "
              "atrás y entender tu experiencia.",
        ],
      ),
    ],
    related: ['period-pms', 'app-calendar'],
  ),
  Article(
    id: 'app-meals',
    title: "Elige comidas que encajen con tu día",
    category: ArticleCategory.app,
    summary: "Cambia las ideas de comidas de Hoy según lo que tengas.",
    emoji: 'cravings',
    sections: [
      ArticleSection(
        paragraphs: [
          "Hoy te ofrece dos ideas de comidas. Toca una para leer los pasos "
              "de preparación, o cámbiala si tienes otros ingredientes.",
          "En Ajustes, elige Todo, Vegetariana o Vegana para cambiar las "
              "ideas que aparecen.",
        ],
      ),
    ],
    related: ['iron-periods', 'app-low-energy'],
  ),
];
