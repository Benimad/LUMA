// The Advice library in Norwegian Bokmål. Same articles, ids, order and
// sources as `articles.dart`. Education only, never diagnosis or treatment.

import 'package:cycle_app/features/advice/data/article.dart';

const _nhs = 'NHS';
const _acog = 'ACOG';
const _mayo = 'Mayo Clinic';
const _owh = "Office on Women's Health";
const _who = 'WHO';
const _cdc = 'CDC';
const _fda = 'FDA';

/// Every article in Norwegian Bokmål, in the same order as `articles`.
const List<Article> articlesNb = [
  // ---------------------------------------------------------------- cycle
  Article(
    id: 'cycle-phases',
    title: "De fire fasene i syklusen din",
    category: ArticleCategory.cycle,
    summary:
        "Syklusen din er mer enn mensen. Her ser du hva kroppen gjør i hver fase, og hvorfor du kan føle deg forskjellig fra uke til uke.",
    emoji: 'blossom',
    sections: [
      ArticleSection(
        paragraphs: [
          "En menstruasjonssyklus starter på første mensdag og slutter dagen før neste mens. I løpet av den tiden stiger og synker hormonene østrogen og progesteron. Disse endringene står bak mange av opp- og nedturene du merker i kroppen og humøret.",
        ],
      ),
      ArticleSection(
        heading: "Menstruasjonsfasen",
        paragraphs: [
          "Dette er mensen. Slimhinnen i livmoren støtes ut fordi det ikke har startet et svangerskap. Hormonnivåene er lave, så noen føler seg slitne eller trenger mer hvile. Blødningen varer vanligvis mellom 2 og 7 dager.",
        ],
      ),
      ArticleSection(
        heading: "Follikkelfasen",
        paragraphs: [
          "Follikkelfasen starter også på dag 1 og varer til eggløsning. Østrogenet stiger gradvis mens et egg modnes i en av eggstokkene, og slimhinnen i livmoren bygges opp igjen. Mange merker mer energi etter hvert som denne fasen går.",
        ],
      ),
      ArticleSection(
        heading: "Eggløsning",
        paragraphs: [
          "Rundt midten av syklusen får en topp i luteiniserende hormon (LH) en eggstokk til å slippe et egg. Egget kan befruktes i omtrent ett døgn. Noen kjenner et lite stikk på den ene siden nederst i magen eller merker klar, tøyelig utflod.",
        ],
      ),
      ArticleSection(
        heading: "Lutealfasen",
        paragraphs: [
          "Etter eggløsning stiger progesteronet for å gjøre livmoren klar for et mulig svangerskap. Hvis det ikke blir et svangerskap, faller begge hormonene og mensen begynner. Det er i dette fallet premenstruelle plager som oppblåsthet, ømme bryster eller nedstemthet kan dukke opp.",
        ],
      ),
      ArticleSection(
        heading: "Hver syklus er litt forskjellig",
        paragraphs: [
          "Lengden på fasene varierer fra person til person og fra måned til måned. Follikkelfasen endrer seg mest, og derfor er datoer for eggløsning i en app alltid anslag. Når du registrerer hvordan du har det, ser du ditt eget mønster over tid.",
        ],
      ),
    ],
    doctorNote:
        "Snakk med en lege hvis mensen plutselig endrer seg mye, hvis den uteblir i 3 måneder eller mer og du ikke er gravid, eller hvis du blør mellom mensene eller etter sex.",
    sources: [
      ArticleSource(_owh, 'Your menstrual cycle'),
      ArticleSource(_nhs, 'Periods and fertility in the menstrual cycle'),
      ArticleSource(_mayo, "Menstrual cycle: What's normal, what's not"),
    ],
    related: ['cycle-normal', 'fertile-window', 'mood-cycle'],
  ),
  Article(
    id: 'cycle-normal',
    title: "Hva er en normal syklus?",
    category: ArticleCategory.cycle,
    summary:
        "Tjueåtte dager er et gjennomsnitt, ikke en regel. Lær de vanlige variasjonene for sykluslengde, menslengde og blødning.",
    emoji: 'regular',
    sections: [
      ArticleSection(
        paragraphs: [
          "Du har kanskje hørt at en syklus varer 28 dager. Det tallet er bare et gjennomsnitt. Sunne sykluser kan ha ulik lengde, og din kan endre seg litt fra en måned til den neste.",
        ],
      ),
      ArticleSection(
        heading: "De vanlige variasjonene",
        bullets: [
          "Sykluslengde: for de fleste voksne omtrent 21 til 35 dager, regnet fra første dag av én mens til første dag av den neste.",
          "De første årene etter at mensen starter, kan syklusene være lengre og mindre regelmessige. Det jevner seg vanligvis ut med tiden.",
          "Menslengde: vanligvis 2 til 7 dager.",
          "Variasjon: noen dagers forskjell mellom syklusene er vanlig.",
        ],
      ),
      ArticleSection(
        heading: "Blødning og farge",
        paragraphs: [
          "Blødningen er ofte kraftigst de to første dagene og lettere etterpå. Blodet kan være knallrødt, mørkerødt eller brunt, særlig i starten eller slutten av mensen. Små klumper kan være normalt på dager med kraftigere blødning.",
        ],
      ),
      ArticleSection(
        heading: "Derfor hjelper det å følge med",
        paragraphs: [
          "Det viktigste er hva som er normalt for deg. Når du registrerer mensen i noen måneder, blir det lettere å legge merke til en reell endring, og å beskrive den tydelig hvis du en dag snakker med en lege eller sykepleier.",
        ],
      ),
    ],
    doctorNote:
        "Gå til lege hvis syklusene dine ofte er kortere enn 21 dager eller lengre enn 35 dager, hvis en mens varer mer enn 7 dager, hvis mensen uteblir i 3 måneder eller mer, eller hvis du blør mellom mensene, etter sex eller etter overgangsalderen.",
    sources: [
      ArticleSource(_nhs, 'Periods'),
      ArticleSource(_acog, 'Abnormal Uterine Bleeding'),
      ArticleSource(_mayo, "Menstrual cycle: What's normal, what's not"),
    ],
    related: ['cycle-irregular', 'period-heavy', 'cycle-phases'],
  ),
  Article(
    id: 'cycle-irregular',
    title: "Hvorfor syklusen endrer seg fra måned til måned",
    category: ArticleCategory.cycle,
    summary:
        "Det er vanlig at mensen kommer sent eller tidlig. Her er noen hverdagslige grunner til at syklusen kan forskyve seg, og tegn som er verdt å sjekke.",
    emoji: 'irregular',
    sections: [
      ArticleSection(
        paragraphs: [
          "Syklusen din reagerer på det som skjer i livet og kroppen din. En mens som av og til kommer noen dager for tidlig eller for sent, er vanligvis ikke noe å bekymre seg for.",
        ],
      ),
      ArticleSection(
        heading: "Vanlige grunner",
        bullets: [
          "Stress, reiser eller endret rutine, som kan forsinke eggløsningen.",
          "Store endringer i vekt, kosthold eller trening.",
          "Sykdom, selv en kraftig forkjølelse.",
          "Å starte, slutte med eller bytte hormonell prevensjon.",
          "Amming.",
          "Årene etter at mensen starter, og årene før overgangsalderen (perimenopause).",
          "Graviditet. Hvis du har hatt sex og mensen er sen, er en graviditetstest et godt første steg.",
        ],
      ),
      ArticleSection(
        heading: "Når det kan være noe annet",
        paragraphs: [
          "Noen tilstander kan gjøre syklusene uregelmessige, for eksempel polycystisk ovariesyndrom (PCOS) eller problemer med skjoldbruskkjertelen. Bare en lege kan undersøke dette. Datoene du har registrert, er nyttige å ta med.",
        ],
      ),
      ArticleSection(
        heading: "Hva registreringene kan vise",
        paragraphs: [
          "Én uvanlig måned sier lite. Flere måneder med registreringer viser om syklusen forskyver seg litt eller endrer seg mye. Når syklusene dine varierer, blir også LUMAs prognoser anslag med et bredere spenn.",
        ],
      ),
      ArticleSection(
        heading: "En god vane",
        paragraphs: [
          "Registrer hver mensstart, også når den kommer tidlig eller sent. Over tid kan Petaly vise deg spennet syklusene dine vanligvis ligger innenfor.",
        ],
      ),
    ],
    doctorNote:
        "Gå til lege hvis mensen uteblir i 3 måneder eller mer og du ikke er gravid, hvis sykluslengden svinger mye fra måned til måned, hvis du blør mellom mensene eller etter sex, eller hvis du også merker økt hårvekst, kviser eller vektendring du ikke kan forklare.",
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
    title: "Menssmerter: hvorfor de kommer",
    category: ArticleCategory.periods,
    summary:
        "Menssmerter er vanlige, men de bør ikke stoppe livet ditt. Hva som forårsaker dem, hva mange synes hjelper, og når du bør sjekke det.",
    emoji: 'cramps',
    sections: [
      ArticleSection(
        paragraphs: [
          "Menssmerter er en av de vanligste grunnene til at folk søker råd. De starter ofte rett før eller samtidig med at blødningen begynner, og er vanligvis sterkest den første dagen eller de to første dagene.",
        ],
      ),
      ArticleSection(
        heading: "Hvorfor det skjer",
        paragraphs: [
          "Under mensen trekker livmoren seg sammen for å støte ut slimhinnen. Stoffer som kalles prostaglandiner, driver disse sammentrekningene. Høyere nivåer kan gi sterkere smerter, som kjennes nederst i magen, i ryggen eller i lårene.",
        ],
      ),
      ArticleSection(
        heading: "Det mange synes hjelper",
        bullets: [
          "Varme på magen eller ryggen, som en varmeflaske eller et varmt bad.",
          "Rolig bevegelse som gåturer, tøying eller yoga.",
          "Hvile, og en lett massasje nederst på magen.",
          "Reseptfrie smertestillende. Apoteket kan fortelle deg hvilken type som passer deg og hvordan du bruker den trygt.",
        ],
      ),
      ArticleSection(
        heading: "Smerter som ikke er typiske",
        paragraphs: [
          "Noen ganger henger smertefull mens sammen med tilstander som endometriose eller muskelknuter (myomer). Tegn kan være smerter som blir verre over tid, smerter som varer utover mensen, eller smerter under sex. Dette er verdt å snakke med en lege om, ikke noe du skal bite tennene sammen gjennom.",
        ],
      ),
      ArticleSection(
        heading: "Følg med på smertene",
        paragraphs: [
          "Når du registrerer smertene og hvor sterke de er, ser du om de holder seg like, blir mindre eller blir verre over månedene. Det er nyttig å vise en lege.",
        ],
      ),
    ],
    doctorNote:
        "Gå til lege hvis smertene hindrer deg i å gå på skole, jobb eller gjøre daglige aktiviteter, hvis smertestillende ikke hjelper, hvis smertene er nye eller blir verre, eller hvis du også har smerter under sex, feber eller uvanlig utflod.",
    sources: [
      ArticleSource(_nhs, 'Period pain'),
      ArticleSource(_acog, 'Dysmenorrhea: Painful Periods'),
      ArticleSource(_mayo, 'Menstrual cramps'),
    ],
    related: ['period-heavy', 'move-cycle', 'period-pms'],
  ),
  Article(
    id: 'period-heavy',
    title: "Når er blødningen for kraftig?",
    category: ArticleCategory.periods,
    summary:
        "Kraftig mens er vanlig og kan ofte behandles. Enkle tegn kan hjelpe deg å se om blødningen din er kraftigere enn vanlig.",
    emoji: 'drop',
    sections: [
      ArticleSection(
        paragraphs: [
          "Det er vanskelig å vite hvordan en kraftig mens ser ut når du bare har kjent din egen. Kraftig menstruasjonsblødning er vanlig, og det er lurt å kjenne tegnene, fordi den kan gjøre deg sliten og gi lavt jernnivå.",
        ],
      ),
      ArticleSection(
        heading: "Tegn på at blødningen kan være kraftig",
        bullets: [
          "Du blør gjennom et bind eller en tampong hver time i flere timer på rad.",
          "Du må bruke to produkter samtidig, eller bytte om natten.",
          "Du får blodklumper omtrent på størrelse med en mynt eller større.",
          "Mensen varer lenger enn 7 dager.",
          "Du planlegger dagene rundt mensen, eller blør gjennom klærne.",
          "Du føler deg svært sliten eller andpusten under mensen.",
        ],
      ),
      ArticleSection(
        heading: "Mulige årsaker",
        paragraphs: [
          "Noen ganger finnes det ingen tydelig årsak. Andre ganger henger kraftig mens sammen med muskelknuter (myomer), polypper, endometriose, en blødningsforstyrrelse, problemer med skjoldbruskkjertelen eller enkelte typer prevensjon. En lege kan undersøke det og gå gjennom mulighetene med deg.",
        ],
      ),
      ArticleSection(
        heading: "Registrering hjelper",
        paragraphs: [
          "Når du registrerer blødningsmengden hver dag, får du et tydeligere bilde enn hukommelsen gir. Det kan hjelpe deg å forklare hva som skjer når du er hos legen.",
        ],
      ),
      ArticleSection(
        heading: "Du trenger ikke bare finne deg i det",
        paragraphs: [
          "Mange tror at kraftig mens bare er noe man må leve med. Det stemmer ikke. Det finnes flere måter å håndtere det på, og en lege kan hjelpe deg å finne en som passer for deg.",
        ],
      ),
    ],
    doctorNote:
        "Gå til lege hvis kraftig mens påvirker hverdagen din eller du merker noen av tegnene over. Søk akutt hjelp hvis du blør gjennom mer enn ett bind eller én tampong i timen i over 2 timer, eller hvis du føler deg nær ved å besvime eller er svimmel.",
    sources: [
      ArticleSource(_nhs, 'Heavy periods'),
      ArticleSource(_acog, 'Heavy Menstrual Bleeding'),
      ArticleSource(_cdc, 'Heavy Menstrual Bleeding'),
    ],
    related: ['iron-periods', 'period-products', 'cycle-normal'],
  ),
  Article(
    id: 'period-pms',
    title: "PMS: dagene før mensen",
    category: ArticleCategory.periods,
    summary:
        "Oppblåsthet, ømme bryster, nedstemthet eller søtsug i uka før mensen er vanlig. Her er hva som ligger bak.",
    emoji: 'worried',
    sections: [
      ArticleSection(
        paragraphs: [
          "Premenstruelt syndrom (PMS) er navnet på fysiske og følelsesmessige plager som dukker opp en til to uker før mensen og letter når blødningen starter. De fleste som har mens, merker i hvert fall noen av dem.",
        ],
      ),
      ArticleSection(
        heading: "Vanlige symptomer",
        bullets: [
          "Oppblåsthet, ømme bryster, hodepine eller kviser.",
          "Tretthet eller søvnproblemer.",
          "Matlyst på bestemte ting (sug).",
          "Irritabilitet, uro, tristhet eller humørsvingninger.",
        ],
      ),
      ArticleSection(
        heading: "Hvorfor det skjer",
        paragraphs: [
          "PMS henger sammen med at hormonene stiger og synker etter eggløsning. Man vet ikke helt hvorfor noen kjenner det sterkt og andre nesten ikke.",
        ],
      ),
      ArticleSection(
        heading: "Ting som kan hjelpe",
        bullets: [
          "Regelmessig bevegelse, selv korte gåturer.",
          "Faste måltider, og mindre salt, koffein og alkohol i dagene før mensen.",
          "Nok søvn, og tid til å slappe av.",
          "Registrer symptomene i 2 eller 3 sykluser for å se mønsteret ditt.",
        ],
      ),
      ArticleSection(
        heading: "Når det er mer enn PMS",
        paragraphs: [
          "For noen er plagene så sterke at de påvirker jobb, forhold eller hvordan de ser på seg selv. Dette kan være premenstruell dysforisk lidelse (PMDD). Det er en reell tilstand, og det finnes hjelp å få.",
        ],
      ),
      ArticleSection(
        heading: "Loggen din som veiviser",
        paragraphs: [
          "Når du vet hvilke dager som pleier å være tyngre, kan du planlegge rundt dem: legge deg tidligere, ta mindre på deg på jobb eller ha en roligere helg.",
        ],
      ),
    ],
    doctorNote:
        "Gå til lege hvis plagene gjør hverdagen vanskelig eller ikke letter etter at mensen har startet. Hvis du noen gang har tanker om å skade deg selv, kontakt nødetatene eller en krisetelefon med en gang.",
    sources: [
      ArticleSource(_nhs, 'PMS (premenstrual syndrome)'),
      ArticleSource(_acog, 'Premenstrual Syndrome (PMS)'),
      ArticleSource(_owh, 'Premenstrual syndrome (PMS)'),
    ],
    related: ['mood-cycle', 'bloating', 'period-cramps'],
  ),
  Article(
    id: 'period-products',
    title: "Bind, tamponger, menskopper og menstruasjonstruser",
    category: ArticleCategory.periods,
    summary:
        "Det finnes ikke ett riktig valg. En kort guide til de vanligste mensproduktene og hvordan du bruker dem trygt.",
    emoji: 'hibiscus',
    sections: [
      ArticleSection(
        paragraphs: [
          "Det beste mensproduktet er det som føles behagelig og passer dagen din. Mange bruker mer enn ett, for eksempel menskopp om dagen og menstruasjonstruse om natten.",
        ],
      ),
      ArticleSection(
        heading: "De viktigste alternativene",
        bullets: [
          "Bind festes inni trusa. Bytt dem med noen timers mellomrom, eller før hvis de føles fulle.",
          "Tamponger sitter inne i skjeden. Bruk den laveste sugeevnen du trenger, og bytt hver 4. til 8. time.",
          "Menskopper og mensdisker samler opp blodet i stedet for å suge det opp. Tøm og vask dem slik produsentens bruksanvisning sier.",
          "Menstruasjonstruser har et absorberende lag og vaskes etter bruk. De passer til lette dager eller som ekstra sikring.",
        ],
      ),
      ArticleSection(
        heading: "Litt om toksisk sjokksyndrom",
        paragraphs: [
          "Toksisk sjokksyndrom (TSS) er en sjelden, men alvorlig infeksjon som er knyttet til tamponger og andre produkter som brukes inne i kroppen. Å bytte produkt jevnlig og bruke den laveste sugeevnen du trenger, reduserer risikoen.",
        ],
      ),
      ArticleSection(
        heading: "En nyttig vane",
        paragraphs: [
          "Hvor ofte du bytter produkt, er også en enkel måte å vurdere blødningen på. Hvis du må bytte mye oftere enn før, er det verdt å notere i loggen din.",
        ],
      ),
      ArticleSection(
        heading: "Komfort og pris",
        paragraphs: [
          "Gjenbruksprodukter som menskopper og menstruasjonstruser koster mer i starten, men kan spare både penger og avfall over tid. Prøv det som passer kroppen, budsjettet og rutinene dine. Du kan når som helst ombestemme deg.",
        ],
      ),
    ],
    doctorNote:
        "Søk akutt medisinsk hjelp hvis du plutselig blir svært dårlig mens du bruker tampong eller menskopp, med høy feber, utslett som ligner solbrenthet, oppkast, diaré eller svimmelhet. Ta ut produktet med en gang.",
    sources: [
      ArticleSource(_fda, 'The Facts on Tampons—and How to Use Them Safely'),
      ArticleSource(_nhs, 'Toxic shock syndrome'),
    ],
    related: ['period-heavy', 'period-cramps', 'cycle-normal'],
  ),

  // ------------------------------------------------------------- symptoms
  Article(
    id: 'bloating',
    title: "Oppblåsthet rundt mensen",
    category: ArticleCategory.symptoms,
    summary:
        "Den stramme, oppsvulmede følelsen kommer og går ofte med syklusen. Hvorfor det skjer, og noen skånsomme måter å lindre den på.",
    emoji: 'bloating',
    sections: [
      ArticleSection(
        paragraphs: [
          "Mange føler seg oppblåste dagene før og under mensen. Magen kan føles full, stram eller hoven, og jeansen kan sitte annerledes i noen dager.",
        ],
      ),
      ArticleSection(
        heading: "Hvorfor det skjer",
        paragraphs: [
          "Hormonendringer i andre halvdel av syklusen kan få kroppen til å holde på mer vann. De kan også gjøre fordøyelsen litt tregere, noe som kan gi mer luft og en tung følelse.",
        ],
      ),
      ArticleSection(
        heading: "Skånsomme ting å prøve",
        bullets: [
          "Spis mindre måltider oftere, og spis sakte.",
          "Vær forsiktig med veldig salt mat, som kan øke væskeopphopningen.",
          "Drikk vann gjennom dagen.",
          "Beveg deg litt. En tur etter et måltid kan hjelpe.",
          "Legg merke til om kullsyreholdig drikke eller bestemt mat gjør det verre.",
        ],
      ),
      ArticleSection(
        heading: "Bruk loggen din",
        paragraphs: [
          "Hvis oppblåstheten kommer på samme tidspunkt i hver syklus og forsvinner etter at mensen har startet, henger den sannsynligvis sammen med hormonene dine. Oppblåsthet som varer de fleste dager, uansett syklusdag, er noe annet og verdt å sjekke.",
        ],
      ),
      ArticleSection(
        heading: "Det går vanligvis over",
        paragraphs: [
          "Syklusrelatert oppblåsthet letter ofte i løpet av en dag eller to etter at blødningen starter. Behagelige klær og litt tålmodighet kan gjøre de dagene lettere.",
        ],
      ),
    ],
    doctorNote:
        "Gå til lege hvis du føler deg oppblåst de fleste dager i 3 uker eller mer, eller hvis oppblåstheten kommer sammen med vekttap du ikke kan forklare, blod i avføringen, vedvarende magesmerter eller at du blir mett veldig fort.",
    sources: [
      ArticleSource(_nhs, 'Bloating'),
      ArticleSource(_nhs, 'PMS (premenstrual syndrome)'),
    ],
    related: ['period-pms', 'move-cycle', 'headaches'],
  ),
  Article(
    id: 'headaches',
    title: "Hodepine og syklusen din",
    category: ArticleCategory.symptoms,
    summary:
        "Noe hodepine følger en månedlig rytme. Hvordan hormonene spiller inn, og hvordan en enkel dagbok kan hjelpe deg og legen din.",
    emoji: 'headache',
    sections: [
      ArticleSection(
        paragraphs: [
          "Hvis hodepinen ser ut til å komme rundt mensen, er det ikke noe du innbiller deg. For noen henger migreneanfall sammen med menstruasjonssyklusen.",
        ],
      ),
      ArticleSection(
        heading: "Koblingen til hormonene",
        paragraphs: [
          "Østrogenet faller rett før mensen starter. Hos dem som er følsomme for det, kan dette fallet utløse hodepine eller et migreneanfall, ofte fra 2 dager før til 3 dager etter at blødningen begynner.",
        ],
      ),
      ArticleSection(
        heading: "Skriv hodepinedagbok",
        paragraphs: [
          "Registrer dagene du har hodepine sammen med mensen. Etter 2 eller 3 sykluser kan et mønster vise seg. Denne oversikten er svært nyttig hvis du snakker med en lege om det.",
        ],
      ),
      ArticleSection(
        heading: "Hverdagsvaner som kan hjelpe",
        bullets: [
          "Faste måltider og nok vann.",
          "En jevn søvnrytme, også i helgene.",
          "Legg merke til andre utløsende faktorer, som måltider du hopper over, eller stress.",
        ],
      ),
      ArticleSection(
        heading: "Migrene og prevensjon",
        paragraphs: [
          "Hvis du har migrene med aura (for eksempel blinkende lys eller sikksakklinjer før hodepinen), si fra til den som skriver ut prevensjonen din, fordi det kan påvirke hvilke metoder som passer.",
        ],
      ),
      ArticleSection(
        heading: "Hvil når du trenger det",
        paragraphs: [
          "Under et anfall synes mange at et mørkt, stille rom hjelper. Hvis hodepinen ofte går ut over jobb eller studier, er det en god grunn til å be om hjelp, ikke noe du skal bite tennene sammen gjennom.",
        ],
      ),
    ],
    doctorNote:
        "Gå til lege hvis hodepinen er hyppig, sterk eller endrer seg. Ring nødnummeret ved plutselig, svært sterk hodepine, eller hodepine med stiv nakke og feber, forvirring, svakhet, utydelig tale eller synstap.",
    sources: [
      ArticleSource(_nhs, 'Migraine'),
      ArticleSource(_nhs, 'Headaches'),
    ],
    related: ['sleep-cycle', 'period-pms', 'stress-cycle'],
  ),
  Article(
    id: 'discharge',
    title: "Utflod gjennom måneden",
    category: ArticleCategory.symptoms,
    summary:
        "Utflod er normalt, og den endrer seg gjennom syklusen. Hva som er typisk, og hvilke endringer som er verdt å sjekke.",
    emoji: 'sparkles',
    sections: [
      ArticleSection(
        paragraphs: [
          "Utflod er væske som lages av livmorhalsen og skjeden. Den holder skjeden ren og fuktig og bidrar til å beskytte mot infeksjoner. Mengden og konsistensen endrer seg med hormonene dine.",
        ],
      ),
      ArticleSection(
        heading: "Et typisk mønster",
        bullets: [
          "Rett etter mensen: lite eller ingen, eller litt klebrig.",
          "Før eggløsning: mer kremaktig, deretter våtere.",
          "Rundt eggløsning: klar, glatt og tøyelig, litt som rå eggehvite.",
          "Etter eggløsning: tykkere og mindre av den.",
        ],
      ),
      ArticleSection(
        heading: "Stell av området",
        paragraphs: [
          "Skjeden renser seg selv. Det holder å vaske utsiden med vann eller en mild såpe uten parfyme. Skylling av skjeden og parfymerte produkter kan forstyrre den naturlige balansen.",
        ],
      ),
      ArticleSection(
        heading: "Endringer å legge merke til",
        paragraphs: [
          "En endring som er ny for deg, er verdt å følge med på, for eksempel sterk fiskelukt, grønn, gul eller grå farge, en tykk, hvit konsistens som minner om cottage cheese, eller kløe og sårhet.",
        ],
      ),
      ArticleSection(
        heading: "Utflod og de fruktbare dagene dine",
        paragraphs: [
          "Den klare, tøyelige utfloden rundt eggløsning hjelper sædcellene å bevege seg. Noen bruker den som ett av tegnene på sitt fruktbare vindu. Den er et anslag, som alle andre tegn, og ikke en pålitelig måte å unngå graviditet på alene.",
        ],
        bullets: [
          "Litt sporblødning alene kan forekomme, men registrer det så du ser om det kommer tilbake.",
        ],
      ),
    ],
    doctorNote:
        "Gå til lege eller en klinikk for seksuell helse hvis utfloden endrer farge, lukt eller konsistens, eller kommer sammen med kløe, svie, smerter når du tisser, smerter i bekkenet eller blødning mellom mensene eller etter sex.",
    sources: [
      ArticleSource(_nhs, 'Vaginal discharge'),
      ArticleSource(_owh, 'Vaginal yeast infections'),
    ],
    related: ['fertile-window', 'cycle-phases', 'ovulation-tests'],
  ),
  Article(
    id: 'sleep-cycle',
    title: "Søvn gjennom syklusen",
    category: ArticleCategory.symptoms,
    summary:
        "Urolige netter før mensen er vanlig. Hvordan hormonene påvirker søvnen, og små vaner som støtter den.",
    emoji: 'moon',
    sections: [
      ArticleSection(
        paragraphs: [
          "Noen sover godt hele måneden. Andre merker lettere og mer oppstykket søvn i dagene før mensen, eller føler seg ekstra søvnige under den.",
        ],
      ),
      ArticleSection(
        heading: "Hva som endrer seg",
        paragraphs: [
          "Etter eggløsning stiger progesteronet, og kroppstemperaturen øker litt. En varmere kropp kan gjøre det vanskeligere å sovne og sove gjennom natten. Menssmerter, hodepine og nedstemthet før mensen kan også gå ut over hvilen.",
        ],
      ),
      ArticleSection(
        heading: "Vaner som støtter søvnen",
        bullets: [
          "Legg deg og stå opp omtrent til samme tid hver dag.",
          "Hold soverommet kjølig, mørkt og stille.",
          "Kutt ned på koffein om ettermiddagen og kvelden.",
          "Legg bort skjermene en stund før du legger deg.",
          "På netter med kraftig blødning, bruk beskyttelse du stoler på, så du slipper å bekymre deg for lekkasjer.",
        ],
      ),
      ArticleSection(
        heading: "Legg merke til mønsteret ditt",
        paragraphs: [
          "Når du registrerer søvn og energi i noen sykluser, kan du se om dårlige netter samler seg før mensen. Å vite det kan gjøre det lettere å planlegge en roligere uke.",
        ],
      ),
      ArticleSection(
        heading: "Hvile teller også",
        paragraphs: [
          "Hvis du har sovet lite, kan en roligere kveld og en kort hvil på dagtid hjelpe deg gjennom dagen. Vær snill med deg selv på dager med lite energi.",
        ],
      ),
    ],
    doctorNote:
        "Gå til lege hvis dårlig søvn varer i flere uker og påvirker dagene dine, hvis du snorker høyt eller slutter å puste i søvne, eller hvis nedstemthet holder deg våken.",
    sources: [
      ArticleSource(_nhs, 'Insomnia'),
      ArticleSource(_owh, 'Premenstrual syndrome (PMS)'),
    ],
    related: ['mood-cycle', 'headaches', 'stress-cycle'],
  ),

  // ------------------------------------------------------------ fertility
  Article(
    id: 'fertile-window',
    title: "Det fruktbare vinduet, forklart",
    category: ArticleCategory.fertility,
    summary:
        "Graviditet er bare mulig på noen dager i syklusen. Hvordan det fruktbare vinduet fungerer, og hvorfor datoene i appen er anslag.",
    emoji: 'seedling',
    sections: [
      ArticleSection(
        paragraphs: [
          "Det fruktbare vinduet er tiden i hver syklus da sex kan føre til graviditet. Det er omtrent 6 dager langt: de 5 dagene før eggløsning og selve eggløsningsdagen.",
        ],
      ),
      ArticleSection(
        heading: "Hvorfor akkurat de dagene",
        paragraphs: [
          "Sædceller kan leve i kroppen i opptil omtrent 5 dager. Et egg lever i omtrent 12 til 24 timer etter at det er sluppet. Derfor er graviditet mest sannsynlig når sædcellene allerede venter når egget kommer.",
        ],
      ),
      ArticleSection(
        heading: "Å finne eggløsningen",
        paragraphs: [
          "Eggløsningen skjer vanligvis omtrent 12 til 16 dager før neste mens, ikke alltid på dag 14. Tegn kan være klar, tøyelig utflod, en positiv eggløsningstest eller en liten, varig økning i kroppstemperaturen etter eggløsning.",
        ],
      ),
      ArticleSection(
        heading: "Anslag, ikke garantier",
        paragraphs: [
          "Petaly anslår det fruktbare vinduet ditt ut fra mensdatoene du registrerer. Eggløsningen kan flytte seg fra syklus til syklus, så anslaget kan bomme, særlig når syklusene er uregelmessige. Det er ikke en prevensjonsmetode.",
        ],
      ),
      ArticleSection(
        heading: "Tegn du kan følge med på",
        paragraphs: [
          "Å kombinere flere tegn kan gjøre anslaget ditt mer nyttig. Noen følger med på utflod, eggløsningstester og mensdatoer sammen. Hvert tegn alene har begrensninger, så se på mønsteret over noen sykluser.",
        ],
      ),
    ],
    doctorNote:
        "Hvis du vil unngå graviditet, snakk med en lege, helsesykepleier eller apoteket om prevensjon. Hvis du prøver å få barn og syklusene dine er svært uregelmessige, be en lege om råd tidlig.",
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
    title: "Slik fungerer eggløsningstester",
    category: ArticleCategory.fertility,
    summary:
        "Eggløsningstester for hjemmebruk ser etter en hormontopp før eggløsning. Når du bør begynne å teste, og hvordan du leser resultatene.",
    emoji: 'eyes',
    sections: [
      ArticleSection(
        paragraphs: [
          "Eggløsningstester, også kalt LH-tester, måler luteiniserende hormon (LH) i urinen. LH stiger kraftig 1 til 2 dager før en eggstokk slipper et egg.",
        ],
      ),
      ArticleSection(
        heading: "Når du bør teste",
        bullets: [
          "Begynn noen dager før du venter eggløsning. Med en syklus på 28 dager er det ofte rundt dag 10 eller 11.",
          "Test omtrent til samme tid hver dag, og følg testens bruksanvisning om tidspunkt og drikke.",
          "Fortsett å teste til du får et positivt resultat.",
        ],
      ),
      ArticleSection(
        heading: "Slik leser du resultatet",
        paragraphs: [
          "Et positivt resultat betyr at LH-toppen har startet, og at eggløsning sannsynligvis skjer i løpet av omtrent det neste døgnet. Dagen med positiv test og dagen etter er de mest fruktbare.",
        ],
      ),
      ArticleSection(
        heading: "Begrensninger du bør kjenne til",
        paragraphs: [
          "En positiv test beviser ikke at et egg ble sluppet. Noen tilstander, som PCOS, kan gi positive resultater mange dager. Også noen legemidler kan påvirke resultatene, så les pakningsvedlegget. Du kan registrere tester i Petaly for å se dem ved siden av syklusen din.",
        ],
      ),
      ArticleSection(
        heading: "Tips for tydeligere resultater",
        paragraphs: [
          "Les av resultatet innen tiden som står i bruksanvisningen, fordi strekene kan endre seg etterpå. Hvis syklusene dine varierer mye, må du kanskje begynne å teste tidligere og bruke flere tester.",
        ],
      ),
    ],
    doctorNote:
        "Snakk med en lege hvis du aldri får et positivt resultat over flere sykluser, hvis mensen din er svært uregelmessig, eller hvis du har prøvd å bli gravid i et år (eller 6 måneder hvis du er 35 eller eldre).",
    sources: [
      ArticleSource(_mayo, 'Ovulation signs: When is conception most likely?'),
      ArticleSource(_nhs, 'Trying to get pregnant'),
    ],
    related: ['fertile-window', 'ttc-first-steps', 'cycle-irregular'],
  ),
  Article(
    id: 'ttc-first-steps',
    title: "Å prøve å bli gravid: de første stegene",
    category: ArticleCategory.fertility,
    summary:
        "Tenker du på å få barn? Noen enkle steg før og mens dere prøver, kan gi en god start.",
    emoji: 'heart',
    sections: [
      ArticleSection(
        paragraphs: [
          "Det kan ta tid å bli gravid, selv når alt fungerer som det skal. De fleste par som har regelmessig sex uten prevensjon, blir gravide i løpet av et år.",
        ],
      ),
      ArticleSection(
        heading: "Før du begynner",
        bullets: [
          "Ta et daglig tilskudd av folsyre (400 mikrogram er det vanlige rådet) fra før du begynner å prøve og til uke 12 i svangerskapet. Det bidrar til å forebygge noen fosterskader i hjernen og ryggraden.",
          "Sjekk med en lege eller apoteket om legemidler du bruker.",
          "Slutt å røyke og kutt ut alkohol hvis du kan.",
          "Spør om vaksinene og helsesjekkene dine er oppdatert.",
        ],
      ),
      ArticleSection(
        heading: "Mens dere prøver",
        paragraphs: [
          "Sex hver 2. til 3. dag gjennom hele syklusen gjør at det sannsynligvis er sædceller til stede i det fruktbare vinduet. Du trenger ikke time det perfekt. Når du registrerer mensen, ser du den vanlige sykluslengden din.",
        ],
      ),
      ArticleSection(
        heading: "Ta vare på hverandre",
        paragraphs: [
          "Å prøve å få barn kan være følelsesmessig krevende. Det er helt greit å ta pauser fra registreringen hvis det begynner å føles som et press.",
        ],
      ),
      ArticleSection(
        heading: "En sunn hverdag for begge partnere",
        paragraphs: [
          "Å spise godt, holde seg aktiv, ha en sunn vekt og begrense alkohol kan støtte fruktbarheten for alle involverte, ikke bare for den som skal bære svangerskapet.",
        ],
      ),
    ],
    doctorNote:
        "Gå til lege hvis dere har prøvd i 12 måneder (eller 6 måneder hvis du er 35 eller eldre), eller tidligere hvis mensen er uregelmessig eller uteblir, eller hvis du vet om en tilstand som kan påvirke fruktbarheten.",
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
    title: "Tidlige tegn på graviditet og når du bør teste",
    category: ArticleCategory.pregnancy,
    summary:
        "Utebliven mens er det mest kjente tegnet, men ikke det eneste. Når en hjemmetest gir det mest pålitelige svaret.",
    emoji: 'hourglass',
    sections: [
      ArticleSection(
        paragraphs: [
          "Tidlig graviditet kan føles mye som dagene før mensen, og det gjør det vanskelig å skille dem fra hverandre bare ut fra symptomene.",
        ],
      ),
      ArticleSection(
        heading: "Mulige tidlige tegn",
        bullets: [
          "Mensen uteblir.",
          "Kvalme, med eller uten oppkast.",
          "Såre eller ømme bryster.",
          "Å føle seg svært sliten.",
          "Å måtte tisse oftere.",
          "Litt sporblødning rundt tiden mensen skulle kommet.",
        ],
      ),
      ArticleSection(
        heading: "Når du bør ta en test",
        paragraphs: [
          "Graviditetstester for hjemmebruk påviser et hormon som heter hCG i urinen. De fleste er mest pålitelige fra første dag mensen er forsinket. Tester du tidligere, kan du få et negativt resultat selv om du er gravid. Hvis mensen fortsatt ikke kommer, test igjen noen dager senere.",
        ],
      ),
      ArticleSection(
        heading: "Neste steg",
        paragraphs: [
          "Hvis testen er positiv, ta kontakt med en lege, jordmor eller klinikk for å starte svangerskapsoppfølgingen. Hvis du er usikker på hva du føler om resultatet, kan de også gå gjennom valgmulighetene med deg.",
        ],
      ),
      ArticleSection(
        heading: "Hvis resultatet er negativt",
        paragraphs: [
          "En negativ test uten mens kan fortsatt være en tidlig graviditet, eller syklusen kan rett og slett være forsinket. Test igjen om noen dager, og snakk med en lege hvis mensen ikke kommer.",
        ],
      ),
    ],
    doctorNote:
        "Søk akutt medisinsk hjelp hvis du kan være gravid og har blødning med sterke smerter på den ene siden av magen, smerter ytterst på skulderen, eller føler deg nær ved å besvime. Dette kan være tegn på svangerskap utenfor livmoren.",
    sources: [
      ArticleSource(_nhs, 'Signs and symptoms of pregnancy'),
      ArticleSource(_nhs, 'Doing a pregnancy test'),
      ArticleSource(_nhs, 'Ectopic pregnancy'),
    ],
    related: ['pregnancy-first-weeks', 'ttc-first-steps', 'cycle-irregular'],
  ),
  Article(
    id: 'pregnancy-first-weeks',
    title: "De første ukene etter en positiv test",
    category: ArticleCategory.pregnancy,
    summary:
        "En rolig sjekkliste for de første ukene: hvem du bør kontakte, hva du bør begynne med og hva du bør unngå.",
    emoji: 'baby',
    sections: [
      ArticleSection(
        paragraphs: [
          "En positiv test kan gi glede, bekymring eller begge deler. Du trenger ikke ordne alt med en gang. Disse stegene dekker det grunnleggende.",
        ],
      ),
      ArticleSection(
        heading: "Bestill den første timen",
        paragraphs: [
          "Ta kontakt med en lege, jordmor eller klinikk for å starte svangerskapsoppfølgingen. Tidlige kontroller hjelper med å oppdage det som trenger oppmerksomhet, og gir deg et sted å stille spørsmål.",
        ],
      ),
      ArticleSection(
        heading: "Det grunnleggende i hverdagen",
        bullets: [
          "Fortsett å ta folsyre til minst uke 12.",
          "Unngå alkohol og røyking. Det finnes ingen kjent trygg mengde alkohol i svangerskapet.",
          "Sjekk alle legemidler og kosttilskudd med en lege eller apoteket.",
          "Spør hvilken mat du bør unngå, for eksempel noen upasteuriserte oster og kjøtt som ikke er gjennomstekt.",
          "Hold koffeininntaket lavt.",
        ],
      ),
      ArticleSection(
        heading: "Vanlige tidlige plager",
        paragraphs: [
          "Tretthet, kvalme og ømme bryster er vanlig de første ukene. Små, hyppige måltider og hvile kan hjelpe. De som følger deg opp, kan foreslå mer hvis kvalmen er vanskelig å håndtere.",
        ],
      ),
      ArticleSection(
        heading: "Ta vare på sinnet også",
        paragraphs: [
          "Store nyheter kan gi blandede følelser. Det er normalt å være begeistret den ene dagen og bekymret den neste. Snakk med folk du stoler på, og si fra til de som følger deg opp hvis bekymring eller nedstemthet ikke gir seg.",
        ],
        bullets: [
          "Skriv ned spørsmålene dine før timene, så du ikke glemmer dem.",
        ],
      ),
    ],
    doctorNote:
        "Kontakt lege eller jordmor raskt hvis du har blødning, kramper eller sterke smerter, hvis du ikke klarer å holde på noe mat eller drikke, eller hvis du har høy feber.",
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
    title: "Hvorfor humøret ditt svinger med syklusen",
    category: ArticleCategory.mind,
    summary:
        "Å føle seg lys til sinns én uke og flat den neste er vanlig. Hvordan hormonene kan spille inn, og måter å være snill med deg selv på.",
    emoji: 'thinking',
    sections: [
      ArticleSection(
        paragraphs: [
          "Humøret formes av mange ting: søvn, stress, relasjoner, helse og mer. Syklusen er én av dem. Mange merker mønstre når de begynner å registrere hvordan de har det.",
        ],
      ),
      ArticleSection(
        heading: "Et vanlig mønster",
        paragraphs: [
          "Noen føler seg mer energiske og sosiale når østrogenet stiger før eggløsning. I dagene før mensen, når hormonene faller, kan de føle seg mer irritable, gråtkvalte eller engstelige. Ikke alle har dette mønsteret, og det er også normalt.",
        ],
      ),
      ArticleSection(
        heading: "Måter å støtte deg selv på",
        bullets: [
          "Planlegg lettere dager når du venter å føle deg nedfor, hvis du kan.",
          "Beveg kroppen på en måte du liker.",
          "Hold faste måltider og søvnvaner.",
          "Snakk med noen du stoler på om hvordan du har det.",
          "Registrer humøret ditt, så du kan se om det følger syklusen.",
        ],
      ),
      ArticleSection(
        heading: "Det er ikke «bare hormoner»",
        paragraphs: [
          "Følelsene dine er ekte, uansett årsak. Hvis nedstemtheten varer mesteparten av måneden, er den kanskje ikke knyttet til syklusen, og den fortjener oppfølging i seg selv.",
        ],
      ),
      ArticleSection(
        heading: "Snakk om det",
        paragraphs: [
          "Å fortelle dem som står deg nær om mønsteret ditt kan hjelpe dem å forstå deg bedre, og kan gjøre de tyngre dagene mindre ensomme.",
        ],
      ),
    ],
    doctorNote:
        "Gå til lege hvis nedstemthet eller angst varer mer enn 2 uker, hvis det gjør hverdagen vanskelig, eller hvis humørsvingningene før mensen er sterke. Hvis du har tanker om å skade deg selv, kontakt nødetatene eller en krisetelefon med en gang.",
    sources: [
      ArticleSource(_nhs, 'PMS (premenstrual syndrome)'),
      ArticleSource(_owh, 'Premenstrual syndrome (PMS)'),
    ],
    related: ['stress-cycle', 'period-pms', 'sleep-cycle'],
  ),
  Article(
    id: 'stress-cycle',
    title: "Stress og syklusen din",
    category: ArticleCategory.mind,
    summary:
        "En stressende måned kan forskyve mensen. Hvordan stress og syklus henger sammen, og små måter å lette på trykket.",
    emoji: 'lotus',
    sections: [
      ArticleSection(
        paragraphs: [
          "Eksamener, en flytting, et tap eller en travel måned på jobben kan alle vise seg i syklusen din. Det er vanlig at mensen kommer sent etter en stressende periode.",
        ],
      ),
      ArticleSection(
        heading: "Hvordan stress påvirker syklusen",
        paragraphs: [
          "Hjernen styrer hormonene som utløser eggløsning. Langvarig stress kan forsinke eggløsningen, noe som skyver mensen senere. Svært mye stress, sammen med lite matinntak eller mye trening, kan få mensen til å utebli en stund.",
        ],
      ),
      ArticleSection(
        heading: "Små måter å lette stresset på",
        bullets: [
          "Rolig pust: pust inn mens du teller til 4, ut mens du teller til 6, i noen minutter.",
          "En kort tur ute.",
          "Faste måltider og nok søvn.",
          "Si nei til én ting denne uka.",
          "Snakk om det med en venn, et familiemedlem eller en fagperson.",
        ],
      ),
      ArticleSection(
        heading: "Utelukk det åpenbare først",
        paragraphs: [
          "Hvis mensen er sen og du har hatt sex, ta en graviditetstest før du skylder på stress.",
        ],
      ),
      ArticleSection(
        heading: "Legg merke til det i loggen",
        paragraphs: [
          "Legg inn et notat i loggen når du har en stressende uke. Senere kan du se om syklusen forskjøv seg etterpå. Slike mønstre gjør at kroppen føles mindre uforutsigbar.",
        ],
        bullets: ["Stress kan også gjøre PMS og menssmerter sterkere."],
      ),
    ],
    doctorNote:
        "Gå til lege hvis mensen uteblir i 3 måneder eller mer og du ikke er gravid, eller hvis stresset føles vanskelig å håndtere. Det finnes hjelp å få, og å be om den er et sterkt steg.",
    sources: [
      ArticleSource(_nhs, 'Stopped or missed periods'),
      ArticleSource(_mayo, 'Stress management'),
    ],
    related: ['mood-cycle', 'cycle-irregular', 'sleep-cycle'],
  ),

  // ------------------------------------------------------------ nutrition
  Article(
    id: 'iron-periods',
    title: "Jern, mens og tretthet",
    category: ArticleCategory.nutrition,
    summary:
        "Den månedlige blødningen bruker opp jern. Tegn på at du kan ha lite, og matvarer som er rike på det.",
    emoji: 'herb',
    sections: [
      ArticleSection(
        paragraphs: [
          "Jern hjelper blodet med å frakte oksygen rundt i kroppen. Hver mens bruker litt av det, og kraftig mens er en vanlig årsak til lavt jernnivå hos dem som har mens.",
        ],
      ),
      ArticleSection(
        heading: "Tegn på at du kan ha lite",
        bullets: [
          "Tretthet og lite energi som hvile ikke hjelper på.",
          "Andpustenhet, eller hjertebank.",
          "Blek hud, hodepine eller at du fryser.",
        ],
      ),
      ArticleSection(
        heading: "Jernrik mat",
        bullets: [
          "Rødt kjøtt, fjærkre og fisk.",
          "Bønner, linser og kikerter.",
          "Mørkegrønne bladgrønnsaker.",
          "Frokostblandinger og brød tilsatt jern.",
          "Tørket frukt, nøtter og frø.",
        ],
      ),
      ArticleSection(
        heading: "Hjelp kroppen å ta det opp",
        paragraphs: [
          "C-vitamin, som finnes i sitrusfrukter, paprika og tomater, hjelper kroppen å ta opp jern fra plantebasert mat. Te og kaffe kan redusere opptaket, så prøv å drikke dem mellom måltidene i stedet for til maten.",
        ],
      ),
      ArticleSection(
        heading: "Om kosttilskudd",
        paragraphs: [
          "Ikke begynn med jerntabletter uten råd. En enkel blodprøve kan vise om du trenger dem, og for mye jern kan være skadelig.",
        ],
      ),
      ArticleSection(
        heading: "Enkle måltidsideer",
        paragraphs: [
          "En bønnechili med paprika, linsesuppe med en skvett sitron, eller beriket frokostblanding med et glass appelsinjuice kombinerer alle jern med C-vitamin.",
        ],
        bullets: [
          "Hvis du ikke spiser kjøtt, planlegg bønner, linser, tofu og berikede matvarer inn de fleste dager.",
        ],
      ),
    ],
    doctorNote:
        "Gå til lege hvis du er sliten hele tiden, andpusten eller svimmel, eller hvis du har kraftig mens. En blodprøve kan sjekke jernnivået ditt.",
    sources: [
      ArticleSource(_nhs, 'Iron deficiency anaemia'),
      ArticleSource(_mayo, 'Iron deficiency anemia'),
      ArticleSource(_who, 'Anaemia'),
    ],
    related: ['period-heavy', 'move-cycle', 'pregnancy-first-weeks'],
  ),
  Article(
    id: 'move-cycle',
    title: "Bevegelse gjennom syklusen",
    category: ArticleCategory.nutrition,
    summary:
        "Du kan trene i alle faser. Hvordan du lytter til energien din, og hvorfor regelmessig bevegelse kan lindre mensplager.",
    emoji: 'tulip',
    sections: [
      ArticleSection(
        paragraphs: [
          "Det finnes ingen fase i syklusen der du må slutte å bevege deg. Mange opplever at regelmessig aktivitet hjelper mot menssmerter, humør og søvn.",
        ],
      ),
      ArticleSection(
        heading: "Lytt til energien din",
        bullets: [
          "Under mensen: rolige turer, tøying eller yoga kan føles best. Gjør mer hvis du har lyst.",
          "I follikkelfasen: energien øker ofte, en fin tid for noe nytt eller mer intensivt.",
          "Før mensen: du foretrekker kanskje jevnere, roligere økter.",
        ],
      ),
      ArticleSection(
        heading: "Hvor mye er bra",
        paragraphs: [
          "De generelle rådene for voksne er minst 150 minutter moderat aktivitet i uka, som rask gange eller sykling, pluss muskelstyrkende aktivitet 2 dager i uka. All bevegelse teller, og korte økter blir til mye.",
        ],
      ),
      ArticleSection(
        heading: "Næring betyr noe",
        paragraphs: [
          "Å trene hardt uten å spise nok kan få mensen til å stoppe. Utebliven mens hos en aktiv person er et signal om å roe ned og sjekke seg, ikke et tegn på god form.",
        ],
      ),
      ArticleSection(
        heading: "Gjør det hyggelig",
        paragraphs: [
          "Den beste treningen er den du fortsetter med. Dans, svømming, en tur med en venninne eller en kort økt hjemme teller alle sammen. På tyngre dager er fem minutter tøying også en seier.",
        ],
      ),
    ],
    doctorNote:
        "Gå til lege hvis mensen stopper eller blir uregelmessig mens du trener mye, hvis trening gir brystsmerter eller besvimelse, eller før du starter en ny rutine hvis du har en helsetilstand eller er gravid.",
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
    title: "Les sykluskalenderen din",
    category: ArticleCategory.app,
    summary: "Hvordan registrerte og anslåtte dager vises i Kalender.",
    emoji: 'calendar',
    sections: [
      ArticleSection(
        paragraphs: [
          "Åpne Kalender og velg en dag. Datoen du registrerer som mensstart, er utgangspunktet for syklushistorikken din. Tegnforklaringen skiller registrerte menser fra anslåtte datoer.",
          "Bruk årsvisningen for å hoppe til en tidligere måned. Velg en tidligere dag for å oppdatere registreringen.",
        ],
      ),
    ],
    related: ['app-journal', 'cycle-normal'],
  ),
  Article(
    id: 'app-low-energy',
    title: "Lag en plan for en dag med lite energi",
    category: ArticleCategory.app,
    summary: "Bruk energinivået på I dag-siden til å lage en lettere plan.",
    emoji: 'fatigue',
    sections: [
      ArticleSection(
        paragraphs: [
          "På I dag-siden velger du energinivået som passer for deg. Åpne bevegelsesforslaget for å se stegene, eller bytt det ut med et annet alternativ.",
          "Velg bevegelsestiden din i Innstillinger. En plan på ti minutter er et alternativ selv på dager da du vanligvis velger tretti.",
        ],
      ),
    ],
    related: ['move-cycle', 'app-meals'],
  ),
  Article(
    id: 'app-journal',
    title: "Start en symptomdagbok",
    category: ArticleCategory.app,
    summary: "Registrer humør og symptomer, og se tilbake på dem i Innsikt.",
    emoji: 'book',
    sections: [
      ArticleSection(
        paragraphs: [
          "Velg en dag i Kalender. Registrer humøret og symptomene du husker, og legg til et notat hvis noe trenger mer sammenheng.",
          "Åpne Innsikt for å se gjennom registreringene dine samlet. Når du registrerer den samme detaljen på ulike dager, blir det lettere å se tilbake på hvordan du har hatt det.",
        ],
      ),
    ],
    related: ['period-pms', 'app-calendar'],
  ),
  Article(
    id: 'app-meals',
    title: "Velg måltider som passer dagen din",
    category: ArticleCategory.app,
    summary: "Bytt måltidsforslagene på I dag-siden etter det du har.",
    emoji: 'cravings',
    sections: [
      ArticleSection(
        paragraphs: [
          "I dag-siden gir deg to måltidsforslag. Trykk på ett for å lese hvordan det lages, eller bytt det ut hvis du har andre ingredienser.",
          "I Innstillinger velger du Alt, Vegetar eller Vegan for å endre hvilke forslag som vises.",
        ],
      ),
    ],
    related: ['iron-periods', 'app-low-energy'],
  ),
];
