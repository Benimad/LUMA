// The Advice library in Italian. Same articles, ids, order and sources as
// `articles.dart`. Education only, never diagnosis or treatment.

import 'package:cycle_app/features/advice/data/article.dart';

const _nhs = 'NHS';
const _acog = 'ACOG';
const _mayo = 'Mayo Clinic';
const _owh = "Office on Women's Health";
const _who = 'WHO';
const _cdc = 'CDC';
const _fda = 'FDA';

/// Every article in Italian, in the same order as `articles`.
const List<Article> articlesIt = [
  // ---------------------------------------------------------------- cycle
  Article(
    id: 'cycle-phases',
    title: "Le quattro fasi del tuo ciclo",
    category: ArticleCategory.cycle,
    summary:
        "Il tuo ciclo non è solo le mestruazioni. Ecco cosa fa il tuo corpo in ogni fase, e perché puoi sentirti diversa da una settimana all'altra.",
    emoji: 'blossom',
    sections: [
      ArticleSection(
        paragraphs: [
          "Un ciclo mestruale inizia il primo giorno delle mestruazioni e finisce il giorno prima delle successive. In questo periodo gli ormoni estrogeni e progesterone salgono e scendono. Questi cambiamenti sono dietro a molti degli alti e bassi che noti nel corpo e nell'umore.",
        ],
      ),
      ArticleSection(
        heading: "Fase mestruale",
        paragraphs: [
          "Sono le mestruazioni. Il rivestimento dell'utero si sfalda perché non è iniziata una gravidanza. I livelli ormonali sono bassi, quindi alcune persone si sentono stanche o hanno bisogno di più riposo. Il sanguinamento di solito dura tra 2 e 7 giorni.",
        ],
      ),
      ArticleSection(
        heading: "Fase follicolare",
        paragraphs: [
          "Anche la fase follicolare inizia il giorno 1 e dura fino all'ovulazione. Gli estrogeni salgono piano piano mentre un ovulo matura in una delle ovaie, e il rivestimento dell'utero si ricostruisce. Molte persone notano più energia man mano che questa fase va avanti.",
        ],
      ),
      ArticleSection(
        heading: "Ovulazione",
        paragraphs: [
          "Verso metà ciclo, un picco di ormone luteinizzante (LH) fa sì che un'ovaia rilasci un ovulo. L'ovulo può essere fecondato per circa un giorno. Alcune persone sentono una fitta su un lato del basso ventre o notano perdite trasparenti ed elastiche.",
        ],
      ),
      ArticleSection(
        heading: "Fase luteale",
        paragraphs: [
          "Dopo l'ovulazione il progesterone sale per preparare l'utero a una possibile gravidanza. Se la gravidanza non inizia, entrambi gli ormoni calano e arrivano le mestruazioni. È in questo calo che possono comparire sintomi premestruali come gonfiore, seno dolente o umore basso.",
        ],
      ),
      ArticleSection(
        heading: "Ogni ciclo è un po' diverso",
        paragraphs: [
          "La durata delle fasi cambia da persona a persona e da mese a mese. La fase follicolare è quella che varia di più, ed è per questo che le date di ovulazione in un'app sono sempre stime. Registrare come ti senti ti aiuta a vedere il tuo schema nel tempo.",
        ],
      ),
    ],
    doctorNote:
        "Parla con un medico se le mestruazioni cambiano molto all'improvviso, se si fermano per 3 mesi o più e non sei incinta, o se hai sanguinamenti tra un ciclo e l'altro o dopo i rapporti.",
    sources: [
      ArticleSource(_owh, 'Your menstrual cycle'),
      ArticleSource(_nhs, 'Periods and fertility in the menstrual cycle'),
      ArticleSource(_mayo, "Menstrual cycle: What's normal, what's not"),
    ],
    related: ['cycle-normal', 'fertile-window', 'mood-cycle'],
  ),
  Article(
    id: 'cycle-normal',
    title: "Cosa si intende per ciclo normale?",
    category: ArticleCategory.cycle,
    summary:
        "Ventotto giorni sono una media, non una regola. Scopri gli intervalli abituali per la durata del ciclo, delle mestruazioni e del flusso.",
    emoji: 'regular',
    sections: [
      ArticleSection(
        paragraphs: [
          "Forse hai sentito dire che un ciclo dura 28 giorni. Quel numero è solo una media. I cicli sani hanno durate diverse, e il tuo può cambiare un po' da un mese all'altro.",
        ],
      ),
      ArticleSection(
        heading: "Gli intervalli abituali",
        bullets: [
          "Durata del ciclo: per la maggior parte delle adulte, circa da 21 a 35 giorni, contando dal primo giorno di una mestruazione al primo giorno della successiva.",
          "Nei primi anni dopo l'arrivo delle mestruazioni, i cicli possono essere più lunghi e meno regolari. Di solito col tempo si stabilizzano.",
          "Durata delle mestruazioni: di solito da 2 a 7 giorni.",
          "Variazione: qualche giorno di differenza tra un ciclo e l'altro è comune.",
        ],
      ),
      ArticleSection(
        heading: "Flusso e colore",
        paragraphs: [
          "Il flusso è spesso più abbondante nei primi due giorni e più leggero dopo. Il sangue può essere rosso vivo, rosso scuro o marrone, soprattutto all'inizio o alla fine delle mestruazioni. Piccoli coaguli possono essere normali nei giorni più abbondanti.",
        ],
      ),
      ArticleSection(
        heading: "Perché tenerne traccia aiuta",
        paragraphs: [
          "Quello che conta di più è ciò che è normale per te. Se registri le mestruazioni per qualche mese, diventa più facile notare un cambiamento reale e descriverlo con chiarezza se un giorno ne parli con un medico o un'infermiera.",
        ],
      ),
    ],
    doctorNote:
        "Rivolgiti a un medico se i tuoi cicli sono spesso più brevi di 21 giorni o più lunghi di 35, se le mestruazioni durano più di 7 giorni, se si fermano per 3 mesi o più, o se hai sanguinamenti tra un ciclo e l'altro, dopo i rapporti o dopo la menopausa.",
    sources: [
      ArticleSource(_nhs, 'Periods'),
      ArticleSource(_acog, 'Abnormal Uterine Bleeding'),
      ArticleSource(_mayo, "Menstrual cycle: What's normal, what's not"),
    ],
    related: ['cycle-irregular', 'period-heavy', 'cycle-phases'],
  ),
  Article(
    id: 'cycle-irregular',
    title: "Perché il ciclo cambia da un mese all'altro",
    category: ArticleCategory.cycle,
    summary:
        "Un ciclo in ritardo o in anticipo è comune. Ecco alcuni motivi quotidiani per cui il tuo ciclo può spostarsi, e i segnali da controllare.",
    emoji: 'irregular',
    sections: [
      ArticleSection(
        paragraphs: [
          "Il tuo ciclo risponde a quello che succede nella tua vita e nel tuo corpo. Mestruazioni che arrivano ogni tanto qualche giorno prima o dopo di solito non sono motivo di preoccupazione.",
        ],
      ),
      ArticleSection(
        heading: "Motivi comuni",
        bullets: [
          "Stress, viaggi o un cambio di routine, che possono ritardare l'ovulazione.",
          "Grandi cambiamenti di peso, alimentazione o attività fisica.",
          "Una malattia, anche un brutto raffreddore.",
          "Iniziare, interrompere o cambiare la contraccezione ormonale.",
          "L'allattamento.",
          "Gli anni dopo l'arrivo delle mestruazioni e quelli prima della menopausa (perimenopausa).",
          "Una gravidanza. Se hai avuto rapporti e le mestruazioni sono in ritardo, un test di gravidanza è un buon primo passo.",
        ],
      ),
      ArticleSection(
        heading: "Quando potrebbe essere altro",
        paragraphs: [
          "Alcune condizioni possono rendere i cicli irregolari, come la sindrome dell'ovaio policistico (PCOS) o problemi alla tiroide. Solo un medico può verificarle. Le date che hai registrato sono utili da portare con te.",
        ],
      ),
      ArticleSection(
        heading: "Cosa può mostrare il tracciamento",
        paragraphs: [
          "Un solo mese insolito dice poco. Diversi mesi di registrazioni mostrano se il tuo ciclo si sposta di poco o cambia molto. Quando i tuoi cicli variano, anche le previsioni di Petaly diventano stime con un intervallo più ampio.",
        ],
      ),
      ArticleSection(
        heading: "Una buona abitudine",
        paragraphs: [
          "Registra ogni inizio delle mestruazioni, anche quando è in anticipo o in ritardo. Col tempo Petaly può mostrarti l'intervallo in cui di solito cadono i tuoi cicli.",
        ],
      ),
    ],
    doctorNote:
        "Rivolgiti a un medico se le mestruazioni si fermano per 3 mesi o più e non sei incinta, se la durata dei cicli cambia molto da un mese all'altro, se hai sanguinamenti tra un ciclo e l'altro o dopo i rapporti, o se noti anche una crescita di peli in eccesso, acne o cambiamenti di peso che non riesci a spiegarti.",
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
    title: "Crampi mestruali: perché si presentano",
    category: ArticleCategory.periods,
    summary:
        "I crampi sono comuni, ma non dovrebbero fermare la tua vita. Cosa li causa, cosa trovano utile molte persone e quando farsi controllare.",
    emoji: 'cramps',
    sections: [
      ArticleSection(
        paragraphs: [
          "Il dolore mestruale è uno dei motivi più comuni per cui si cercano consigli. Spesso inizia poco prima o quando comincia il sanguinamento ed è di solito più forte nel primo o nei primi due giorni.",
        ],
      ),
      ArticleSection(
        heading: "Perché succede",
        paragraphs: [
          "Durante le mestruazioni l'utero si contrae per aiutare a eliminare il suo rivestimento. Queste contrazioni sono guidate da sostanze chiamate prostaglandine. Livelli più alti possono significare crampi più forti, che si sentono nel basso ventre, nella schiena o nelle cosce.",
        ],
      ),
      ArticleSection(
        heading: "Cosa trovano utile molte persone",
        bullets: [
          "Calore sulla pancia o sulla schiena, come una borsa dell'acqua calda o un bagno caldo.",
          "Movimento leggero, come camminare, fare stretching o yoga.",
          "Riposo e un leggero massaggio al basso ventre.",
          "Antidolorifici da banco. Un farmacista può dirti quale tipo fa per te e come prenderlo in sicurezza.",
        ],
      ),
      ArticleSection(
        heading: "Un dolore che non è tipico",
        paragraphs: [
          "A volte le mestruazioni dolorose sono legate a condizioni come l'endometriosi o i fibromi. I segnali possono includere un dolore che peggiora nel tempo, un dolore che continua oltre le mestruazioni o dolore durante i rapporti. Vale la pena parlarne con un medico, non stringere i denti.",
        ],
      ),
      ArticleSection(
        heading: "Tieni traccia del dolore",
        paragraphs: [
          "Registrare i crampi e la loro intensità ti aiuta a vedere se il dolore resta uguale, diminuisce o peggiora nei mesi. È un'informazione utile da condividere con un medico.",
        ],
      ),
    ],
    doctorNote:
        "Rivolgiti a un medico se il dolore ti impedisce di andare a scuola, al lavoro o di fare le attività quotidiane, se gli antidolorifici non aiutano, se il dolore è nuovo o sta peggiorando, o se hai anche dolore durante i rapporti, febbre o perdite insolite.",
    sources: [
      ArticleSource(_nhs, 'Period pain'),
      ArticleSource(_acog, 'Dysmenorrhea: Painful Periods'),
      ArticleSource(_mayo, 'Menstrual cramps'),
    ],
    related: ['period-heavy', 'move-cycle', 'period-pms'],
  ),
  Article(
    id: 'period-heavy',
    title: "Quando il flusso è troppo abbondante?",
    category: ArticleCategory.periods,
    summary:
        "Le mestruazioni abbondanti sono comuni e spesso si possono trattare. Alcuni segnali semplici ti aiutano a capire se il tuo flusso è più abbondante del solito.",
    emoji: 'drop',
    sections: [
      ArticleSection(
        paragraphs: [
          "È difficile sapere com'è un ciclo abbondante quando hai sempre conosciuto solo il tuo. Il sanguinamento mestruale abbondante è comune, ed è utile conoscerne i segnali, perché può lasciarti stanca e con poco ferro.",
        ],
      ),
      ArticleSection(
        heading: "Segnali di un flusso abbondante",
        bullets: [
          "Inzuppare un assorbente o un tampone ogni ora per diverse ore di fila.",
          "Dover usare due prodotti insieme, o doverli cambiare di notte.",
          "Perdere coaguli di sangue grandi circa come una moneta o più.",
          "Mestruazioni che durano più di 7 giorni.",
          "Organizzare le giornate in base alle mestruazioni, o macchiare i vestiti.",
          "Sentirti molto stanca o senza fiato durante le mestruazioni.",
        ],
      ),
      ArticleSection(
        heading: "Possibili cause",
        paragraphs: [
          "A volte non c'è una causa chiara. Altre volte le mestruazioni abbondanti sono legate a fibromi, polipi, endometriosi, un disturbo della coagulazione, problemi alla tiroide o alcuni tipi di contraccezione. Un medico può approfondire e parlarti delle opzioni.",
        ],
      ),
      ArticleSection(
        heading: "Registrare aiuta",
        paragraphs: [
          "Registrare ogni giorno il livello del flusso dà un quadro più chiaro della memoria. Può aiutarti a spiegare cosa succede durante una visita.",
        ],
      ),
      ArticleSection(
        heading: "Non devi sopportarlo e basta",
        paragraphs: [
          "Molte persone pensano che le mestruazioni abbondanti siano solo qualcosa con cui convivere. Non è così. Ci sono diversi modi per gestirle, e un medico può aiutarti a trovare quello giusto per te.",
        ],
      ),
    ],
    doctorNote:
        "Rivolgiti a un medico se le mestruazioni abbondanti influiscono sulla tua vita quotidiana o se noti uno dei segnali qui sopra. Chiedi aiuto urgente se inzuppi più di un assorbente o tampone all'ora per più di 2 ore, o se ti senti svenire o hai le vertigini.",
    sources: [
      ArticleSource(_nhs, 'Heavy periods'),
      ArticleSource(_acog, 'Heavy Menstrual Bleeding'),
      ArticleSource(_cdc, 'Heavy Menstrual Bleeding'),
    ],
    related: ['iron-periods', 'period-products', 'cycle-normal'],
  ),
  Article(
    id: 'period-pms',
    title: "SPM: i giorni prima delle mestruazioni",
    category: ArticleCategory.periods,
    summary:
        "Gonfiore, seno dolente, umore basso o voglie di cibo nella settimana prima delle mestruazioni sono comuni. Ecco cosa c'è dietro.",
    emoji: 'worried',
    sections: [
      ArticleSection(
        paragraphs: [
          "La sindrome premestruale (SPM) è il nome dei sintomi fisici ed emotivi che compaiono nella settimana o nelle due settimane prima delle mestruazioni e si attenuano quando inizia il sanguinamento. La maggior parte delle persone che hanno le mestruazioni ne nota almeno alcuni.",
        ],
      ),
      ArticleSection(
        heading: "Sintomi comuni",
        bullets: [
          "Gonfiore, seno dolente, mal di testa o brufoli.",
          "Stanchezza o difficoltà a dormire.",
          "Voglie di cibo.",
          "Irritabilità, ansia, tristezza o sbalzi d'umore.",
        ],
      ),
      ArticleSection(
        heading: "Perché succede",
        paragraphs: [
          "La SPM è legata alla salita e alla discesa degli ormoni dopo l'ovulazione. Non si sa ancora del tutto perché alcune persone la sentano molto e altre quasi per niente.",
        ],
      ),
      ArticleSection(
        heading: "Cose che possono aiutare",
        bullets: [
          "Muoversi regolarmente, anche solo con brevi passeggiate.",
          "Pasti regolari, e meno sale, caffeina e alcol nei giorni prima delle mestruazioni.",
          "Dormire abbastanza e prendersi del tempo per rilassarsi.",
          "Registrare i sintomi per 2 o 3 cicli per vedere il tuo schema.",
        ],
      ),
      ArticleSection(
        heading: "Quando è più della SPM",
        paragraphs: [
          "Per alcune persone i sintomi sono così forti da influire sul lavoro, sulle relazioni o su come vedono sé stesse. Può trattarsi del disturbo disforico premestruale (PMDD). È una condizione reale, e c'è supporto disponibile.",
        ],
      ),
      ArticleSection(
        heading: "Il tuo diario come guida",
        paragraphs: [
          "Quando sai quali giorni tendono a essere più difficili, puoi organizzarti di conseguenza: andare a letto prima, alleggerire il lavoro o passare un fine settimana più tranquillo.",
        ],
      ),
    ],
    doctorNote:
        "Rivolgiti a un medico se i sintomi rendono difficile la vita quotidiana o non si attenuano dopo l'inizio delle mestruazioni. Se ti capita di avere pensieri di farti del male, contatta subito i servizi di emergenza o una linea di supporto per le crisi.",
    sources: [
      ArticleSource(_nhs, 'PMS (premenstrual syndrome)'),
      ArticleSource(_acog, 'Premenstrual Syndrome (PMS)'),
      ArticleSource(_owh, 'Premenstrual syndrome (PMS)'),
    ],
    related: ['mood-cycle', 'bloating', 'period-cramps'],
  ),
  Article(
    id: 'period-products',
    title: "Assorbenti, tamponi, coppette e slip mestruali",
    category: ArticleCategory.periods,
    summary:
        "Non esiste un'unica scelta giusta. Una breve guida ai principali prodotti mestruali e a come usarli in sicurezza.",
    emoji: 'hibiscus',
    sections: [
      ArticleSection(
        paragraphs: [
          "Il miglior prodotto mestruale è quello che trovi comodo e che si adatta alla tua giornata. Molte persone ne usano più di uno, per esempio la coppetta di giorno e gli slip mestruali di notte.",
        ],
      ),
      ArticleSection(
        heading: "Le opzioni principali",
        bullets: [
          "Gli assorbenti si attaccano all'interno degli slip. Cambiali ogni poche ore, o prima quando li senti pieni.",
          "I tamponi stanno dentro la vagina. Usa l'assorbenza più bassa di cui hai bisogno e cambiali ogni 4-8 ore.",
          "Le coppette e i dischi mestruali raccolgono il sangue invece di assorbirlo. Svuotali e lavali come indicato nelle istruzioni del produttore.",
          "Gli slip mestruali hanno uno strato assorbente e si lavano dopo l'uso. Vanno bene per i giorni leggeri o come protezione in più.",
        ],
      ),
      ArticleSection(
        heading: "Due parole sulla sindrome da shock tossico",
        paragraphs: [
          "La sindrome da shock tossico (TSS) è un'infezione rara ma grave che è stata collegata ai tamponi e ad altri prodotti indossati all'interno del corpo. Cambiare i prodotti regolarmente e usare l'assorbenza più bassa di cui hai bisogno riduce il rischio.",
        ],
      ),
      ArticleSection(
        heading: "Un'abitudine utile",
        paragraphs: [
          "Quanto spesso cambi i prodotti è anche un modo semplice per valutare il tuo flusso. Se devi cambiarli molto più spesso di prima, vale la pena annotarlo nel tuo diario.",
        ],
      ),
      ArticleSection(
        heading: "Comfort e costi",
        paragraphs: [
          "I prodotti riutilizzabili come coppette e slip mestruali costano di più all'inizio, ma nel tempo possono farti risparmiare soldi e rifiuti. Prova quello che si adatta al tuo corpo, al tuo budget e alla tua routine. Puoi cambiare idea in qualsiasi momento.",
        ],
      ),
    ],
    doctorNote:
        "Chiedi subito aiuto medico se all'improvviso ti senti molto male mentre usi un tampone o una coppetta, con febbre alta, un'eruzione cutanea simile a una scottatura solare, vomito, diarrea o vertigini. Togli subito il prodotto.",
    sources: [
      ArticleSource(_fda, 'The Facts on Tampons—and How to Use Them Safely'),
      ArticleSource(_nhs, 'Toxic shock syndrome'),
    ],
    related: ['period-heavy', 'period-cramps', 'cycle-normal'],
  ),

  // ------------------------------------------------------------- symptoms
  Article(
    id: 'bloating',
    title: "Il gonfiore intorno alle mestruazioni",
    category: ArticleCategory.symptoms,
    summary:
        "Quella sensazione di pancia tesa e gonfia spesso va e viene con il ciclo. Perché succede e qualche modo delicato per alleviarla.",
    emoji: 'bloating',
    sections: [
      ArticleSection(
        paragraphs: [
          "Molte persone si sentono gonfie nei giorni prima e durante le mestruazioni. La pancia può sembrare piena, tesa o gonfia, e per qualche giorno i jeans possono stare in modo diverso.",
        ],
      ),
      ArticleSection(
        heading: "Perché succede",
        paragraphs: [
          "I cambiamenti ormonali nella seconda metà del ciclo possono far trattenere più acqua al corpo. Possono anche rallentare un po' la digestione, il che può aggiungere aria e una sensazione di pesantezza.",
        ],
      ),
      ArticleSection(
        heading: "Cose delicate da provare",
        bullets: [
          "Fai pasti più piccoli e più frequenti, e mangia lentamente.",
          "Limita i cibi molto salati, che possono aumentare la ritenzione idrica.",
          "Bevi acqua durante la giornata.",
          "Muoviti un po'. Una passeggiata dopo un pasto può aiutare.",
          "Nota se le bevande gassate o alcuni cibi peggiorano la situazione.",
        ],
      ),
      ArticleSection(
        heading: "Usa il tuo diario",
        paragraphs: [
          "Se il gonfiore compare nello stesso momento di ogni ciclo e passa dopo l'inizio delle mestruazioni, probabilmente è legato ai tuoi ormoni. Un gonfiore che resta quasi tutti i giorni, qualunque sia il giorno del ciclo, è diverso e vale la pena farlo controllare.",
        ],
      ),
      ArticleSection(
        heading: "Di solito passa",
        paragraphs: [
          "Il gonfiore legato al ciclo spesso si attenua entro un giorno o due dall'inizio del sanguinamento. Vestiti comodi e un po' di pazienza possono rendere quei giorni più facili.",
        ],
      ),
    ],
    doctorNote:
        "Rivolgiti a un medico se ti senti gonfia quasi tutti i giorni per 3 settimane o più, o se il gonfiore si accompagna a una perdita di peso che non riesci a spiegarti, sangue nelle feci, mal di pancia persistente o una sensazione di sazietà molto rapida.",
    sources: [
      ArticleSource(_nhs, 'Bloating'),
      ArticleSource(_nhs, 'PMS (premenstrual syndrome)'),
    ],
    related: ['period-pms', 'move-cycle', 'headaches'],
  ),
  Article(
    id: 'headaches',
    title: "Il mal di testa e il tuo ciclo",
    category: ArticleCategory.symptoms,
    summary:
        "Alcuni mal di testa seguono un ritmo mensile. Che ruolo hanno gli ormoni e come un semplice diario può aiutare te e il tuo medico.",
    emoji: 'headache',
    sections: [
      ArticleSection(
        paragraphs: [
          "Se ti sembra che il mal di testa arrivi intorno alle mestruazioni, non te lo stai immaginando. Per alcune persone gli attacchi di emicrania sono legati al ciclo mestruale.",
        ],
      ),
      ArticleSection(
        heading: "Il legame con gli ormoni",
        paragraphs: [
          "Gli estrogeni calano poco prima dell'inizio delle mestruazioni. Nelle persone sensibili, questo calo può scatenare un mal di testa o un attacco di emicrania, spesso da 2 giorni prima a 3 giorni dopo l'inizio del sanguinamento.",
        ],
      ),
      ArticleSection(
        heading: "Tieni un diario del mal di testa",
        paragraphs: [
          "Registra i giorni in cui hai mal di testa insieme alle mestruazioni. Dopo 2 o 3 cicli può emergere uno schema. Questa registrazione è molto utile se ne parli con un medico.",
        ],
      ),
      ArticleSection(
        heading: "Abitudini quotidiane che possono aiutare",
        bullets: [
          "Pasti regolari e abbastanza acqua.",
          "Orari di sonno costanti, anche nel fine settimana.",
          "Fare caso ad altri fattori scatenanti, come pasti saltati o stress.",
        ],
      ),
      ArticleSection(
        heading: "Emicrania e contraccezione",
        paragraphs: [
          "Se hai l'emicrania con aura (per esempio luci lampeggianti o linee a zigzag prima del mal di testa), dillo a chi ti prescrive la contraccezione, perché può influire su quali metodi sono adatti a te.",
        ],
      ),
      ArticleSection(
        heading: "Riposa quando ne hai bisogno",
        paragraphs: [
          "Durante un attacco molte persone trovano utile una stanza buia e silenziosa. Se il mal di testa influisce spesso sul lavoro o sullo studio, è un buon motivo per chiedere aiuto, non qualcosa da sopportare stringendo i denti.",
        ],
      ),
    ],
    doctorNote:
        "Rivolgiti a un medico se il mal di testa è frequente, forte o sta cambiando. Chiedi aiuto d'emergenza per un mal di testa improvviso e molto forte, o un mal di testa con rigidità del collo e febbre, confusione, debolezza, difficoltà a parlare o perdita della vista.",
    sources: [
      ArticleSource(_nhs, 'Migraine'),
      ArticleSource(_nhs, 'Headaches'),
    ],
    related: ['sleep-cycle', 'period-pms', 'stress-cycle'],
  ),
  Article(
    id: 'discharge',
    title: "Le perdite vaginali nel corso del mese",
    category: ArticleCategory.symptoms,
    summary:
        "Le perdite sono normali e cambiano durante il ciclo. Cosa è tipico e quali cambiamenti vale la pena far controllare.",
    emoji: 'sparkles',
    sections: [
      ArticleSection(
        paragraphs: [
          "Le perdite sono un fluido prodotto dalla cervice e dalla vagina. Mantengono la vagina pulita e umida e aiutano a proteggerla dalle infezioni. La loro quantità e consistenza cambiano con i tuoi ormoni.",
        ],
      ),
      ArticleSection(
        heading: "Uno schema tipico",
        bullets: [
          "Subito dopo le mestruazioni: poche o nessuna, oppure un po' appiccicose.",
          "Prima dell'ovulazione: più cremose, poi più acquose.",
          "Intorno all'ovulazione: trasparenti, scivolose ed elastiche, un po' come l'albume crudo.",
          "Dopo l'ovulazione: più dense e in quantità minore.",
        ],
      ),
      ArticleSection(
        heading: "Prendersi cura della zona",
        paragraphs: [
          "La vagina si pulisce da sola. Lavare la parte esterna con acqua o un sapone semplice e senza profumo è sufficiente. Le lavande vaginali e i prodotti profumati possono alterare il suo equilibrio naturale.",
        ],
      ),
      ArticleSection(
        heading: "Cambiamenti da notare",
        paragraphs: [
          "Vale la pena fare attenzione a un cambiamento che per te è nuovo, come un forte odore di pesce, un colore verde, giallo o grigio, una consistenza densa e bianca simile alla ricotta, oppure prurito e bruciore.",
        ],
      ),
      ArticleSection(
        heading: "Perdite e giorni fertili",
        paragraphs: [
          "Le perdite trasparenti ed elastiche intorno all'ovulazione aiutano gli spermatozoi a muoversi. Alcune persone le usano come uno dei segnali della loro finestra fertile. Come ogni altro segnale è una stima, e da sola non è un modo affidabile per evitare una gravidanza.",
        ],
        bullets: [
          "Piccole perdite di sangue (spotting) da sole possono capitare, ma registrale per vedere se si ripetono.",
        ],
      ),
    ],
    doctorNote:
        "Rivolgiti a un medico o a un consultorio se le tue perdite cambiano colore, odore o consistenza, o se si accompagnano a prurito, bruciore, dolore quando fai pipì, dolore pelvico o sanguinamenti tra un ciclo e l'altro o dopo i rapporti.",
    sources: [
      ArticleSource(_nhs, 'Vaginal discharge'),
      ArticleSource(_owh, 'Vaginal yeast infections'),
    ],
    related: ['fertile-window', 'cycle-phases', 'ovulation-tests'],
  ),
  Article(
    id: 'sleep-cycle',
    title: "Il sonno durante il ciclo",
    category: ArticleCategory.symptoms,
    summary:
        "Le notti agitate prima delle mestruazioni sono comuni. Come gli ormoni influiscono sul sonno e piccole abitudini che lo aiutano.",
    emoji: 'moon',
    sections: [
      ArticleSection(
        paragraphs: [
          "Alcune persone dormono bene tutto il mese. Altre notano un sonno più leggero e interrotto nei giorni prima delle mestruazioni, o si sentono più assonnate durante.",
        ],
      ),
      ArticleSection(
        heading: "Cosa cambia",
        paragraphs: [
          "Dopo l'ovulazione il progesterone sale e la temperatura corporea aumenta leggermente. Un corpo più caldo può rendere più difficile addormentarsi e restare addormentata. Anche crampi, mal di testa e umore basso prima delle mestruazioni possono disturbare il riposo.",
        ],
      ),
      ArticleSection(
        heading: "Abitudini che aiutano il sonno",
        bullets: [
          "Vai a letto e alzati più o meno alla stessa ora ogni giorno.",
          "Tieni la camera da letto fresca, buia e silenziosa.",
          "Riduci la caffeina nel pomeriggio e la sera.",
          "Metti via gli schermi un po' prima di andare a letto.",
          "Nelle notti di flusso abbondante, usa una protezione di cui ti fidi così non devi preoccuparti delle perdite.",
        ],
      ),
      ArticleSection(
        heading: "Osserva il tuo schema",
        paragraphs: [
          "Registrare sonno ed energia per qualche ciclo può mostrarti se le notti difficili si concentrano prima delle mestruazioni. Saperlo può rendere più facile organizzare una settimana più tranquilla.",
        ],
      ),
      ArticleSection(
        heading: "Anche il riposo conta",
        paragraphs: [
          "Se hai dormito poco, una serata più lenta e un breve riposo durante il giorno possono aiutarti ad affrontare la giornata. Sii gentile con te stessa nei giorni con poca energia.",
        ],
      ),
    ],
    doctorNote:
        "Rivolgiti a un medico se il sonno scarso va avanti per diverse settimane e influisce sulle tue giornate, se russi forte o smetti di respirare nel sonno, o se l'umore basso ti tiene sveglia.",
    sources: [
      ArticleSource(_nhs, 'Insomnia'),
      ArticleSource(_owh, 'Premenstrual syndrome (PMS)'),
    ],
    related: ['mood-cycle', 'headaches', 'stress-cycle'],
  ),

  // ------------------------------------------------------------ fertility
  Article(
    id: 'fertile-window',
    title: "La finestra fertile, spiegata",
    category: ArticleCategory.fertility,
    summary:
        "Una gravidanza è possibile solo in alcuni giorni del ciclo. Come funziona la finestra fertile e perché le date dell'app sono stime.",
    emoji: 'seedling',
    sections: [
      ArticleSection(
        paragraphs: [
          "La finestra fertile è il periodo di ogni ciclo in cui un rapporto può portare a una gravidanza. Dura circa 6 giorni: i 5 giorni prima dell'ovulazione e il giorno stesso dell'ovulazione.",
        ],
      ),
      ArticleSection(
        heading: "Perché proprio quei giorni",
        paragraphs: [
          "Gli spermatozoi possono vivere nel corpo fino a circa 5 giorni. Un ovulo vive circa 12-24 ore dopo essere stato rilasciato. Quindi una gravidanza è più probabile quando gli spermatozoi sono già lì ad aspettare quando arriva l'ovulo.",
        ],
      ),
      ArticleSection(
        heading: "Individuare l'ovulazione",
        paragraphs: [
          "L'ovulazione di solito avviene circa 12-16 giorni prima delle mestruazioni successive, non sempre il giorno 14. I segnali possono includere perdite trasparenti ed elastiche, un test di ovulazione positivo o un piccolo aumento duraturo della temperatura corporea dopo l'ovulazione.",
        ],
      ),
      ArticleSection(
        heading: "Stime, non garanzie",
        paragraphs: [
          "Petaly stima la tua finestra fertile a partire dalle date delle mestruazioni che registri. L'ovulazione può spostarsi da un ciclo all'altro, quindi la stima può non essere precisa, soprattutto quando i cicli sono irregolari. Non è un metodo contraccettivo.",
        ],
      ),
      ArticleSection(
        heading: "Segnali che puoi osservare",
        paragraphs: [
          "Combinare più segnali può rendere la tua stima più utile. Alcune persone tengono traccia insieme di perdite, test di ovulazione e date delle mestruazioni. Ogni segnale da solo ha dei limiti, quindi guarda lo schema nell'arco di qualche ciclo.",
        ],
      ),
    ],
    doctorNote:
        "Se vuoi evitare una gravidanza, parla di contraccezione con un medico, un'infermiera o un farmacista. Se stai cercando un bambino e i tuoi cicli sono molto irregolari, chiedi presto consiglio a un medico.",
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
    title: "Come funzionano i test di ovulazione",
    category: ArticleCategory.fertility,
    summary:
        "I test di ovulazione da fare a casa cercano un picco ormonale prima dell'ovulazione. Quando iniziare a usarli e come leggere i risultati.",
    emoji: 'eyes',
    sections: [
      ArticleSection(
        paragraphs: [
          "I test di ovulazione, chiamati anche test LH o kit predittivi dell'ovulazione, cercano l'ormone luteinizzante (LH) nella pipì. L'LH sale bruscamente 1-2 giorni prima che un'ovaia rilasci un ovulo.",
        ],
      ),
      ArticleSection(
        heading: "Quando fare il test",
        bullets: [
          "Inizia qualche giorno prima di quando ti aspetti l'ovulazione. Con un ciclo di 28 giorni, spesso è intorno al giorno 10 o 11.",
          "Fai il test più o meno alla stessa ora ogni giorno e segui le istruzioni del kit su orari e bevande.",
          "Continua a fare il test finché non vedi un risultato positivo.",
        ],
      ),
      ArticleSection(
        heading: "Leggere il risultato",
        paragraphs: [
          "Un risultato positivo significa che il picco di LH è iniziato e che l'ovulazione è probabile entro più o meno il giorno successivo. Il giorno del test positivo e quello dopo sono i più fertili.",
        ],
      ),
      ArticleSection(
        heading: "Limiti da conoscere",
        paragraphs: [
          "Un test positivo non dimostra che un ovulo sia stato rilasciato. Alcune condizioni, come la PCOS, possono dare risultati positivi per molti giorni. Anche alcuni farmaci possono influire sui risultati, quindi leggi il foglietto illustrativo. Puoi registrare i test in Petaly per vederli accanto al tuo ciclo.",
        ],
      ),
      ArticleSection(
        heading: "Consigli per risultati più chiari",
        paragraphs: [
          "Leggi il risultato entro il tempo indicato nel foglietto, perché dopo le linee possono cambiare. Se i tuoi cicli variano molto, potresti dover iniziare prima e usare più test.",
        ],
      ),
    ],
    doctorNote:
        "Parla con un medico se non ottieni mai un risultato positivo per diversi cicli, se le tue mestruazioni sono molto irregolari, o se stai cercando una gravidanza da un anno (o da 6 mesi se hai 35 anni o più).",
    sources: [
      ArticleSource(_mayo, 'Ovulation signs: When is conception most likely?'),
      ArticleSource(_nhs, 'Trying to get pregnant'),
    ],
    related: ['fertile-window', 'ttc-first-steps', 'cycle-irregular'],
  ),
  Article(
    id: 'ttc-first-steps',
    title: "Cercare una gravidanza: i primi passi",
    category: ArticleCategory.fertility,
    summary:
        "Stai pensando a un bambino? Alcuni semplici passi prima e durante la ricerca possono favorire un inizio sano.",
    emoji: 'heart',
    sections: [
      ArticleSection(
        paragraphs: [
          "Rimanere incinta può richiedere tempo, anche quando tutto funziona bene. La maggior parte delle coppie che hanno rapporti regolari senza contraccezione concepisce entro un anno.",
        ],
      ),
      ArticleSection(
        heading: "Prima di iniziare",
        bullets: [
          "Prendi ogni giorno un integratore di acido folico (400 microgrammi è il consiglio abituale) da prima di iniziare a provarci fino alla 12ª settimana di gravidanza. Aiuta a prevenire alcuni difetti congeniti del cervello e della colonna vertebrale.",
          "Verifica con un medico o un farmacista i farmaci che prendi.",
          "Smetti di fumare ed elimina l'alcol se puoi.",
          "Chiedi se le tue vaccinazioni e i tuoi controlli di salute sono aggiornati.",
        ],
      ),
      ArticleSection(
        heading: "Mentre ci provi",
        paragraphs: [
          "Avere rapporti ogni 2-3 giorni durante tutto il ciclo fa sì che gli spermatozoi siano probabilmente presenti durante la finestra fertile. Non devi calcolare i tempi alla perfezione. Registrare le mestruazioni ti aiuta a vedere la durata abituale del tuo ciclo.",
        ],
      ),
      ArticleSection(
        heading: "Prendetevi cura l'uno dell'altra",
        paragraphs: [
          "Cercare un bambino può essere emotivamente impegnativo. Va benissimo prendersi delle pause dal tracciamento se inizia a sembrare una pressione.",
        ],
      ),
      ArticleSection(
        heading: "Una routine sana per entrambi i partner",
        paragraphs: [
          "Mangiare bene, restare attivi, mantenere un peso sano e limitare l'alcol possono favorire la fertilità di tutte le persone coinvolte, non solo di chi porterebbe avanti la gravidanza.",
        ],
      ),
    ],
    doctorNote:
        "Rivolgiti a un medico se ci provi da 12 mesi (o da 6 mesi se hai 35 anni o più), o prima se le tue mestruazioni sono irregolari o assenti, o se sai di avere una condizione che può influire sulla fertilità.",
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
    title: "Primi segni di gravidanza e quando fare il test",
    category: ArticleCategory.pregnancy,
    summary:
        "Il ritardo delle mestruazioni è il segno più noto, ma non l'unico. Quando un test fatto a casa dà la risposta più affidabile.",
    emoji: 'hourglass',
    sections: [
      ArticleSection(
        paragraphs: [
          "L'inizio di una gravidanza può somigliare molto ai giorni prima delle mestruazioni, e questo rende difficile capirlo solo dai sintomi.",
        ],
      ),
      ArticleSection(
        heading: "Possibili primi segni",
        bullets: [
          "Un ritardo delle mestruazioni.",
          "Nausea, con o senza vomito.",
          "Seno dolente o sensibile.",
          "Sentirsi molto stanca.",
          "Dover fare pipì più spesso.",
          "Piccole perdite di sangue verso il momento in cui dovevano arrivare le mestruazioni.",
        ],
      ),
      ArticleSection(
        heading: "Quando fare un test",
        paragraphs: [
          "I test di gravidanza da fare a casa rilevano un ormone chiamato hCG nella pipì. La maggior parte è più affidabile dal primo giorno di ritardo delle mestruazioni. Fare il test prima può dare un risultato negativo anche se sei incinta. Se le mestruazioni continuano a non arrivare, ripeti il test qualche giorno dopo.",
        ],
      ),
      ArticleSection(
        heading: "I passi successivi",
        paragraphs: [
          "Se il test è positivo, contatta un medico, un'ostetrica o un consultorio per iniziare l'assistenza in gravidanza. Se non sai bene cosa provi rispetto al risultato, possono anche parlare con te delle tue opzioni.",
        ],
      ),
      ArticleSection(
        heading: "Se il risultato è negativo",
        paragraphs: [
          "Un test negativo senza mestruazioni può comunque indicare una gravidanza iniziale, oppure il ciclo può essere semplicemente in ritardo. Ripeti il test tra qualche giorno e parla con un medico se le mestruazioni non arrivano.",
        ],
      ),
    ],
    doctorNote:
        "Chiedi subito aiuto medico se potresti essere incinta e hai sanguinamento con un forte dolore su un lato della pancia, dolore sulla punta della spalla, o ti senti svenire. Possono essere segni di una gravidanza extrauterina.",
    sources: [
      ArticleSource(_nhs, 'Signs and symptoms of pregnancy'),
      ArticleSource(_nhs, 'Doing a pregnancy test'),
      ArticleSource(_nhs, 'Ectopic pregnancy'),
    ],
    related: ['pregnancy-first-weeks', 'ttc-first-steps', 'cycle-irregular'],
  ),
  Article(
    id: 'pregnancy-first-weeks',
    title: "Le prime settimane dopo un test positivo",
    category: ArticleCategory.pregnancy,
    summary:
        "Una lista tranquilla per le prime settimane: chi contattare, cosa iniziare e cosa evitare.",
    emoji: 'baby',
    sections: [
      ArticleSection(
        paragraphs: [
          "Un test positivo può portare gioia, preoccupazione o entrambe. Non devi sistemare tutto subito. Questi passi coprono le basi.",
        ],
      ),
      ArticleSection(
        heading: "Prenota la prima visita",
        paragraphs: [
          "Contatta un medico, un'ostetrica o un consultorio per iniziare l'assistenza in gravidanza. I controlli iniziali aiutano a individuare tutto ciò che richiede attenzione e ti danno un luogo dove fare domande.",
        ],
      ),
      ArticleSection(
        heading: "Le basi di ogni giorno",
        bullets: [
          "Continua a prendere l'acido folico almeno fino alla 12ª settimana.",
          "Evita alcol e fumo. Non esiste una quantità di alcol nota come sicura in gravidanza.",
          "Verifica tutti i farmaci e gli integratori con un medico o un farmacista.",
          "Chiedi quali cibi evitare, come alcuni formaggi a latte crudo (non pastorizzato) e la carne poco cotta.",
          "Limita la caffeina.",
        ],
      ),
      ArticleSection(
        heading: "Sensazioni comuni all'inizio",
        paragraphs: [
          "Stanchezza, nausea e seno dolente sono comuni nelle prime settimane. Pasti piccoli e frequenti e il riposo possono aiutare. Chi ti segue può suggerirti altro se la nausea è difficile da gestire.",
        ],
      ),
      ArticleSection(
        heading: "Prenditi cura anche della mente",
        paragraphs: [
          "Una grande notizia può portare emozioni contrastanti. È normale sentirsi entusiasta un giorno e preoccupata il giorno dopo. Parla con le persone di cui ti fidi, e di' a chi ti segue se la preoccupazione o l'umore basso non passano.",
        ],
        bullets: [
          "Scrivi le tue domande prima delle visite così non le dimentichi.",
        ],
      ),
    ],
    doctorNote:
        "Contatta con urgenza un medico o un'ostetrica se hai sanguinamento, crampi o un forte dolore, se non riesci a trattenere né cibo né liquidi, o se hai la febbre alta.",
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
    title: "Perché il tuo umore cambia con il ciclo",
    category: ArticleCategory.mind,
    summary:
        "Sentirsi piena di luce una settimana e spenta quella dopo è comune. Che ruolo possono avere gli ormoni e come essere gentile con te stessa.",
    emoji: 'thinking',
    sections: [
      ArticleSection(
        paragraphs: [
          "L'umore dipende da molte cose: sonno, stress, relazioni, salute e altro ancora. Il ciclo è una di queste. Molte persone notano degli schemi quando iniziano a registrare come si sentono.",
        ],
      ),
      ArticleSection(
        heading: "Uno schema comune",
        paragraphs: [
          "Alcune persone si sentono più energiche e socievoli quando gli estrogeni salgono prima dell'ovulazione. Nei giorni prima delle mestruazioni, quando gli ormoni calano, possono sentirsi più irritabili, inclini al pianto o ansiose. Non tutte hanno questo schema, ed è normale anche questo.",
        ],
      ),
      ArticleSection(
        heading: "Modi per sostenerti",
        bullets: [
          "Organizza giornate più leggere quando ti aspetti di sentirti giù, se puoi.",
          "Muovi il corpo in un modo che ti piace.",
          "Mantieni pasti e sonno regolari.",
          "Parla di come ti senti con qualcuno di cui ti fidi.",
          "Registra il tuo umore, così puoi vedere se segue il ciclo.",
        ],
      ),
      ArticleSection(
        heading: "Non sono «solo gli ormoni»",
        paragraphs: [
          "Quello che provi è reale, qualunque sia la causa. Se l'umore basso dura per gran parte del mese, potrebbe non essere legato al ciclo, e merita attenzione di per sé.",
        ],
      ),
      ArticleSection(
        heading: "Parlane",
        paragraphs: [
          "Raccontare il tuo schema alle persone vicine può aiutarle a capirti meglio, e può far sentire i giorni più difficili meno solitari.",
        ],
      ),
    ],
    doctorNote:
        "Rivolgiti a un medico se l'umore basso o l'ansia durano più di 2 settimane, se rendono difficile la vita quotidiana, o se gli sbalzi d'umore prima delle mestruazioni sono forti. Se hai pensieri di farti del male, contatta subito i servizi di emergenza o una linea di supporto per le crisi.",
    sources: [
      ArticleSource(_nhs, 'PMS (premenstrual syndrome)'),
      ArticleSource(_owh, 'Premenstrual syndrome (PMS)'),
    ],
    related: ['stress-cycle', 'period-pms', 'sleep-cycle'],
  ),
  Article(
    id: 'stress-cycle',
    title: "Lo stress e il tuo ciclo",
    category: ArticleCategory.mind,
    summary:
        "Un mese stressante può spostare le mestruazioni. Come stress e ciclo sono collegati, e piccoli modi per alleggerire il carico.",
    emoji: 'lotus',
    sections: [
      ArticleSection(
        paragraphs: [
          "Esami, un trasloco, un lutto o un mese pieno al lavoro possono tutti riflettersi sul tuo ciclo. Mestruazioni in ritardo dopo un periodo stressante sono comuni.",
        ],
      ),
      ArticleSection(
        heading: "Come lo stress influisce sul ciclo",
        paragraphs: [
          "Il cervello controlla gli ormoni che attivano l'ovulazione. Uno stress prolungato può ritardare l'ovulazione, e questo sposta più in là le mestruazioni. Uno stress molto forte, insieme a un'alimentazione scarsa o a molta attività fisica, può fermare le mestruazioni per un po'.",
        ],
      ),
      ArticleSection(
        heading: "Piccoli modi per alleviare lo stress",
        bullets: [
          "Respirazione lenta: inspira contando fino a 4, espira contando fino a 6, per qualche minuto.",
          "Una breve passeggiata all'aperto.",
          "Pasti regolari e abbastanza sonno.",
          "Dire di no a una cosa questa settimana.",
          "Parlarne con un'amica, un familiare o un professionista.",
        ],
      ),
      ArticleSection(
        heading: "Escludi prima la cosa più ovvia",
        paragraphs: [
          "Se le mestruazioni sono in ritardo e hai avuto rapporti, fai un test di gravidanza prima di dare la colpa allo stress.",
        ],
      ),
      ArticleSection(
        heading: "Notalo nel tuo diario",
        paragraphs: [
          "Aggiungi una nota nel tuo diario quando hai una settimana stressante. Più avanti potrai vedere se il ciclo si è spostato dopo. Schemi come questo rendono il tuo corpo meno imprevedibile.",
        ],
        bullets: [
          "Lo stress può anche far sentire più forti la SPM e i crampi.",
        ],
      ),
    ],
    doctorNote:
        "Rivolgiti a un medico se le mestruazioni si fermano per 3 mesi o più e non sei incinta, o se senti che lo stress è difficile da gestire. Il supporto c'è, e chiederlo è un passo coraggioso.",
    sources: [
      ArticleSource(_nhs, 'Stopped or missed periods'),
      ArticleSource(_mayo, 'Stress management'),
    ],
    related: ['mood-cycle', 'cycle-irregular', 'sleep-cycle'],
  ),

  // ------------------------------------------------------------ nutrition
  Article(
    id: 'iron-periods',
    title: "Ferro, mestruazioni e stanchezza",
    category: ArticleCategory.nutrition,
    summary:
        "Il sanguinamento mensile consuma ferro. I segnali che potresti averne poco e gli alimenti che ne sono ricchi.",
    emoji: 'herb',
    sections: [
      ArticleSection(
        paragraphs: [
          "Il ferro aiuta il sangue a trasportare l'ossigeno in tutto il corpo. Ogni ciclo ne consuma un po', e le mestruazioni abbondanti sono una causa comune di ferro basso nelle persone che hanno le mestruazioni.",
        ],
      ),
      ArticleSection(
        heading: "Segnali che potresti averne poco",
        bullets: [
          "Stanchezza e poca energia che il riposo non risolve.",
          "Fiato corto, o battito cardiaco forte e accelerato.",
          "Pelle pallida, mal di testa o sensazione di freddo.",
        ],
      ),
      ArticleSection(
        heading: "Alimenti ricchi di ferro",
        bullets: [
          "Carne rossa, pollame e pesce.",
          "Fagioli, lenticchie e ceci.",
          "Verdure a foglia verde scuro.",
          "Cereali per la colazione e pane arricchiti di ferro.",
          "Frutta secca, frutta a guscio e semi.",
        ],
      ),
      ArticleSection(
        heading: "Aiuta il corpo ad assorbirlo",
        paragraphs: [
          "La vitamina C, presente negli agrumi, nei peperoni e nei pomodori, aiuta il corpo ad assorbire il ferro dagli alimenti vegetali. Tè e caffè possono ridurne l'assorbimento, quindi prova a berli lontano dai pasti invece che durante.",
        ],
      ),
      ArticleSection(
        heading: "Sugli integratori",
        paragraphs: [
          "Non iniziare a prendere integratori di ferro senza un consiglio. Un semplice esame del sangue può mostrare se ne hai bisogno, e troppo ferro può essere dannoso.",
        ],
      ),
      ArticleSection(
        heading: "Idee semplici per i pasti",
        paragraphs: [
          "Un chili di fagioli con peperoni, una zuppa di lenticchie con una spruzzata di limone, o cereali arricchiti con un bicchiere di succo d'arancia uniscono tutti il ferro alla vitamina C.",
        ],
        bullets: [
          "Se non mangi carne, inserisci fagioli, lenticchie, tofu e alimenti arricchiti nella maggior parte dei giorni.",
        ],
      ),
    ],
    doctorNote:
        "Rivolgiti a un medico se ti senti sempre stanca, senza fiato o con le vertigini, o se hai mestruazioni abbondanti. Un esame del sangue può controllare i tuoi livelli di ferro.",
    sources: [
      ArticleSource(_nhs, 'Iron deficiency anaemia'),
      ArticleSource(_mayo, 'Iron deficiency anemia'),
      ArticleSource(_who, 'Anaemia'),
    ],
    related: ['period-heavy', 'move-cycle', 'pregnancy-first-weeks'],
  ),
  Article(
    id: 'move-cycle',
    title: "Muoversi seguendo il ciclo",
    category: ArticleCategory.nutrition,
    summary:
        "Puoi fare attività fisica in ogni fase. Come ascoltare la tua energia e perché muoversi regolarmente può alleviare i sintomi mestruali.",
    emoji: 'tulip',
    sections: [
      ArticleSection(
        paragraphs: [
          "Non c'è nessuna fase del ciclo in cui devi smettere di muoverti. Molte persone trovano che un'attività regolare aiuti con crampi, umore e sonno.",
        ],
      ),
      ArticleSection(
        heading: "Ascolta la tua energia",
        bullets: [
          "Durante le mestruazioni: passeggiate tranquille, stretching o yoga possono farti stare meglio. Fai di più se ne hai voglia.",
          "Nella fase follicolare: l'energia spesso aumenta, un buon momento per qualcosa di nuovo o più intenso.",
          "Prima delle mestruazioni: potresti preferire allenamenti più costanti e calmi.",
        ],
      ),
      ArticleSection(
        heading: "Quanto movimento fa bene",
        paragraphs: [
          "Il consiglio generale per gli adulti è di almeno 150 minuti a settimana di attività moderata, come camminare a passo svelto o andare in bicicletta, più attività di rafforzamento muscolare 2 giorni a settimana. Ogni movimento conta, e anche le sessioni brevi si sommano.",
        ],
      ),
      ArticleSection(
        heading: "L'energia dal cibo conta",
        paragraphs: [
          "Allenarsi duramente senza mangiare abbastanza può fermare le mestruazioni. L'assenza di mestruazioni in una persona attiva è un segnale per rallentare e farsi controllare, non un segno di forma fisica.",
        ],
      ),
      ArticleSection(
        heading: "Rendilo piacevole",
        paragraphs: [
          "L'esercizio migliore è quello che continui a fare. Ballare, nuotare, camminare con un'amica o un breve allenamento a casa contano tutti. Nei giorni più difficili, anche cinque minuti di stretching sono una vittoria.",
        ],
      ),
    ],
    doctorNote:
        "Rivolgiti a un medico se le mestruazioni si fermano o diventano irregolari mentre ti alleni molto, se l'attività fisica ti provoca dolore al petto o svenimenti, o prima di iniziare una nuova routine se hai un problema di salute o sei incinta.",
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
    title: "Leggere il calendario del ciclo",
    category: ArticleCategory.app,
    summary:
        "Come i giorni registrati e quelli stimati appaiono in Calendario.",
    emoji: 'calendar',
    sections: [
      ArticleSection(
        paragraphs: [
          "Apri Calendario e scegli un giorno. La data che registri come inizio delle mestruazioni fa da punto di riferimento per la cronologia del tuo ciclo. La legenda distingue le mestruazioni registrate dalle date stimate.",
          "Usa la vista annuale per passare a un mese precedente. Seleziona un giorno passato per aggiornarne i dati.",
        ],
      ),
    ],
    related: ['app-journal', 'cycle-normal'],
  ),
  Article(
    id: 'app-low-energy',
    title: "Organizza una giornata con poca energia",
    category: ArticleCategory.app,
    summary:
        "Usa il livello di energia in Oggi per creare un piano più leggero.",
    emoji: 'fatigue',
    sections: [
      ArticleSection(
        paragraphs: [
          "In Oggi, seleziona il livello di energia che senti giusto per te. Apri l'idea di movimento per vedere i passaggi, oppure sostituiscila con un'altra opzione.",
          "Scegli la durata del movimento in Impostazioni. Un piano di dieci minuti è un'opzione anche nei giorni in cui di solito scegli trenta.",
        ],
      ),
    ],
    related: ['move-cycle', 'app-meals'],
  ),
  Article(
    id: 'app-journal',
    title: "Inizia un diario dei sintomi",
    category: ArticleCategory.app,
    summary: "Registra umore e sintomi, poi riguardali in Analisi.",
    emoji: 'book',
    sections: [
      ArticleSection(
        paragraphs: [
          "Scegli un giorno in Calendario. Registra l'umore e i sintomi che ricordi, e aggiungi una nota se qualcosa ha bisogno di più contesto.",
          "Apri Analisi per rivedere insieme le tue registrazioni. Registrare lo stesso dettaglio in giorni diversi rende più facile ripercorrere la tua esperienza.",
        ],
      ),
    ],
    related: ['period-pms', 'app-calendar'],
  ),
  Article(
    id: 'app-meals',
    title: "Scegli pasti adatti alla tua giornata",
    category: ArticleCategory.app,
    summary: "Cambia le idee per i pasti in Oggi in base a quello che hai.",
    emoji: 'cravings',
    sections: [
      ArticleSection(
        paragraphs: [
          "Oggi ti propone due idee per i pasti. Tocca una per leggere i passaggi della preparazione, oppure sostituiscila se hai ingredienti diversi.",
          "In Impostazioni, scegli Tutto, Vegetariano o Vegano per cambiare le idee che appaiono.",
        ],
      ),
    ],
    related: ['iron-periods', 'app-low-energy'],
  ),
];
