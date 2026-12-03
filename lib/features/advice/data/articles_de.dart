// The Advice library in German. Same ids, order, categories, art, sources
// and related links as `articles.dart`. Education only, never diagnosis.

import 'package:cycle_app/features/advice/data/article.dart';

const _nhs = 'NHS';
const _acog = 'ACOG';
const _mayo = 'Mayo Clinic';
const _owh = "Office on Women's Health";
const _who = 'WHO';
const _cdc = 'CDC';
const _fda = 'FDA';

/// Every article in German, in the same order as the English list.
const List<Article> articlesDe = [
  // ---------------------------------------------------------------- cycle
  Article(
    id: 'cycle-phases',
    title: "Die vier Phasen deines Zyklus",
    category: ArticleCategory.cycle,
    summary:
        "Dein Zyklus ist mehr als deine Periode. Das passiert in jeder Phase "
        "in deinem Körper, und deshalb fühlst du dich von Woche zu Woche "
        "vielleicht anders.",
    emoji: 'blossom',
    sections: [
      ArticleSection(
        paragraphs: [
          "Ein Menstruationszyklus beginnt am ersten Tag deiner Periode und "
              "endet am Tag vor der nächsten. In dieser Zeit steigen und "
              "fallen die Hormone Östrogen und Progesteron. Diese "
              "Veränderungen stecken hinter vielen Hochs und Tiefs, die du in "
              "deinem Körper und deiner Stimmung bemerkst.",
        ],
      ),
      ArticleSection(
        heading: "Menstruationsphase",
        paragraphs: [
          "Das ist deine Periode. Die Gebärmutterschleimhaut wird abgestoßen, "
              "weil keine Schwangerschaft entstanden ist. Die Hormonspiegel "
              "sind niedrig, deshalb fühlen sich manche müde oder brauchen "
              "mehr Ruhe. Die Blutung dauert meist zwischen 2 und 7 Tagen.",
        ],
      ),
      ArticleSection(
        heading: "Follikelphase",
        paragraphs: [
          "Die Follikelphase beginnt ebenfalls an Tag 1 und dauert bis zum "
              "Eisprung. Das Östrogen steigt langsam an, während in einem der "
              "Eierstöcke eine Eizelle heranreift, und die "
              "Gebärmutterschleimhaut baut sich wieder auf. Viele merken im "
              "Laufe dieser Phase mehr Energie.",
        ],
      ),
      ArticleSection(
        heading: "Eisprung",
        paragraphs: [
          "Etwa in der Mitte des Zyklus sorgt ein Anstieg des "
              "luteinisierenden Hormons (LH) dafür, dass ein Eierstock eine "
              "Eizelle freigibt. Die Eizelle kann etwa einen Tag lang "
              "befruchtet werden. Manche spüren ein Ziehen auf einer Seite "
              "des Unterbauchs oder bemerken klaren, dehnbaren Ausfluss.",
        ],
      ),
      ArticleSection(
        heading: "Lutealphase",
        paragraphs: [
          "Nach dem Eisprung steigt das Progesteron, um die Gebärmutter auf "
              "eine mögliche Schwangerschaft vorzubereiten. Entsteht keine "
              "Schwangerschaft, sinken beide Hormone und deine Periode "
              "beginnt. In dieser Zeit des Abfalls können prämenstruelle "
              "Beschwerden wie Blähungen, empfindliche Brüste oder gedrückte "
              "Stimmung auftreten.",
        ],
      ),
      ArticleSection(
        heading: "Jeder Zyklus ist ein bisschen anders",
        paragraphs: [
          "Wie lang die Phasen sind, ist von Person zu Person und von Monat zu "
              "Monat verschieden. Die Follikelphase schwankt am stärksten, "
              "deshalb sind Eisprung-Daten in einer App immer Schätzungen. "
              "Wenn du einträgst, wie du dich fühlst, erkennst du mit der Zeit "
              "dein eigenes Muster.",
        ],
      ),
    ],
    doctorNote:
        "Sprich mit einer Ärztin oder einem Arzt, wenn sich deine Periode "
        "plötzlich stark verändert, wenn sie 3 Monate oder länger ausbleibt "
        "und du nicht schwanger bist, oder wenn du zwischen den Perioden oder "
        "nach dem Sex blutest.",
    sources: [
      ArticleSource(_owh, 'Your menstrual cycle'),
      ArticleSource(_nhs, 'Periods and fertility in the menstrual cycle'),
      ArticleSource(_mayo, "Menstrual cycle: What's normal, what's not"),
    ],
    related: ['cycle-normal', 'fertile-window', 'mood-cycle'],
  ),
  Article(
    id: 'cycle-normal',
    title: "Was ist ein normaler Zyklus?",
    category: ArticleCategory.cycle,
    summary:
        "28 Tage sind ein Durchschnitt, keine Regel. Erfahre, welche Werte "
        "für Zykluslänge, Periodenlänge und Blutung üblich sind.",
    emoji: 'regular',
    sections: [
      ArticleSection(
        paragraphs: [
          "Vielleicht hast du gehört, dass ein Zyklus 28 Tage dauert. Diese "
              "Zahl ist nur ein Durchschnitt. Gesunde Zyklen sind "
              "unterschiedlich lang, und deiner kann sich von Monat zu Monat "
              "ein wenig ändern.",
        ],
      ),
      ArticleSection(
        heading: "Die üblichen Spannen",
        bullets: [
          "Zykluslänge: bei den meisten Erwachsenen etwa 21 bis 35 Tage, "
              "gezählt vom ersten Tag einer Periode bis zum ersten Tag der "
              "nächsten.",
          "In den ersten Jahren nach der ersten Periode können Zyklen länger "
              "und weniger regelmäßig sein. Das pendelt sich meist mit der "
              "Zeit ein.",
          "Periodenlänge: meist 2 bis 7 Tage.",
          "Schwankungen: Ein paar Tage Unterschied zwischen den Zyklen sind "
              "häufig.",
        ],
      ),
      ArticleSection(
        heading: "Blutung und Farbe",
        paragraphs: [
          "Die Blutung ist oft in den ersten beiden Tagen stärker und danach "
              "schwächer. Das Blut kann hellrot, dunkelrot oder bräunlich "
              "sein, besonders am Anfang oder Ende der Periode. Kleine "
              "Blutklümpchen können an stärkeren Tagen normal sein.",
        ],
      ),
      ArticleSection(
        heading: "Warum Tracking hilft",
        paragraphs: [
          "Am wichtigsten ist, was für dich normal ist. Wenn du deine Periode "
              "ein paar Monate lang einträgst, fällt dir eine echte "
              "Veränderung leichter auf, und du kannst sie klar beschreiben, "
              "falls du einmal mit einer Ärztin, einem Arzt oder einer "
              "Pflegekraft darüber sprichst.",
        ],
      ),
    ],
    doctorNote:
        "Geh zur Ärztin oder zum Arzt, wenn deine Zyklen oft kürzer als 21 "
        "oder länger als 35 Tage sind, wenn eine Periode länger als 7 Tage "
        "dauert, wenn deine Periode 3 Monate oder länger ausbleibt, oder wenn "
        "du zwischen den Perioden, nach dem Sex oder nach den Wechseljahren "
        "blutest.",
    sources: [
      ArticleSource(_nhs, 'Periods'),
      ArticleSource(_acog, 'Abnormal Uterine Bleeding'),
      ArticleSource(_mayo, "Menstrual cycle: What's normal, what's not"),
    ],
    related: ['cycle-irregular', 'period-heavy', 'cycle-phases'],
  ),
  Article(
    id: 'cycle-irregular',
    title: "Warum sich dein Zyklus von Monat zu Monat ändert",
    category: ArticleCategory.cycle,
    summary:
        "Eine späte oder frühe Periode ist häufig. Hier sind einige "
        "alltägliche Gründe, warum sich dein Zyklus verschieben kann, und "
        "Anzeichen, die du abklären solltest.",
    emoji: 'irregular',
    sections: [
      ArticleSection(
        paragraphs: [
          "Dein Zyklus reagiert auf das, was in deinem Leben und in deinem "
              "Körper passiert. Eine Periode, die ab und zu ein paar Tage "
              "früher oder später kommt, ist meist kein Grund zur Sorge.",
        ],
      ),
      ArticleSection(
        heading: "Häufige Gründe",
        bullets: [
          "Stress, Reisen oder eine veränderte Routine, was den Eisprung "
              "verzögern kann.",
          "Große Veränderungen bei Gewicht, Ernährung oder Sport.",
          "Krankheit, sogar eine starke Erkältung.",
          "Beginnen, Absetzen oder Wechseln hormoneller Verhütung.",
          "Stillen.",
          "Die Jahre nach der ersten Periode und die Jahre vor den "
              "Wechseljahren (Perimenopause).",
          "Eine Schwangerschaft. Wenn du Sex hattest und deine Periode "
              "ausbleibt, ist ein Schwangerschaftstest ein guter erster "
              "Schritt.",
        ],
      ),
      ArticleSection(
        heading: "Wenn etwas anderes dahinterstecken kann",
        paragraphs: [
          "Manche Erkrankungen können Zyklen unregelmäßig machen, zum Beispiel "
              "das polyzystische Ovarialsyndrom (PCOS) oder "
              "Schilddrüsenprobleme. Nur eine Ärztin oder ein Arzt kann das "
              "abklären. Deine eingetragenen Daten sind dabei hilfreich.",
        ],
      ),
      ArticleSection(
        heading: "Was Tracking zeigen kann",
        paragraphs: [
          "Ein ungewöhnlicher Monat sagt wenig aus. Mehrere Monate an "
              "Einträgen zeigen, ob sich dein Zyklus nur leicht verschiebt "
              "oder stark verändert. Wenn deine Zyklen schwanken, werden die "
              "Vorhersagen von Petaly außerdem zu Schätzungen mit einer "
              "größeren Spanne.",
        ],
      ),
      ArticleSection(
        heading: "Eine gute Gewohnheit",
        paragraphs: [
          "Trag jeden Periodenbeginn ein, auch wenn er früh oder spät kommt. "
              "Mit der Zeit kann Petaly dir zeigen, in welcher Spanne deine "
              "Zyklen meist liegen.",
        ],
      ),
    ],
    doctorNote:
        "Geh zur Ärztin oder zum Arzt, wenn deine Periode 3 Monate oder "
        "länger ausbleibt und du nicht schwanger bist, wenn deine "
        "Zykluslängen von Monat zu Monat stark schwanken, wenn du zwischen "
        "den Perioden oder nach dem Sex blutest, oder wenn dir zusätzlich "
        "vermehrter Haarwuchs, Akne oder Gewichtsveränderungen auffallen, "
        "die du dir nicht erklären kannst.",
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
    title: "Periodenkrämpfe: Warum sie entstehen",
    category: ArticleCategory.periods,
    summary:
        "Krämpfe sind häufig, aber sie sollten dein Leben nicht ausbremsen. "
        "Was sie verursacht, was vielen hilft und wann du dich untersuchen "
        "lassen solltest.",
    emoji: 'cramps',
    sections: [
      ArticleSection(
        paragraphs: [
          "Periodenschmerzen sind einer der häufigsten Gründe, warum Menschen "
              "nach Rat suchen. Sie beginnen oft kurz vor oder mit der Blutung "
              "und sind meist am ersten oder zweiten Tag am stärksten.",
        ],
      ),
      ArticleSection(
        heading: "Warum es passiert",
        paragraphs: [
          "Während der Periode zieht sich die Gebärmutter zusammen, um ihre "
              "Schleimhaut abzustoßen. Stoffe namens Prostaglandine lösen "
              "diese Kontraktionen aus. Höhere Werte können stärkere Krämpfe "
              "bedeuten, die im Unterbauch, im Rücken oder in den "
              "Oberschenkeln zu spüren sind.",
        ],
      ),
      ArticleSection(
        heading: "Was vielen hilft",
        bullets: [
          "Wärme auf Bauch oder Rücken, zum Beispiel eine Wärmflasche oder "
              "ein warmes Bad.",
          "Sanfte Bewegung wie Spazierengehen, Dehnen oder Yoga.",
          "Ruhe und eine leichte Massage des Unterbauchs.",
          "Rezeptfreie Schmerzmittel. In der Apotheke kann man dir sagen, "
              "welches zu dir passt und wie du es sicher einnimmst.",
        ],
      ),
      ArticleSection(
        heading: "Schmerzen, die nicht typisch sind",
        paragraphs: [
          "Manchmal hängen schmerzhafte Perioden mit Erkrankungen wie "
              "Endometriose oder Myomen zusammen. Anzeichen können Schmerzen "
              "sein, die mit der Zeit schlimmer werden, die über die Periode "
              "hinaus anhalten oder beim Sex auftreten. Darüber lohnt es sich, "
              "mit einer Ärztin oder einem Arzt zu sprechen, statt die "
              "Zähne zusammenzubeißen.",
        ],
      ),
      ArticleSection(
        heading: "Trag deine Schmerzen ein",
        paragraphs: [
          "Wenn du Krämpfe und ihre Stärke einträgst, siehst du, ob die "
              "Schmerzen über die Monate gleich bleiben, nachlassen oder "
              "schlimmer werden. Das ist hilfreich für ein Gespräch mit "
              "deiner Ärztin oder deinem Arzt.",
        ],
      ),
    ],
    doctorNote:
        "Geh zur Ärztin oder zum Arzt, wenn dich die Schmerzen davon abhalten, "
        "zur Schule, zur Arbeit oder deinen täglichen Aktivitäten zu gehen, "
        "wenn Schmerzmittel nicht helfen, wenn die Schmerzen neu sind oder "
        "schlimmer werden, oder wenn du zusätzlich Schmerzen beim Sex, Fieber "
        "oder ungewöhnlichen Ausfluss hast.",
    sources: [
      ArticleSource(_nhs, 'Period pain'),
      ArticleSource(_acog, 'Dysmenorrhea: Painful Periods'),
      ArticleSource(_mayo, 'Menstrual cramps'),
    ],
    related: ['period-heavy', 'move-cycle', 'period-pms'],
  ),
  Article(
    id: 'period-heavy',
    title: "Wie stark ist zu stark?",
    category: ArticleCategory.periods,
    summary:
        "Starke Perioden sind häufig und oft gut behandelbar. Einfache "
        "Anzeichen helfen dir einzuschätzen, ob deine Blutung stärker ist als "
        "üblich.",
    emoji: 'drop',
    sections: [
      ArticleSection(
        paragraphs: [
          "Es ist schwer zu wissen, wie eine starke Periode aussieht, wenn du "
              "nur deine eigene kennst. Starke Menstruationsblutungen sind "
              "häufig, und es lohnt sich, die Anzeichen zu kennen, denn sie "
              "können dich müde machen und zu Eisenmangel führen.",
        ],
      ),
      ArticleSection(
        heading: "Anzeichen für eine starke Blutung",
        bullets: [
          "Du durchnässt mehrere Stunden hintereinander jede Stunde eine "
              "Binde oder einen Tampon.",
          "Du brauchst zwei Produkte gleichzeitig oder musst nachts wechseln.",
          "Du verlierst Blutklümpchen, die etwa so groß wie eine Münze oder "
              "größer sind.",
          "Eine Periode dauert länger als 7 Tage.",
          "Du planst deine Tage um deine Periode herum oder blutest durch "
              "die Kleidung.",
          "Du fühlst dich während der Periode sehr müde oder kurzatmig.",
        ],
      ),
      ArticleSection(
        heading: "Mögliche Gründe",
        paragraphs: [
          "Manchmal gibt es keine klare Ursache. In anderen Fällen hängen "
              "starke Perioden mit Myomen, Polypen, Endometriose, einer "
              "Blutgerinnungsstörung, Schilddrüsenproblemen oder manchen "
              "Verhütungsmethoden zusammen. Eine Ärztin oder ein Arzt kann "
              "das abklären und die Möglichkeiten mit dir besprechen.",
        ],
      ),
      ArticleSection(
        heading: "Eintragen hilft",
        paragraphs: [
          "Wenn du deine Blutungsstärke jeden Tag einträgst, ergibt das ein "
              "klareres Bild als die Erinnerung. So kannst du bei einem "
              "Termin besser erklären, was los ist.",
        ],
      ),
      ArticleSection(
        heading: "Du musst das nicht einfach hinnehmen",
        paragraphs: [
          "Viele denken, mit starken Perioden müsse man einfach leben. Das "
              "stimmt nicht. Es gibt verschiedene Möglichkeiten, damit "
              "umzugehen, und eine Ärztin oder ein Arzt kann dir helfen, die "
              "passende zu finden.",
        ],
      ),
    ],
    doctorNote:
        "Geh zur Ärztin oder zum Arzt, wenn starke Perioden deinen Alltag "
        "beeinträchtigen oder dir eines der oben genannten Anzeichen "
        "auffällt. Hol dir sofort Hilfe, wenn du über mehr als 2 Stunden "
        "mehr als eine Binde oder einen Tampon pro Stunde durchnässt oder "
        "dich schwach oder schwindlig fühlst.",
    sources: [
      ArticleSource(_nhs, 'Heavy periods'),
      ArticleSource(_acog, 'Heavy Menstrual Bleeding'),
      ArticleSource(_cdc, 'Heavy Menstrual Bleeding'),
    ],
    related: ['iron-periods', 'period-products', 'cycle-normal'],
  ),
  Article(
    id: 'period-pms',
    title: "PMS: die Tage vor deiner Periode",
    category: ArticleCategory.periods,
    summary:
        "Blähungen, empfindliche Brüste, gedrückte Stimmung oder Heißhunger in "
        "der Woche vor der Periode sind häufig. Das steckt dahinter.",
    emoji: 'worried',
    sections: [
      ArticleSection(
        paragraphs: [
          "Das prämenstruelle Syndrom (PMS) bezeichnet körperliche und "
              "seelische Beschwerden, die in den ein bis zwei Wochen vor der "
              "Periode auftreten und nachlassen, sobald die Blutung beginnt. "
              "Die meisten Menschen, die menstruieren, bemerken zumindest "
              "einige davon.",
        ],
      ),
      ArticleSection(
        heading: "Häufige Symptome",
        bullets: [
          "Blähungen, empfindliche Brüste, Kopfschmerzen oder Pickel.",
          "Müdigkeit oder Schlafprobleme.",
          "Heißhunger.",
          "Reizbarkeit, Angst, Traurigkeit oder Stimmungsschwankungen.",
        ],
      ),
      ArticleSection(
        heading: "Warum es passiert",
        paragraphs: [
          "PMS hängt mit dem Anstieg und Abfall der Hormone nach dem Eisprung "
              "zusammen. Warum manche es stark spüren und andere kaum, ist "
              "noch nicht vollständig geklärt.",
        ],
      ),
      ArticleSection(
        heading: "Was helfen kann",
        bullets: [
          "Regelmäßige Bewegung, auch kurze Spaziergänge.",
          "Regelmäßige Mahlzeiten und in den Tagen vor der Periode weniger "
              "Salz, Koffein und Alkohol.",
          "Genug Schlaf und Zeit zum Abschalten.",
          "Symptome 2 oder 3 Zyklen lang eintragen, um dein Muster zu sehen.",
        ],
      ),
      ArticleSection(
        heading: "Wenn es mehr als PMS ist",
        paragraphs: [
          "Bei manchen sind die Beschwerden so stark, dass sie die Arbeit, "
              "Beziehungen oder das eigene Selbstbild beeinträchtigen. Das "
              "kann eine prämenstruelle dysphorische Störung (PMDS) sein. Sie "
              "ist eine echte Erkrankung, und es gibt Unterstützung.",
        ],
      ),
      ArticleSection(
        heading: "Deine Einträge als Wegweiser",
        paragraphs: [
          "Wenn du weißt, welche Tage meist schwerer sind, kannst du "
              "vorausplanen: früher schlafen gehen, weniger Arbeit einplanen "
              "oder ein ruhigeres Wochenende machen.",
        ],
      ),
    ],
    doctorNote:
        "Geh zur Ärztin oder zum Arzt, wenn die Beschwerden deinen Alltag "
        "schwer machen oder nach Beginn der Periode nicht nachlassen. Wenn "
        "du jemals Gedanken hast, dir selbst etwas anzutun, wende dich sofort "
        "an den Notruf oder ein Krisentelefon.",
    sources: [
      ArticleSource(_nhs, 'PMS (premenstrual syndrome)'),
      ArticleSource(_acog, 'Premenstrual Syndrome (PMS)'),
      ArticleSource(_owh, 'Premenstrual syndrome (PMS)'),
    ],
    related: ['mood-cycle', 'bloating', 'period-cramps'],
  ),
  Article(
    id: 'period-products',
    title: "Binden, Tampons, Tassen und Periodenunterwäsche",
    category: ArticleCategory.periods,
    summary:
        "Es gibt nicht die eine richtige Wahl. Ein kurzer Überblick über die "
        "wichtigsten Periodenprodukte und ihre sichere Anwendung.",
    emoji: 'hibiscus',
    sections: [
      ArticleSection(
        paragraphs: [
          "Das beste Periodenprodukt ist das, mit dem du dich wohlfühlst und "
              "das zu deinem Tag passt. Viele nutzen mehr als eins, zum "
              "Beispiel tagsüber eine Menstruationstasse und nachts "
              "Periodenunterwäsche.",
        ],
      ),
      ArticleSection(
        heading: "Die wichtigsten Möglichkeiten",
        bullets: [
          "Binden werden in die Unterwäsche geklebt. Wechsle sie alle paar "
              "Stunden oder früher, wenn sie sich voll anfühlen.",
          "Tampons werden in die Vagina eingeführt. Nimm die niedrigste "
              "Saugstärke, die du brauchst, und wechsle sie alle 4 bis 8 "
              "Stunden.",
          "Menstruationstassen und -scheiben fangen das Blut auf, statt es "
              "aufzusaugen. Leere und reinige sie so, wie es in der Anleitung "
              "des Herstellers steht.",
          "Periodenunterwäsche hat eine saugfähige Schicht und wird nach dem "
              "Tragen gewaschen. Sie eignet sich für leichte Tage oder als "
              "zusätzlicher Schutz.",
        ],
      ),
      ArticleSection(
        heading: "Ein Wort zum toxischen Schocksyndrom",
        paragraphs: [
          "Das toxische Schocksyndrom (TSS) ist eine seltene, aber schwere "
              "Infektion, die mit Tampons und anderen im Körper getragenen "
              "Produkten in Verbindung gebracht wird. Regelmäßiges Wechseln "
              "und die niedrigste Saugstärke, die du brauchst, senken das "
              "Risiko.",
        ],
      ),
      ArticleSection(
        heading: "Eine nützliche Gewohnheit",
        paragraphs: [
          "Wie oft du Produkte wechselst, ist auch ein einfacher Weg, deine "
              "Blutung einzuschätzen. Wenn du viel öfter wechseln musst als "
              "früher, lohnt es sich, das in deinen Einträgen festzuhalten.",
        ],
      ),
      ArticleSection(
        heading: "Komfort und Kosten",
        paragraphs: [
          "Wiederverwendbare Produkte wie Tassen und Periodenunterwäsche "
              "kosten anfangs mehr, können aber mit der Zeit Geld und Müll "
              "sparen. Probier aus, was zu deinem Körper, deinem Budget und "
              "deiner Routine passt. Du kannst dich jederzeit umentscheiden.",
        ],
      ),
    ],
    doctorNote:
        "Hol dir sofort medizinische Hilfe, wenn du dich beim Tragen eines "
        "Tampons oder einer Tasse plötzlich sehr krank fühlst, mit hohem "
        "Fieber, einem Ausschlag wie Sonnenbrand, Erbrechen, Durchfall oder "
        "Schwindel. Entferne das Produkt sofort.",
    sources: [
      ArticleSource(_fda, 'The Facts on Tampons—and How to Use Them Safely'),
      ArticleSource(_nhs, 'Toxic shock syndrome'),
    ],
    related: ['period-heavy', 'period-cramps', 'cycle-normal'],
  ),

  // ------------------------------------------------------------- symptoms
  Article(
    id: 'bloating',
    title: "Blähbauch rund um die Periode",
    category: ArticleCategory.symptoms,
    summary:
        "Dieses straffe, aufgeblähte Gefühl kommt und geht oft mit deinem "
        "Zyklus. Warum es entsteht und ein paar sanfte Wege, es zu lindern.",
    emoji: 'bloating',
    sections: [
      ArticleSection(
        paragraphs: [
          "Viele fühlen sich in den Tagen vor und während der Periode "
              "aufgebläht. Dein Bauch kann sich voll, gespannt oder "
              "geschwollen anfühlen, und deine Jeans sitzt ein paar Tage lang "
              "vielleicht anders.",
        ],
      ),
      ArticleSection(
        heading: "Warum es passiert",
        paragraphs: [
          "Hormonelle Veränderungen in der zweiten Zyklushälfte können dazu "
              "führen, dass der Körper mehr Wasser einlagert. Sie können auch "
              "die Verdauung etwas verlangsamen, was Blähungen und ein "
              "Schweregefühl verstärken kann.",
        ],
      ),
      ArticleSection(
        heading: "Sanfte Dinge zum Ausprobieren",
        bullets: [
          "Iss kleinere Mahlzeiten öfter, und iss langsam.",
          "Halte dich bei sehr salzigen Lebensmitteln zurück, sie können die "
              "Wassereinlagerung verstärken.",
          "Trink über den Tag verteilt Wasser.",
          "Beweg dich ein wenig. Ein Spaziergang nach dem Essen kann helfen.",
          "Achte darauf, ob kohlensäurehaltige Getränke oder bestimmte "
              "Lebensmittel es schlimmer machen.",
        ],
      ),
      ArticleSection(
        heading: "Nutze deine Einträge",
        paragraphs: [
          "Wenn der Blähbauch in jedem Zyklus zum gleichen Zeitpunkt auftritt "
              "und nach Beginn der Periode verschwindet, hängt er "
              "wahrscheinlich mit deinen Hormonen zusammen. Ein Blähbauch, "
              "der an den meisten Tagen bleibt, egal an welchem Zyklustag, "
              "ist etwas anderes und sollte abgeklärt werden.",
        ],
      ),
      ArticleSection(
        heading: "Meist geht es vorbei",
        paragraphs: [
          "Zyklusbedingte Blähungen lassen oft ein oder zwei Tage nach Beginn "
              "der Blutung nach. Bequeme Kleidung und ein bisschen Geduld "
              "können diese Tage leichter machen.",
        ],
      ),
    ],
    doctorNote:
        "Geh zur Ärztin oder zum Arzt, wenn du dich 3 Wochen oder länger an "
        "den meisten Tagen aufgebläht fühlst oder wenn der Blähbauch mit "
        "unerklärlichem Gewichtsverlust, Blut im Stuhl, anhaltenden "
        "Bauchschmerzen oder einem sehr schnellen Sättigungsgefühl einhergeht.",
    sources: [
      ArticleSource(_nhs, 'Bloating'),
      ArticleSource(_nhs, 'PMS (premenstrual syndrome)'),
    ],
    related: ['period-pms', 'move-cycle', 'headaches'],
  ),
  Article(
    id: 'headaches',
    title: "Kopfschmerzen und dein Zyklus",
    category: ArticleCategory.symptoms,
    summary:
        "Manche Kopfschmerzen folgen einem monatlichen Rhythmus. Welche Rolle "
        "Hormone spielen und wie ein einfaches Tagebuch dir und deiner "
        "Ärztin oder deinem Arzt helfen kann.",
    emoji: 'headache',
    sections: [
      ArticleSection(
        paragraphs: [
          "Wenn deine Kopfschmerzen rund um deine Periode zu kommen scheinen, "
              "bildest du dir das nicht ein. Bei manchen hängen "
              "Migräneattacken mit dem Menstruationszyklus zusammen.",
        ],
      ),
      ArticleSection(
        heading: "Der Zusammenhang mit Hormonen",
        paragraphs: [
          "Kurz vor Beginn der Periode sinkt das Östrogen. Bei Menschen, die "
              "empfindlich darauf reagieren, kann dieser Abfall Kopfschmerzen "
              "oder eine Migräneattacke auslösen, oft im Zeitraum von 2 Tagen "
              "vor bis 3 Tage nach Beginn der Blutung.",
        ],
      ),
      ArticleSection(
        heading: "Führe ein Kopfschmerztagebuch",
        paragraphs: [
          "Trag die Tage mit Kopfschmerzen zusammen mit deiner Periode ein. "
              "Nach 2 oder 3 Zyklen zeigt sich vielleicht ein Muster. Diese "
              "Aufzeichnungen sind sehr hilfreich, wenn du mit einer Ärztin "
              "oder einem Arzt darüber sprichst.",
        ],
      ),
      ArticleSection(
        heading: "Alltagsgewohnheiten, die helfen können",
        bullets: [
          "Regelmäßige Mahlzeiten und genug Wasser.",
          "Ein fester Schlafrhythmus, auch am Wochenende.",
          "Auf andere Auslöser achten, zum Beispiel ausgelassene Mahlzeiten "
              "oder Stress.",
        ],
      ),
      ArticleSection(
        heading: "Migräne und Verhütung",
        paragraphs: [
          "Wenn du Migräne mit Aura hast (zum Beispiel Lichtblitze oder "
              "Zickzacklinien vor den Kopfschmerzen), sag das der Person, die "
              "dir deine Verhütung verschreibt, denn das kann beeinflussen, "
              "welche Methoden geeignet sind.",
        ],
      ),
      ArticleSection(
        heading: "Ruh dich aus, wenn du es brauchst",
        paragraphs: [
          "Während einer Attacke hilft vielen ein dunkler, ruhiger Raum. Wenn "
              "Kopfschmerzen deine Arbeit oder dein Studium oft "
              "beeinträchtigen, ist das ein guter Grund, dir Hilfe zu holen, "
              "statt dich durchzukämpfen.",
        ],
      ),
    ],
    doctorNote:
        "Geh zur Ärztin oder zum Arzt, wenn Kopfschmerzen häufig, stark oder "
        "anders als sonst sind. Hol dir Notfallhilfe bei plötzlichen, sehr "
        "starken Kopfschmerzen oder bei Kopfschmerzen mit steifem Nacken und "
        "Fieber, Verwirrtheit, Schwäche, verwaschener Sprache oder "
        "Sehverlust.",
    sources: [
      ArticleSource(_nhs, 'Migraine'),
      ArticleSource(_nhs, 'Headaches'),
    ],
    related: ['sleep-cycle', 'period-pms', 'stress-cycle'],
  ),
  Article(
    id: 'discharge',
    title: "Vaginaler Ausfluss im Laufe des Monats",
    category: ArticleCategory.symptoms,
    summary:
        "Ausfluss ist normal und verändert sich im Laufe deines Zyklus. Was "
        "typisch ist und welche Veränderungen du abklären lassen solltest.",
    emoji: 'sparkles',
    sections: [
      ArticleSection(
        paragraphs: [
          "Ausfluss ist eine Flüssigkeit, die von Gebärmutterhals und Vagina "
              "gebildet wird. Er hält die Vagina sauber und feucht und hilft, "
              "sie vor Infektionen zu schützen. Menge und Beschaffenheit "
              "ändern sich mit deinen Hormonen.",
        ],
      ),
      ArticleSection(
        heading: "Ein typisches Muster",
        bullets: [
          "Direkt nach der Periode: wenig oder keiner, oder leicht klebrig.",
          "Vor dem Eisprung: cremiger, dann feuchter.",
          "Rund um den Eisprung: klar, glitschig und dehnbar, ein bisschen "
              "wie rohes Eiweiß.",
          "Nach dem Eisprung: dicker und weniger.",
        ],
      ),
      ArticleSection(
        heading: "Pflege des Intimbereichs",
        paragraphs: [
          "Die Vagina reinigt sich selbst. Es reicht, den äußeren Bereich mit "
              "Wasser oder einer milden, unparfümierten Seife zu waschen. "
              "Vaginalspülungen und parfümierte Produkte können das "
              "natürliche Gleichgewicht stören.",
        ],
      ),
      ArticleSection(
        heading: "Veränderungen, auf die du achten solltest",
        paragraphs: [
          "Eine Veränderung, die für dich neu ist, verdient Aufmerksamkeit, "
              "zum Beispiel ein starker fischiger Geruch, eine grüne, gelbe "
              "oder graue Farbe, eine dicke, weiße, bröckelige Konsistenz wie "
              "Hüttenkäse oder Juckreiz und Wundsein.",
        ],
      ),
      ArticleSection(
        heading: "Ausfluss und deine fruchtbaren Tage",
        paragraphs: [
          "Der klare, dehnbare Ausfluss rund um den Eisprung hilft Spermien "
              "beim Vorankommen. Manche nutzen ihn als ein Zeichen für ihr "
              "fruchtbares Fenster. Er ist eine Schätzung wie jedes andere "
              "Zeichen und allein keine zuverlässige Methode, um eine "
              "Schwangerschaft zu verhindern.",
        ],
        bullets: [
          "Leichte Schmierblutungen allein können vorkommen, aber trag sie "
              "ein, damit du siehst, ob sie wiederkommen.",
        ],
      ),
    ],
    doctorNote:
        "Geh zur Ärztin oder zum Arzt oder in eine Beratungsstelle für "
        "sexuelle Gesundheit, wenn sich Farbe, Geruch oder Beschaffenheit "
        "deines Ausflusses ändern oder er mit Juckreiz, Brennen, Schmerzen "
        "beim Wasserlassen, Unterleibsschmerzen oder Blutungen zwischen den "
        "Perioden oder nach dem Sex einhergeht.",
    sources: [
      ArticleSource(_nhs, 'Vaginal discharge'),
      ArticleSource(_owh, 'Vaginal yeast infections'),
    ],
    related: ['fertile-window', 'cycle-phases', 'ovulation-tests'],
  ),
  Article(
    id: 'sleep-cycle',
    title: "Schlaf im Laufe deines Zyklus",
    category: ArticleCategory.symptoms,
    summary:
        "Unruhige Nächte vor der Periode sind häufig. Wie Hormone deinen "
        "Schlaf beeinflussen und kleine Gewohnheiten, die ihn unterstützen.",
    emoji: 'moon',
    sections: [
      ArticleSection(
        paragraphs: [
          "Manche schlafen den ganzen Monat gut. Andere bemerken in den Tagen "
              "vor der Periode einen leichteren, unruhigeren Schlaf oder sind "
              "während der Periode besonders müde.",
        ],
      ),
      ArticleSection(
        heading: "Was sich verändert",
        paragraphs: [
          "Nach dem Eisprung steigt das Progesteron und deine "
              "Körpertemperatur erhöht sich leicht. Ein wärmerer Körper kann "
              "das Ein- und Durchschlafen erschweren. Auch Krämpfe, "
              "Kopfschmerzen und gedrückte Stimmung vor der Periode können "
              "der Erholung im Weg stehen.",
        ],
      ),
      ArticleSection(
        heading: "Gewohnheiten, die den Schlaf unterstützen",
        bullets: [
          "Geh jeden Tag ungefähr zur gleichen Zeit ins Bett und steh zur "
              "gleichen Zeit auf.",
          "Halte dein Schlafzimmer kühl, dunkel und ruhig.",
          "Reduziere Koffein am Nachmittag und Abend.",
          "Leg Bildschirme eine Weile vor dem Schlafengehen weg.",
          "Nutze in Nächten mit starker Blutung einen Schutz, dem du "
              "vertraust, damit du dir keine Sorgen ums Auslaufen machen "
              "musst.",
        ],
      ),
      ArticleSection(
        heading: "Achte auf dein Muster",
        paragraphs: [
          "Wenn du Schlaf und Energie ein paar Zyklen lang einträgst, siehst "
              "du, ob sich schlechte Nächte vor der Periode häufen. Wenn du "
              "das weißt, kannst du leichter eine ruhigere Woche planen.",
        ],
      ),
      ArticleSection(
        heading: "Ruhe zählt auch",
        paragraphs: [
          "Wenn der Schlaf zu kurz kommt, können ein ruhigerer Abend und eine "
              "kurze Pause am Tag dir helfen, durch den Tag zu kommen. Sei an "
              "Tagen mit wenig Energie sanft zu dir.",
        ],
      ),
    ],
    doctorNote:
        "Geh zur Ärztin oder zum Arzt, wenn du mehrere Wochen lang schlecht "
        "schläfst und das deinen Alltag beeinträchtigt, wenn du laut "
        "schnarchst oder im Schlaf Atemaussetzer hast, oder wenn gedrückte "
        "Stimmung dich wach hält.",
    sources: [
      ArticleSource(_nhs, 'Insomnia'),
      ArticleSource(_owh, 'Premenstrual syndrome (PMS)'),
    ],
    related: ['mood-cycle', 'headaches', 'stress-cycle'],
  ),

  // ------------------------------------------------------------ fertility
  Article(
    id: 'fertile-window',
    title: "Dein fruchtbares Fenster, einfach erklärt",
    category: ArticleCategory.fertility,
    summary:
        "Eine Schwangerschaft ist nur an manchen Tagen des Zyklus möglich. "
        "Wie das fruchtbare Fenster funktioniert und warum App-Daten "
        "Schätzungen sind.",
    emoji: 'seedling',
    sections: [
      ArticleSection(
        paragraphs: [
          "Das fruchtbare Fenster ist die Zeit in jedem Zyklus, in der Sex zu "
              "einer Schwangerschaft führen kann. Es ist etwa 6 Tage lang: "
              "die 5 Tage vor dem Eisprung und der Tag des Eisprungs selbst.",
        ],
      ),
      ArticleSection(
        heading: "Warum genau diese Tage",
        paragraphs: [
          "Spermien können im Körper bis zu etwa 5 Tage überleben. Eine "
              "Eizelle lebt nach ihrer Freisetzung etwa 12 bis 24 Stunden. "
              "Eine Schwangerschaft ist daher am wahrscheinlichsten, wenn "
              "schon Spermien warten, wenn die Eizelle ankommt.",
        ],
      ),
      ArticleSection(
        heading: "Den Eisprung finden",
        paragraphs: [
          "Der Eisprung findet meist etwa 12 bis 16 Tage vor der nächsten "
              "Periode statt, nicht immer an Tag 14. Anzeichen können klarer, "
              "dehnbarer Ausfluss, ein positiver Ovulationstest oder ein "
              "kleiner, anhaltender Anstieg der Körpertemperatur nach dem "
              "Eisprung sein.",
        ],
      ),
      ArticleSection(
        heading: "Schätzungen, keine Garantien",
        paragraphs: [
          "Petaly schätzt dein fruchtbares Fenster anhand der Periodendaten, die "
              "du einträgst. Der Eisprung kann sich von Zyklus zu Zyklus "
              "verschieben, deshalb kann die Schätzung danebenliegen, "
              "besonders bei unregelmäßigen Zyklen. Sie ist keine "
              "Verhütungsmethode.",
        ],
      ),
      ArticleSection(
        heading: "Zeichen, auf die du achten kannst",
        paragraphs: [
          "Wenn du mehrere Zeichen kombinierst, kann deine Schätzung "
              "nützlicher werden. Manche verfolgen Ausfluss, Ovulationstests "
              "und Periodendaten zusammen. Jedes Zeichen allein hat Grenzen, "
              "also achte auf das Muster über mehrere Zyklen.",
        ],
      ),
    ],
    doctorNote:
        "Wenn du eine Schwangerschaft vermeiden möchtest, sprich mit einer "
        "Ärztin, einem Arzt, einer Pflegekraft oder in der Apotheke über "
        "Verhütung. Wenn du schwanger werden möchtest und deine Zyklen sehr "
        "unregelmäßig sind, hol dir früh ärztlichen Rat.",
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
    title: "So funktionieren Ovulationstests",
    category: ArticleCategory.fertility,
    summary:
        "Ovulationstests für zu Hause erkennen einen Hormonanstieg vor dem "
        "Eisprung. Wann du mit dem Testen beginnst und wie du die Ergebnisse "
        "liest.",
    emoji: 'eyes',
    sections: [
      ArticleSection(
        paragraphs: [
          "Ovulationstests, auch LH-Tests oder Eisprungtests genannt, prüfen "
              "deinen Urin auf das luteinisierende Hormon (LH). LH steigt 1 "
              "bis 2 Tage, bevor ein Eierstock eine Eizelle freigibt, stark "
              "an.",
        ],
      ),
      ArticleSection(
        heading: "Wann du testen solltest",
        bullets: [
          "Beginne ein paar Tage, bevor du deinen Eisprung erwartest. Bei "
              "einem 28-Tage-Zyklus ist das oft etwa an Tag 10 oder 11.",
          "Teste jeden Tag ungefähr zur gleichen Zeit und folge der Anleitung "
              "des Tests zu Uhrzeit und Trinkmenge.",
          "Teste weiter, bis du ein positives Ergebnis siehst.",
        ],
      ),
      ArticleSection(
        heading: "Das Ergebnis lesen",
        paragraphs: [
          "Ein positives Ergebnis bedeutet, dass der LH-Anstieg begonnen hat "
              "und der Eisprung wahrscheinlich etwa innerhalb des nächsten "
              "Tages stattfindet. Der Tag des positiven Tests und der Tag "
              "danach sind die fruchtbarsten.",
        ],
      ),
      ArticleSection(
        heading: "Grenzen, die du kennen solltest",
        paragraphs: [
          "Ein positiver Test beweist nicht, dass eine Eizelle freigesetzt "
              "wurde. Manche Erkrankungen wie PCOS können an vielen Tagen "
              "positive Ergebnisse liefern. Auch manche Medikamente können "
              "die Ergebnisse beeinflussen, also lies die Packungsbeilage. "
              "Du kannst Tests in Petaly eintragen, um sie neben deinem Zyklus "
              "zu sehen.",
        ],
      ),
      ArticleSection(
        heading: "Tipps für klarere Ergebnisse",
        paragraphs: [
          "Lies das Ergebnis innerhalb der Zeit ab, die in der "
              "Packungsbeilage steht, denn danach können sich die Linien "
              "verändern. Wenn deine Zyklen stark schwanken, musst du "
              "vielleicht früher anfangen und mehr Tests verwenden.",
        ],
      ),
    ],
    doctorNote:
        "Sprich mit einer Ärztin oder einem Arzt, wenn du über mehrere "
        "Zyklen nie ein positives Ergebnis bekommst, wenn deine Periode sehr "
        "unregelmäßig ist oder wenn du seit einem Jahr versuchst, schwanger "
        "zu werden (oder seit 6 Monaten, wenn du 35 oder älter bist).",
    sources: [
      ArticleSource(_mayo, 'Ovulation signs: When is conception most likely?'),
      ArticleSource(_nhs, 'Trying to get pregnant'),
    ],
    related: ['fertile-window', 'ttc-first-steps', 'cycle-irregular'],
  ),
  Article(
    id: 'ttc-first-steps',
    title: "Kinderwunsch: die ersten Schritte",
    category: ArticleCategory.fertility,
    summary:
        "Du denkst über ein Baby nach? Ein paar einfache Schritte vor und "
        "während des Versuchens können einen gesunden Start unterstützen.",
    emoji: 'heart',
    sections: [
      ArticleSection(
        paragraphs: [
          "Schwanger zu werden kann dauern, auch wenn alles gut funktioniert. "
              "Die meisten Paare, die regelmäßig ungeschützten Sex haben, "
              "werden innerhalb eines Jahres schwanger.",
        ],
      ),
      ArticleSection(
        heading: "Bevor du anfängst",
        bullets: [
          "Nimm täglich ein Folsäurepräparat (400 Mikrogramm ist die übliche "
              "Empfehlung), und zwar schon bevor du anfängst, es zu "
              "versuchen, bis zur 12. Schwangerschaftswoche. Es hilft, "
              "bestimmten Fehlbildungen von Gehirn und Wirbelsäule "
              "vorzubeugen.",
          "Besprich alle Medikamente, die du nimmst, mit einer Ärztin, einem "
              "Arzt oder in der Apotheke.",
          "Hör mit dem Rauchen auf und verzichte auf Alkohol, wenn du kannst.",
          "Frag nach, ob deine Impfungen und Vorsorgeuntersuchungen auf dem "
              "neuesten Stand sind.",
        ],
      ),
      ArticleSection(
        heading: "Während ihr es versucht",
        paragraphs: [
          "Wenn ihr im ganzen Zyklus alle 2 bis 3 Tage Sex habt, sind "
              "wahrscheinlich Spermien da, wenn das fruchtbare Fenster "
              "beginnt. Du musst es nicht perfekt timen. Wenn du deine "
              "Periode einträgst, siehst du deine übliche Zykluslänge.",
        ],
      ),
      ArticleSection(
        heading: "Achtet aufeinander",
        paragraphs: [
          "Der Kinderwunsch kann emotional sein. Es ist in Ordnung, beim "
              "Tracking Pausen zu machen, wenn es sich nach Druck anfühlt.",
        ],
      ),
      ArticleSection(
        heading: "Eine gesunde Routine für beide",
        paragraphs: [
          "Gut essen, aktiv bleiben, ein gesundes Gewicht halten und wenig "
              "Alkohol trinken kann die Fruchtbarkeit aller Beteiligten "
              "unterstützen, nicht nur die der Person, die schwanger werden "
              "würde.",
        ],
      ),
    ],
    doctorNote:
        "Geh zur Ärztin oder zum Arzt, wenn du es seit 12 Monaten versuchst "
        "(oder seit 6 Monaten, wenn du 35 oder älter bist), oder früher, "
        "wenn deine Periode unregelmäßig ist oder ausbleibt oder du von einer "
        "Erkrankung weißt, die die Fruchtbarkeit beeinflussen kann.",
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
    title: "Frühe Schwangerschaftsanzeichen und wann du testen solltest",
    category: ArticleCategory.pregnancy,
    summary:
        "Eine ausbleibende Periode ist das bekannteste Anzeichen, aber nicht "
        "das einzige. Wann ein Test für zu Hause das zuverlässigste Ergebnis "
        "liefert.",
    emoji: 'hourglass',
    sections: [
      ArticleSection(
        paragraphs: [
          "Eine frühe Schwangerschaft kann sich sehr ähnlich anfühlen wie die "
              "Tage vor der Periode, deshalb ist sie allein an den Symptomen "
              "schwer zu erkennen.",
        ],
      ),
      ArticleSection(
        heading: "Mögliche frühe Anzeichen",
        bullets: [
          "Eine ausbleibende Periode.",
          "Übelkeit, mit oder ohne Erbrechen.",
          "Schmerzende oder empfindliche Brüste.",
          "Starke Müdigkeit.",
          "Häufiger zur Toilette müssen.",
          "Leichte Schmierblutungen um die Zeit, in der deine Periode fällig "
              "gewesen wäre.",
        ],
      ),
      ArticleSection(
        heading: "Wann du einen Test machen solltest",
        paragraphs: [
          "Schwangerschaftstests für zu Hause weisen ein Hormon namens hCG im "
              "Urin nach. Die meisten sind ab dem ersten Tag der ausbleibenden "
              "Periode am zuverlässigsten. Ein früherer Test kann negativ "
              "ausfallen, obwohl du schwanger bist. Wenn deine Periode "
              "weiterhin nicht kommt, teste ein paar Tage später noch einmal.",
        ],
      ),
      ArticleSection(
        heading: "Nächste Schritte",
        paragraphs: [
          "Wenn der Test positiv ist, wende dich an eine Ärztin, einen Arzt, "
              "eine Hebamme oder eine Praxis, um mit der "
              "Schwangerschaftsvorsorge zu beginnen. Wenn du nicht sicher "
              "bist, wie du zu dem Ergebnis stehst, können sie auch mit dir "
              "über deine Möglichkeiten sprechen.",
        ],
      ),
      ArticleSection(
        heading: "Wenn das Ergebnis negativ ist",
        paragraphs: [
          "Ein negativer Test ohne Periode kann trotzdem eine sehr frühe "
              "Schwangerschaft sein, oder dein Zyklus ist einfach verspätet. "
              "Teste in ein paar Tagen noch einmal und sprich mit einer "
              "Ärztin oder einem Arzt, wenn deine Periode nicht kommt.",
        ],
      ),
    ],
    doctorNote:
        "Hol dir sofort medizinische Hilfe, wenn du schwanger sein könntest "
        "und Blutungen mit starken Schmerzen auf einer Seite des Bauchs, "
        "Schmerzen in der Schulterspitze hast oder dich einer Ohnmacht nahe "
        "fühlst. Das können Anzeichen einer Eileiterschwangerschaft sein.",
    sources: [
      ArticleSource(_nhs, 'Signs and symptoms of pregnancy'),
      ArticleSource(_nhs, 'Doing a pregnancy test'),
      ArticleSource(_nhs, 'Ectopic pregnancy'),
    ],
    related: ['pregnancy-first-weeks', 'ttc-first-steps', 'cycle-irregular'],
  ),
  Article(
    id: 'pregnancy-first-weeks',
    title: "Die ersten Wochen nach einem positiven Test",
    category: ArticleCategory.pregnancy,
    summary:
        "Eine ruhige Checkliste für die ersten Wochen: wen du kontaktierst, "
        "womit du beginnst und was du meidest.",
    emoji: 'baby',
    sections: [
      ArticleSection(
        paragraphs: [
          "Ein positiver Test kann Freude, Sorgen oder beides auslösen. Du "
              "musst nicht alles auf einmal klären. Diese Schritte decken das "
              "Wichtigste ab.",
        ],
      ),
      ArticleSection(
        heading: "Vereinbare deinen ersten Termin",
        paragraphs: [
          "Wende dich an eine Ärztin, einen Arzt, eine Hebamme oder eine "
              "Praxis, um mit der Schwangerschaftsvorsorge zu beginnen. Frühe "
              "Untersuchungen helfen, alles zu erkennen, was Aufmerksamkeit "
              "braucht, und geben dir einen Ort für deine Fragen.",
        ],
      ),
      ArticleSection(
        heading: "Das Wichtigste im Alltag",
        bullets: [
          "Nimm weiterhin Folsäure, mindestens bis zur 12. Woche.",
          "Verzichte auf Alkohol und Rauchen. Es gibt keine bekannte sichere "
              "Alkoholmenge in der Schwangerschaft.",
          "Lass alle Medikamente und Nahrungsergänzungsmittel von einer "
              "Ärztin, einem Arzt oder in der Apotheke prüfen.",
          "Frag nach Lebensmitteln, die du meiden solltest, etwa manche "
              "Rohmilchkäse und nicht durchgegartes Fleisch.",
          "Halte deinen Koffeinkonsum niedrig.",
        ],
      ),
      ArticleSection(
        heading: "Häufige Empfindungen am Anfang",
        paragraphs: [
          "Müdigkeit, Übelkeit und empfindliche Brüste sind in den ersten "
              "Wochen häufig. Kleine, häufige Mahlzeiten und Ruhe können "
              "helfen. Dein Betreuungsteam kann dir mehr vorschlagen, wenn "
              "die Übelkeit schwer zu bewältigen ist.",
        ],
      ),
      ArticleSection(
        heading: "Achte auch auf deine Psyche",
        paragraphs: [
          "Große Neuigkeiten können gemischte Gefühle auslösen. Es ist normal, "
              "an einem Tag aufgeregt und am nächsten besorgt zu sein. Sprich "
              "mit Menschen, denen du vertraust, und sag deinem "
              "Betreuungsteam Bescheid, wenn Sorgen oder gedrückte Stimmung "
              "anhalten.",
        ],
        bullets: [
          "Schreib dir deine Fragen vor den Terminen auf, damit du sie nicht "
              "vergisst.",
        ],
      ),
    ],
    doctorNote:
        "Wende dich dringend an eine Ärztin, einen Arzt oder eine Hebamme, "
        "wenn du Blutungen, Krämpfe oder starke Schmerzen hast, wenn du weder "
        "Essen noch Trinken bei dir behalten kannst oder wenn du hohes Fieber "
        "hast.",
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
    title: "Warum sich deine Stimmung mit deinem Zyklus ändert",
    category: ArticleCategory.mind,
    summary:
        "Eine Woche strahlend, die nächste antriebslos: Das ist häufig. Wie "
        "Hormone dabei eine Rolle spielen können und wie du liebevoll mit "
        "dir umgehst.",
    emoji: 'thinking',
    sections: [
      ArticleSection(
        paragraphs: [
          "Deine Stimmung wird von vielem beeinflusst: Schlaf, Stress, "
              "Beziehungen, Gesundheit und mehr. Dein Zyklus ist einer dieser "
              "Faktoren. Viele bemerken Muster, sobald sie anfangen "
              "einzutragen, wie sie sich fühlen.",
        ],
      ),
      ArticleSection(
        heading: "Ein häufiges Muster",
        paragraphs: [
          "Manche fühlen sich energiegeladener und geselliger, wenn das "
              "Östrogen vor dem Eisprung steigt. In den Tagen vor der Periode, "
              "wenn die Hormone sinken, sind sie vielleicht reizbarer, "
              "näher am Wasser gebaut oder ängstlicher. Nicht alle haben "
              "dieses Muster, und auch das ist normal.",
        ],
      ),
      ArticleSection(
        heading: "Wie du dich unterstützen kannst",
        bullets: [
          "Plane leichtere Tage ein, wenn du dich voraussichtlich schlecht "
              "fühlst, falls das möglich ist.",
          "Beweg dich auf eine Art, die dir Freude macht.",
          "Halte regelmäßige Mahlzeiten und Schlafzeiten ein.",
          "Sprich mit jemandem, dem du vertraust, über deine Gefühle.",
          "Trag deine Stimmung ein, damit du siehst, ob sie deinem Zyklus "
              "folgt.",
        ],
      ),
      ArticleSection(
        heading: "Es sind nicht „nur die Hormone“",
        paragraphs: [
          "Deine Gefühle sind echt, egal woher sie kommen. Wenn gedrückte "
              "Stimmung fast den ganzen Monat anhält, hängt sie vielleicht "
              "nicht mit deinem Zyklus zusammen und verdient eigene "
              "Aufmerksamkeit.",
        ],
      ),
      ArticleSection(
        heading: "Sprich darüber",
        paragraphs: [
          "Wenn du den Menschen, die dir nahestehen, von deinem Muster "
              "erzählst, können sie dich besser verstehen, und die "
              "schwereren Tage fühlen sich weniger einsam an.",
        ],
      ),
    ],
    doctorNote:
        "Geh zur Ärztin oder zum Arzt, wenn gedrückte Stimmung oder Angst "
        "länger als 2 Wochen anhalten, wenn sie deinen Alltag schwer machen "
        "oder wenn Stimmungsschwankungen vor der Periode stark sind. Wenn du "
        "Gedanken hast, dir selbst etwas anzutun, wende dich sofort an den "
        "Notruf oder ein Krisentelefon.",
    sources: [
      ArticleSource(_nhs, 'PMS (premenstrual syndrome)'),
      ArticleSource(_owh, 'Premenstrual syndrome (PMS)'),
    ],
    related: ['stress-cycle', 'period-pms', 'sleep-cycle'],
  ),
  Article(
    id: 'stress-cycle',
    title: "Stress und dein Zyklus",
    category: ArticleCategory.mind,
    summary:
        "Ein stressiger Monat kann deine Periode verschieben. Wie Stress und "
        "Zyklus zusammenhängen und kleine Wege, die Last zu verringern.",
    emoji: 'lotus',
    sections: [
      ArticleSection(
        paragraphs: [
          "Prüfungen, ein Umzug, ein Verlust oder ein voller Monat bei der "
              "Arbeit können sich alle in deinem Zyklus zeigen. Eine späte "
              "Periode nach einer stressigen Zeit ist häufig.",
        ],
      ),
      ArticleSection(
        heading: "Wie Stress deinen Zyklus beeinflusst",
        paragraphs: [
          "Das Gehirn steuert die Hormone, die den Eisprung auslösen. "
              "Anhaltender Stress kann den Eisprung verzögern, wodurch sich "
              "deine Periode nach hinten verschiebt. Sehr starker Stress kann "
              "zusammen mit zu wenig Essen oder viel Sport die Periode eine "
              "Zeit lang ausbleiben lassen.",
        ],
      ),
      ArticleSection(
        heading: "Kleine Wege, Stress zu lindern",
        bullets: [
          "Langsames Atmen: ein paar Minuten lang auf 4 ein- und auf 6 "
              "ausatmen.",
          "Ein kurzer Spaziergang draußen.",
          "Regelmäßige Mahlzeiten und genug Schlaf.",
          "Diese Woche zu einer Sache Nein sagen.",
          "Mit einer Freundin, einem Familienmitglied oder einer Fachperson "
              "darüber sprechen.",
        ],
      ),
      ArticleSection(
        heading: "Schließ zuerst das Naheliegende aus",
        paragraphs: [
          "Wenn deine Periode ausbleibt und du Sex hattest, mach einen "
              "Schwangerschaftstest, bevor du es auf den Stress schiebst.",
        ],
      ),
      ArticleSection(
        heading: "Halte es in deinen Einträgen fest",
        paragraphs: [
          "Füge eine Notiz hinzu, wenn du eine stressige Woche hast. Später "
              "kannst du sehen, ob sich dein Zyklus danach verschoben hat. "
              "Solche Muster lassen deinen Körper weniger unberechenbar "
              "wirken.",
        ],
        bullets: ["Stress kann auch PMS und Krämpfe stärker wirken lassen."],
      ),
    ],
    doctorNote:
        "Geh zur Ärztin oder zum Arzt, wenn deine Periode 3 Monate oder "
        "länger ausbleibt und du nicht schwanger bist, oder wenn es dir "
        "schwerfällt, mit Stress umzugehen. Es gibt Unterstützung, und darum "
        "zu bitten ist ein starker Schritt.",
    sources: [
      ArticleSource(_nhs, 'Stopped or missed periods'),
      ArticleSource(_mayo, 'Stress management'),
    ],
    related: ['mood-cycle', 'cycle-irregular', 'sleep-cycle'],
  ),

  // ------------------------------------------------------------ nutrition
  Article(
    id: 'iron-periods',
    title: "Eisen, Periode und Müdigkeit",
    category: ArticleCategory.nutrition,
    summary:
        "Die monatliche Blutung verbraucht Eisen. Anzeichen für einen "
        "niedrigen Eisenspiegel und eisenreiche Lebensmittel.",
    emoji: 'herb',
    sections: [
      ArticleSection(
        paragraphs: [
          "Eisen hilft deinem Blut, Sauerstoff durch den Körper zu "
              "transportieren. Jede Periode verbraucht etwas davon, und starke "
              "Perioden sind ein häufiger Grund für Eisenmangel bei Menschen, "
              "die menstruieren.",
        ],
      ),
      ArticleSection(
        heading: "Anzeichen für einen niedrigen Eisenspiegel",
        bullets: [
          "Müdigkeit und Antriebslosigkeit, die sich durch Ruhe nicht "
              "bessern.",
          "Kurzatmigkeit oder Herzklopfen.",
          "Blasse Haut, Kopfschmerzen oder Frieren.",
        ],
      ),
      ArticleSection(
        heading: "Eisenreiche Lebensmittel",
        bullets: [
          "Rotes Fleisch, Geflügel und Fisch.",
          "Bohnen, Linsen und Kichererbsen.",
          "Dunkelgrünes Blattgemüse.",
          "Mit Eisen angereicherte Frühstücksflocken und Brote.",
          "Trockenobst, Nüsse und Samen.",
        ],
      ),
      ArticleSection(
        heading: "Hilf deinem Körper, es zu verwerten",
        paragraphs: [
          "Vitamin C, enthalten in Zitrusfrüchten, Paprika und Tomaten, hilft "
              "dem Körper, Eisen aus pflanzlichen Lebensmitteln aufzunehmen. "
              "Tee und Kaffee können die Aufnahme verringern, trink sie also "
              "lieber zwischen den Mahlzeiten als dazu.",
        ],
      ),
      ArticleSection(
        heading: "Zu Nahrungsergänzungsmitteln",
        paragraphs: [
          "Nimm keine Eisentabletten ohne ärztlichen Rat. Ein einfacher "
              "Bluttest kann zeigen, ob du sie brauchst, und zu viel Eisen "
              "kann schaden.",
        ],
      ),
      ArticleSection(
        heading: "Einfache Essensideen",
        paragraphs: [
          "Ein Bohnen-Chili mit Paprika, eine Linsensuppe mit einem Spritzer "
              "Zitrone oder angereicherte Frühstücksflocken mit einem Glas "
              "Orangensaft kombinieren Eisen mit Vitamin C.",
        ],
        bullets: [
          "Wenn du kein Fleisch isst, plane an den meisten Tagen Bohnen, "
              "Linsen, Tofu und angereicherte Lebensmittel ein.",
        ],
      ),
    ],
    doctorNote:
        "Geh zur Ärztin oder zum Arzt, wenn du dich ständig müde, kurzatmig "
        "oder schwindlig fühlst oder wenn du starke Perioden hast. Ein "
        "Bluttest kann deine Eisenwerte prüfen.",
    sources: [
      ArticleSource(_nhs, 'Iron deficiency anaemia'),
      ArticleSource(_mayo, 'Iron deficiency anemia'),
      ArticleSource(_who, 'Anaemia'),
    ],
    related: ['period-heavy', 'move-cycle', 'pregnancy-first-weeks'],
  ),
  Article(
    id: 'move-cycle',
    title: "Bewegung im Einklang mit deinem Zyklus",
    category: ArticleCategory.nutrition,
    summary:
        "Du kannst in jeder Phase Sport machen. Wie du auf deine Energie "
        "hörst und warum regelmäßige Bewegung Periodenbeschwerden lindern "
        "kann.",
    emoji: 'tulip',
    sections: [
      ArticleSection(
        paragraphs: [
          "Es gibt keine Zyklusphase, in der du aufhören musst, dich zu "
              "bewegen. Vielen hilft regelmäßige Aktivität bei Krämpfen, "
              "Stimmung und Schlaf.",
        ],
      ),
      ArticleSection(
        heading: "Hör auf deine Energie",
        bullets: [
          "Während der Periode: Sanfte Spaziergänge, Dehnen oder Yoga fühlen "
              "sich vielleicht am besten an. Mach mehr, wenn dir danach ist.",
          "In der Follikelphase: Die Energie steigt oft, eine gute Zeit für "
              "etwas Neues oder Intensiveres.",
          "Vor der Periode: Vielleicht sind dir gleichmäßigere, ruhigere "
              "Workouts lieber.",
        ],
      ),
      ArticleSection(
        heading: "Wie viel guttut",
        paragraphs: [
          "Die allgemeine Empfehlung für Erwachsene lautet mindestens 150 "
              "Minuten moderate Aktivität pro Woche, zum Beispiel zügiges "
              "Gehen oder Radfahren, plus muskelstärkende Übungen an 2 Tagen. "
              "Jede Bewegung zählt, und auch kurze Einheiten summieren sich.",
        ],
      ),
      ArticleSection(
        heading: "Die richtige Energiezufuhr zählt",
        paragraphs: [
          "Hartes Training ohne ausreichendes Essen kann die Periode "
              "ausbleiben lassen. Eine fehlende Periode bei einem aktiven "
              "Menschen ist ein Signal, kürzerzutreten und sich untersuchen "
              "zu lassen, kein Zeichen von Fitness.",
        ],
      ),
      ArticleSection(
        heading: "Hab Spaß dabei",
        paragraphs: [
          "Der beste Sport ist der, bei dem du dranbleibst. Tanzen, "
              "Schwimmen, Spazierengehen mit einer Freundin oder ein kurzes "
              "Workout zu Hause: Alles zählt. An schwereren Tagen sind fünf "
              "Minuten Dehnen trotzdem ein Erfolg.",
        ],
      ),
    ],
    doctorNote:
        "Geh zur Ärztin oder zum Arzt, wenn deine Periode ausbleibt oder "
        "unregelmäßig wird, während du viel trainierst, wenn Sport "
        "Brustschmerzen oder Ohnmacht auslöst, oder bevor du mit einer neuen "
        "Routine beginnst, wenn du eine Erkrankung hast oder schwanger bist.",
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
    title: "Deinen Zykluskalender lesen",
    category: ArticleCategory.app,
    summary: "So erscheinen eingetragene und geschätzte Tage im Kalender.",
    emoji: 'calendar',
    sections: [
      ArticleSection(
        paragraphs: [
          "Öffne Kalender und wähle einen Tag. Das Datum, das du als "
              "Periodenbeginn einträgst, ist der Ankerpunkt deines "
              "Zyklusverlaufs. Die Legende unterscheidet eingetragene "
              "Perioden von geschätzten Daten.",
          "Nutze die Jahresansicht, um zu einem früheren Monat zu springen. "
              "Wähle einen vergangenen Tag, um seinen Eintrag zu ändern.",
        ],
      ),
    ],
    related: ['app-journal', 'cycle-normal'],
  ),
  Article(
    id: 'app-low-energy',
    title: "Plane einen Tag mit wenig Energie",
    category: ArticleCategory.app,
    summary:
        "Nutze das Energielevel unter Heute, um einen leichteren Plan zu "
        "gestalten.",
    emoji: 'fatigue',
    sections: [
      ArticleSection(
        paragraphs: [
          "Wähle unter Heute das Energielevel, das sich für dich richtig "
              "anfühlt. Öffne die Bewegungsidee, um die Schritte zu sehen, "
              "oder tausche sie gegen eine andere Option.",
          "Wähle deine Bewegungszeit in den Einstellungen. Ein "
              "Zehn-Minuten-Plan ist eine Option, auch an Tagen, an denen du "
              "sonst dreißig wählst.",
        ],
      ),
    ],
    related: ['move-cycle', 'app-meals'],
  ),
  Article(
    id: 'app-journal',
    title: "Starte ein Symptomtagebuch",
    category: ArticleCategory.app,
    summary:
        "Trag Stimmungen und Symptome ein und schau sie dir dann in "
        "Einblicke an.",
    emoji: 'book',
    sections: [
      ArticleSection(
        paragraphs: [
          "Wähle einen Tag im Kalender. Trag die Stimmung und die Symptome "
              "ein, an die du dich erinnerst, und füge eine Notiz hinzu, wenn "
              "etwas mehr Kontext braucht.",
          "Öffne Einblicke, um deine Einträge gemeinsam anzusehen. Wenn du "
              "an verschiedenen Tagen dieselben Details einträgst, kannst du "
              "später leichter auf deine Erfahrungen zurückblicken.",
        ],
      ),
    ],
    related: ['period-pms', 'app-calendar'],
  ),
  Article(
    id: 'app-meals',
    title: "Wähle Mahlzeiten, die zu deinem Tag passen",
    category: ArticleCategory.app,
    summary:
        "Tausche die Essensideen unter Heute passend zu dem, was du da hast.",
    emoji: 'cravings',
    sections: [
      ArticleSection(
        paragraphs: [
          "Heute bietet dir zwei Essensideen. Tippe auf eine, um die "
              "Zubereitungsschritte zu lesen, oder tausche sie, wenn du andere "
              "Zutaten hast.",
          "Wähle in den Einstellungen Alles, Vegetarisch oder Vegan, um zu "
              "ändern, welche Ideen erscheinen.",
        ],
      ),
    ],
    related: ['iron-periods', 'app-low-energy'],
  ),
];
