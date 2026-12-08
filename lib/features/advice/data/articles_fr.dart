// La bibliothèque Conseils en français. Mêmes articles, mêmes ids et même
// ordre que articles.dart. Information uniquement, jamais de diagnostic.
// Les sources gardent le nom de l'organisme et le titre original en anglais.

import 'package:cycle_app/features/advice/data/article.dart';

const _nhs = 'NHS';
const _acog = 'ACOG';
const _mayo = 'Mayo Clinic';
const _owh = 'Office on Women\'s Health';
const _who = 'WHO';
const _cdc = 'CDC';
const _fda = 'FDA';

/// Every article in French, in the same order as the English library.
const List<Article> articlesFr = [
  // ---------------------------------------------------------------- cycle
  Article(
    id: 'cycle-phases',
    title: 'Les quatre phases de votre cycle',
    category: ArticleCategory.cycle,
    summary:
        "Votre cycle, ce n'est pas seulement vos règles. Voici ce que fait votre corps à chaque phase, et pourquoi vous pouvez vous sentir différente d'une semaine à l'autre.",
    emoji: 'blossom',
    sections: [
      ArticleSection(
        paragraphs: [
          "Un cycle menstruel commence le premier jour des règles et se termine la veille des suivantes. Pendant ce temps, deux hormones, les œstrogènes et la progestérone, montent puis redescendent. Ces variations expliquent bien des hauts et des bas que vous remarquez dans votre corps et votre humeur.",
        ],
      ),
      ArticleSection(
        heading: 'Phase menstruelle',
        paragraphs: [
          "Ce sont vos règles. La muqueuse de l'utérus s'élimine, car aucune grossesse n'a commencé. Les taux d'hormones sont bas : certaines personnes se sentent fatiguées ou ont besoin de plus de repos. Les saignements durent en général de 2 à 7 jours.",
        ],
      ),
      ArticleSection(
        heading: 'Phase folliculaire',
        paragraphs: [
          "La phase folliculaire commence elle aussi le jour 1 et dure jusqu'à l'ovulation. Les œstrogènes augmentent peu à peu pendant qu'un ovule mûrit dans l'un des ovaires, et la muqueuse de l'utérus se reconstruit. Beaucoup de personnes se sentent plus énergiques au fil de cette phase.",
        ],
      ),
      ArticleSection(
        heading: 'Ovulation',
        paragraphs: [
          "Vers le milieu du cycle, un pic d'hormone lutéinisante (LH) déclenche la libération d'un ovule par un ovaire. L'ovule peut être fécondé pendant environ une journée. Certaines personnes ressentent un petit tiraillement d'un côté du bas-ventre ou remarquent des pertes claires et élastiques.",
        ],
      ),
      ArticleSection(
        heading: 'Phase lutéale',
        paragraphs: [
          "Après l'ovulation, la progestérone augmente pour préparer l'utérus à une éventuelle grossesse. Si aucune grossesse ne commence, les deux hormones chutent et les règles arrivent. C'est à ce moment que peuvent apparaître les symptômes prémenstruels, comme les ballonnements, les seins sensibles ou une humeur en baisse.",
        ],
      ),
      ArticleSection(
        heading: 'Chaque cycle est un peu différent',
        paragraphs: [
          "La durée des phases varie d'une personne à l'autre et d'un mois à l'autre. C'est la phase folliculaire qui change le plus : voilà pourquoi les dates d'ovulation dans une appli sont toujours des estimations. Noter ce que vous ressentez vous aide à voir votre propre rythme au fil du temps.",
        ],
      ),
    ],
    doctorNote:
        "Consultez un médecin si vos règles changent beaucoup d'un coup, si elles s'arrêtent pendant 3 mois ou plus alors que vous n'êtes pas enceinte, ou si vous saignez entre les règles ou après un rapport sexuel.",
    sources: [
      ArticleSource(_owh, 'Your menstrual cycle'),
      ArticleSource(_nhs, 'Periods and fertility in the menstrual cycle'),
      ArticleSource(_mayo, "Menstrual cycle: What's normal, what's not"),
    ],
    related: ['cycle-normal', 'fertile-window', 'mood-cycle'],
  ),
  Article(
    id: 'cycle-normal',
    title: "Qu'est-ce qu'un cycle normal ?",
    category: ArticleCategory.cycle,
    summary:
        "Vingt-huit jours, c'est une moyenne, pas une règle. Découvrez les durées habituelles du cycle et des règles, et ce qu'il faut savoir sur le flux.",
    emoji: 'regular',
    sections: [
      ArticleSection(
        paragraphs: [
          "Vous avez peut-être entendu qu'un cycle dure 28 jours. Ce chiffre n'est qu'une moyenne. Un cycle en bonne santé peut avoir des durées variées, et le vôtre peut changer un peu d'un mois à l'autre.",
        ],
      ),
      ArticleSection(
        heading: 'Les durées habituelles',
        bullets: [
          "Durée du cycle : chez la plupart des adultes, entre 21 et 35 jours environ, du premier jour des règles au premier jour des suivantes.",
          "Pendant les premières années après l'arrivée des règles, les cycles peuvent être plus longs et moins réguliers. Cela se stabilise en général avec le temps.",
          "Durée des règles : en général de 2 à 7 jours.",
          "Variation : quelques jours d'écart entre deux cycles, c'est courant.",
        ],
      ),
      ArticleSection(
        heading: 'Flux et couleur',
        paragraphs: [
          "Le flux est souvent plus abondant les deux premiers jours, puis plus léger. Le sang peut être rouge vif, rouge foncé ou brun, surtout au début ou à la fin des règles. De petits caillots peuvent être normaux les jours de flux abondant.",
        ],
      ),
      ArticleSection(
        heading: 'Pourquoi suivre son cycle aide',
        paragraphs: [
          "Ce qui compte le plus, c'est ce qui est normal pour vous. En notant vos règles pendant quelques mois, il devient plus facile de repérer un vrai changement, et de le décrire clairement si vous en parlez un jour à un médecin ou à une infirmière.",
        ],
      ),
    ],
    doctorNote:
        "Consultez un médecin si vos cycles durent souvent moins de 21 jours ou plus de 35 jours, si vos règles durent plus de 7 jours, si elles s'arrêtent pendant 3 mois ou plus, ou si vous saignez entre les règles, après un rapport sexuel ou après la ménopause.",
    sources: [
      ArticleSource(_nhs, 'Periods'),
      ArticleSource(_acog, 'Abnormal Uterine Bleeding'),
      ArticleSource(_mayo, "Menstrual cycle: What's normal, what's not"),
    ],
    related: ['cycle-irregular', 'period-heavy', 'cycle-phases'],
  ),
  Article(
    id: 'cycle-irregular',
    title: "Pourquoi le cycle change d'un mois à l'autre",
    category: ArticleCategory.cycle,
    summary:
        "Des règles en retard ou en avance, c'est fréquent. Voici quelques raisons du quotidien qui peuvent décaler votre cycle, et les signes qui méritent d'être vérifiés.",
    emoji: 'irregular',
    sections: [
      ArticleSection(
        paragraphs: [
          "Votre cycle réagit à ce qui se passe dans votre vie et dans votre corps. Des règles qui arrivent de temps en temps quelques jours plus tôt ou plus tard ne sont en général pas inquiétantes.",
        ],
      ),
      ArticleSection(
        heading: 'Raisons fréquentes',
        bullets: [
          "Le stress, un voyage ou un changement de rythme, qui peuvent retarder l'ovulation.",
          "De grands changements de poids, d'alimentation ou d'activité physique.",
          "Une maladie, même un gros rhume.",
          "Le début, l'arrêt ou le changement d'une contraception hormonale.",
          "L'allaitement.",
          "Les années qui suivent l'arrivée des règles, et celles qui précèdent la ménopause (périménopause).",
          "Une grossesse. Si vous avez eu un rapport sexuel et que vos règles sont en retard, un test de grossesse est une bonne première étape.",
        ],
      ),
      ArticleSection(
        heading: "Quand cela peut être autre chose",
        paragraphs: [
          "Certaines affections peuvent rendre les cycles irréguliers, comme le syndrome des ovaires polykystiques (SOPK) ou des problèmes de thyroïde. Seul un médecin peut les rechercher. Les dates que vous avez notées sont utiles à apporter.",
        ],
      ),
      ArticleSection(
        heading: 'Ce que le suivi peut montrer',
        paragraphs: [
          "Un seul mois inhabituel en dit peu. Plusieurs mois de notes montrent si votre cycle se décale un peu ou change beaucoup. Quand vos cycles varient, les prévisions de Petaly deviennent aussi des estimations avec une fourchette plus large.",
        ],
      ),
      ArticleSection(
        heading: 'Une bonne habitude',
        paragraphs: [
          "Notez chaque début de règles, même en avance ou en retard. Avec le temps, Petaly peut vous montrer la fourchette dans laquelle vos cycles se situent habituellement.",
        ],
      ),
    ],
    doctorNote:
        "Consultez un médecin si vos règles s'arrêtent pendant 3 mois ou plus alors que vous n'êtes pas enceinte, si la durée de vos cycles varie beaucoup d'un mois à l'autre, si vous saignez entre les règles ou après un rapport sexuel, ou si vous remarquez aussi une pilosité plus importante, de l'acné ou un changement de poids inexpliqué.",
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
    title: 'Douleurs de règles : pourquoi elles arrivent',
    category: ArticleCategory.periods,
    summary:
        "Les crampes sont fréquentes, mais elles ne devraient pas vous empêcher de vivre. Ce qui les provoque, ce qui soulage beaucoup de personnes, et quand consulter.",
    emoji: 'cramps',
    sections: [
      ArticleSection(
        paragraphs: [
          "Les douleurs de règles sont l'une des raisons les plus courantes de chercher des conseils. Elles commencent souvent juste avant ou au début des saignements et sont en général plus fortes le premier ou les deux premiers jours.",
        ],
      ),
      ArticleSection(
        heading: 'Pourquoi elles arrivent',
        paragraphs: [
          "Pendant les règles, l'utérus se contracte pour aider à éliminer sa muqueuse. Des substances appelées prostaglandines provoquent ces contractions. Des taux plus élevés peuvent entraîner des crampes plus fortes, ressenties dans le bas-ventre, le dos ou les cuisses.",
        ],
      ),
      ArticleSection(
        heading: 'Ce qui soulage beaucoup de personnes',
        bullets: [
          "La chaleur sur le ventre ou le dos, comme une bouillotte ou un bain chaud.",
          "Un peu de mouvement en douceur : marche, étirements ou yoga.",
          "Le repos, et un léger massage du bas-ventre.",
          "Les antidouleurs sans ordonnance. Un pharmacien peut vous dire lequel vous convient et comment le prendre en toute sécurité.",
        ],
      ),
      ArticleSection(
        heading: "Une douleur qui n'est pas habituelle",
        paragraphs: [
          "Parfois, des règles douloureuses sont liées à des affections comme l'endométriose ou des fibromes. Les signes peuvent être une douleur qui s'aggrave avec le temps, une douleur qui dure au-delà des règles, ou une douleur pendant les rapports sexuels. Mieux vaut en parler à un médecin que de serrer les dents.",
        ],
      ),
      ArticleSection(
        heading: 'Suivez votre douleur',
        paragraphs: [
          "Noter vos crampes et leur intensité vous aide à voir si la douleur reste la même, diminue ou s'aggrave au fil des mois. C'est une information utile à partager avec un médecin.",
        ],
      ),
    ],
    doctorNote:
        "Consultez un médecin si la douleur vous empêche d'aller en cours, au travail ou de faire vos activités, si les antidouleurs ne soulagent pas, si la douleur est nouvelle ou s'aggrave, ou si vous avez aussi des douleurs pendant les rapports, de la fièvre ou des pertes inhabituelles.",
    sources: [
      ArticleSource(_nhs, 'Period pain'),
      ArticleSource(_acog, 'Dysmenorrhea: Painful Periods'),
      ArticleSource(_mayo, 'Menstrual cramps'),
    ],
    related: ['period-heavy', 'move-cycle', 'period-pms'],
  ),
  Article(
    id: 'period-heavy',
    title: "Des règles abondantes : à partir de quand ?",
    category: ArticleCategory.periods,
    summary:
        "Les règles abondantes sont fréquentes et souvent faciles à prendre en charge. Quelques signes simples vous aident à savoir si votre flux est plus fort que la normale.",
    emoji: 'drop',
    sections: [
      ArticleSection(
        paragraphs: [
          "Difficile de savoir à quoi ressemblent des règles abondantes quand on n'a jamais connu que les siennes. Les saignements menstruels abondants sont fréquents, et il vaut la peine d'en connaître les signes, car ils peuvent vous laisser fatiguée et en manque de fer.",
        ],
      ),
      ArticleSection(
        heading: 'Signes que votre flux est peut-être abondant',
        bullets: [
          "Une serviette ou un tampon traversé toutes les heures, plusieurs heures de suite.",
          "Devoir utiliser deux protections à la fois, ou se changer pendant la nuit.",
          "Des caillots de la taille d'une pièce de monnaie ou plus gros.",
          "Des règles qui durent plus de 7 jours.",
          "Organiser vos journées autour de vos règles, ou tacher vos vêtements.",
          "Une grande fatigue ou un essoufflement pendant les règles.",
        ],
      ),
      ArticleSection(
        heading: 'Causes possibles',
        paragraphs: [
          "Parfois, il n'y a pas de cause claire. D'autres fois, des règles abondantes sont liées à des fibromes, des polypes, une endométriose, un trouble de la coagulation, des problèmes de thyroïde ou certains types de contraception. Un médecin peut chercher la cause et vous présenter les options.",
        ],
      ),
      ArticleSection(
        heading: 'Noter aide',
        paragraphs: [
          "Noter l'abondance de votre flux chaque jour donne une image plus claire que la mémoire. Cela peut vous aider à expliquer ce qui se passe lors d'un rendez-vous.",
        ],
      ),
      ArticleSection(
        heading: "Vous n'êtes pas obligée de le supporter",
        paragraphs: [
          "Beaucoup pensent que les règles abondantes sont simplement à accepter. Ce n'est pas le cas. Il existe plusieurs façons de les gérer, et un médecin peut vous aider à trouver celle qui vous convient.",
        ],
      ),
    ],
    doctorNote:
        "Consultez un médecin si des règles abondantes perturbent votre quotidien ou si vous remarquez l'un des signes ci-dessus. Demandez une aide urgente si vous traversez plus d'une serviette ou d'un tampon par heure pendant plus de 2 heures, ou si vous vous sentez sur le point de vous évanouir ou prise de vertiges.",
    sources: [
      ArticleSource(_nhs, 'Heavy periods'),
      ArticleSource(_acog, 'Heavy Menstrual Bleeding'),
      ArticleSource(_cdc, 'Heavy Menstrual Bleeding'),
    ],
    related: ['iron-periods', 'period-products', 'cycle-normal'],
  ),
  Article(
    id: 'period-pms',
    title: 'Le SPM : les jours avant les règles',
    category: ArticleCategory.periods,
    summary:
        "Ballonnements, seins douloureux, moral en baisse ou fringales la semaine avant les règles : c'est fréquent. Voici ce qui se cache derrière.",
    emoji: 'worried',
    sections: [
      ArticleSection(
        paragraphs: [
          "Le syndrome prémenstruel (SPM) désigne des symptômes physiques et émotionnels qui apparaissent une ou deux semaines avant les règles et s'atténuent une fois les saignements commencés. La plupart des personnes qui ont leurs règles en remarquent au moins quelques-uns.",
        ],
      ),
      ArticleSection(
        heading: 'Symptômes fréquents',
        bullets: [
          "Ballonnements, seins sensibles, maux de tête ou boutons.",
          "Fatigue ou difficultés à dormir.",
          "Envies de manger.",
          "Irritabilité, anxiété, tristesse ou sautes d'humeur.",
        ],
      ),
      ArticleSection(
        heading: 'Pourquoi il apparaît',
        paragraphs: [
          "Le SPM est lié à la montée et à la baisse des hormones après l'ovulation. On ne sait pas encore bien pourquoi certaines personnes le ressentent fortement et d'autres presque pas.",
        ],
      ),
      ArticleSection(
        heading: 'Ce qui peut aider',
        bullets: [
          "Bouger régulièrement, même de courtes marches.",
          "Des repas réguliers, et moins de sel, de caféine et d'alcool les jours avant les règles.",
          "Assez de sommeil, et du temps pour décompresser.",
          "Noter vos symptômes pendant 2 ou 3 cycles pour voir votre schéma.",
        ],
      ),
      ArticleSection(
        heading: "Quand c'est plus qu'un SPM",
        paragraphs: [
          "Chez certaines personnes, les symptômes sont assez forts pour affecter le travail, les relations ou l'image de soi. Il peut s'agir d'un trouble dysphorique prémenstruel (TDPM). C'est une affection réelle, et il existe de l'aide.",
        ],
      ),
      ArticleSection(
        heading: 'Vos notes comme repère',
        paragraphs: [
          "Quand vous savez quels jours sont souvent plus difficiles, vous pouvez vous organiser : vous coucher plus tôt, alléger votre charge de travail ou prévoir un week-end plus calme.",
        ],
      ),
    ],
    doctorNote:
        "Consultez un médecin si les symptômes rendent le quotidien difficile ou ne s'atténuent pas après le début des règles. Si vous avez un jour des pensées de vous faire du mal, contactez immédiatement les services d'urgence ou une ligne d'écoute.",
    sources: [
      ArticleSource(_nhs, 'PMS (premenstrual syndrome)'),
      ArticleSource(_acog, 'Premenstrual Syndrome (PMS)'),
      ArticleSource(_owh, 'Premenstrual syndrome (PMS)'),
    ],
    related: ['mood-cycle', 'bloating', 'period-cramps'],
  ),
  Article(
    id: 'period-products',
    title: 'Serviettes, tampons, cups et culottes menstruelles',
    category: ArticleCategory.periods,
    summary:
        "Il n'y a pas un seul bon choix. Un petit guide des principales protections et de la façon de les utiliser en toute sécurité.",
    emoji: 'hibiscus',
    sections: [
      ArticleSection(
        paragraphs: [
          "La meilleure protection est celle qui vous paraît confortable et qui s'adapte à votre journée. Beaucoup de personnes en utilisent plusieurs, par exemple une cup la journée et une culotte menstruelle la nuit.",
        ],
      ),
      ArticleSection(
        heading: 'Les principales options',
        bullets: [
          "Les serviettes se collent dans la culotte. Changez-les toutes les quelques heures, ou plus tôt quand elles sont pleines.",
          "Les tampons se placent dans le vagin. Utilisez l'absorption la plus faible dont vous avez besoin, et changez-les toutes les 4 à 8 heures.",
          "Les cups et disques menstruels recueillent le sang au lieu de l'absorber. Videz-les et lavez-les selon les instructions du fabricant.",
          "La culotte menstruelle a une couche absorbante et se lave après usage. Elle convient aux jours légers ou en complément.",
        ],
      ),
      ArticleSection(
        heading: 'Un mot sur le syndrome du choc toxique',
        paragraphs: [
          "Le syndrome du choc toxique (SCT) est une infection rare mais grave, associée aux tampons et aux autres protections portées à l'intérieur du corps. Changer régulièrement de protection et utiliser l'absorption la plus faible nécessaire réduit le risque.",
        ],
      ),
      ArticleSection(
        heading: 'Une habitude utile',
        paragraphs: [
          "La fréquence à laquelle vous changez de protection est aussi un moyen simple d'évaluer votre flux. Si vous devez en changer bien plus souvent qu'avant, cela vaut la peine de le noter dans votre journal.",
        ],
      ),
      ArticleSection(
        heading: 'Confort et budget',
        paragraphs: [
          "Les protections réutilisables comme les cups et les culottes menstruelles coûtent plus cher au départ, mais peuvent faire économiser de l'argent et des déchets avec le temps. Essayez ce qui convient à votre corps, à votre budget et à votre quotidien. Vous pouvez changer d'avis à tout moment.",
        ],
      ),
    ],
    doctorNote:
        "Demandez une aide médicale urgente si vous vous sentez soudain très mal en portant un tampon ou une cup, avec une forte fièvre, une éruption qui ressemble à un coup de soleil, des vomissements, une diarrhée ou des vertiges. Retirez la protection immédiatement.",
    sources: [
      ArticleSource(_fda, 'The Facts on Tampons—and How to Use Them Safely'),
      ArticleSource(_nhs, 'Toxic shock syndrome'),
    ],
    related: ['period-heavy', 'period-cramps', 'cycle-normal'],
  ),
  // ------------------------------------------------------------- symptoms
  Article(
    id: 'bloating',
    title: 'Ballonnements autour des règles',
    category: ArticleCategory.symptoms,
    summary:
        "Cette sensation de ventre tendu et gonflé va et vient souvent avec le cycle. Pourquoi elle apparaît, et quelques façons douces de la soulager.",
    emoji: 'bloating',
    sections: [
      ArticleSection(
        paragraphs: [
          "Beaucoup de personnes se sentent ballonnées les jours qui précèdent les règles et pendant celles-ci. Votre ventre peut sembler plein, tendu ou gonflé, et votre jean peut tomber différemment pendant quelques jours.",
        ],
      ),
      ArticleSection(
        heading: 'Pourquoi cela arrive',
        paragraphs: [
          "Les changements hormonaux de la seconde moitié du cycle peuvent amener le corps à retenir plus d'eau. Ils peuvent aussi ralentir un peu la digestion, ce qui peut ajouter des gaz et une sensation de lourdeur.",
        ],
      ),
      ArticleSection(
        heading: 'Des gestes doux à essayer',
        bullets: [
          "Prendre des repas plus petits et plus fréquents, et manger lentement.",
          "Limiter les aliments très salés, qui peuvent accentuer la rétention d'eau.",
          "Boire de l'eau tout au long de la journée.",
          "Bouger un peu. Une marche après le repas peut aider.",
          "Observer si les boissons gazeuses ou certains aliments aggravent les choses.",
        ],
      ),
      ArticleSection(
        heading: 'Servez-vous de votre journal',
        paragraphs: [
          "Si les ballonnements apparaissent au même moment à chaque cycle et disparaissent après le début des règles, ils sont probablement liés à vos hormones. Des ballonnements présents presque tous les jours, quel que soit le jour du cycle, c'est différent et cela mérite d'être vérifié.",
        ],
      ),
      ArticleSection(
        heading: 'En général, cela passe',
        paragraphs: [
          "Les ballonnements liés au cycle s'atténuent souvent un ou deux jours après le début des saignements. Des vêtements confortables et un peu de patience peuvent rendre ces jours plus faciles.",
        ],
      ),
    ],
    doctorNote:
        "Consultez un médecin si vous vous sentez ballonnée presque tous les jours pendant 3 semaines ou plus, ou si les ballonnements s'accompagnent d'une perte de poids inexpliquée, de sang dans les selles, de douleurs au ventre qui persistent ou d'une sensation de satiété très rapide.",
    sources: [
      ArticleSource(_nhs, 'Bloating'),
      ArticleSource(_nhs, 'PMS (premenstrual syndrome)'),
    ],
    related: ['period-pms', 'move-cycle', 'headaches'],
  ),
  Article(
    id: 'headaches',
    title: 'Maux de tête et cycle',
    category: ArticleCategory.symptoms,
    summary:
        "Certains maux de tête suivent un rythme mensuel. Le rôle des hormones, et comment un simple carnet peut vous aider, vous et votre médecin.",
    emoji: 'headache',
    sections: [
      ArticleSection(
        paragraphs: [
          "Si vos maux de tête semblent arriver autour de vos règles, vous ne l'imaginez pas. Chez certaines personnes, les crises de migraine sont liées au cycle menstruel.",
        ],
      ),
      ArticleSection(
        heading: 'Le lien avec les hormones',
        paragraphs: [
          "Les œstrogènes chutent juste avant le début des règles. Chez les personnes qui y sont sensibles, cette baisse peut déclencher un mal de tête ou une crise de migraine, souvent entre 2 jours avant et 3 jours après le début des saignements.",
        ],
      ),
      ArticleSection(
        heading: 'Tenez un carnet de maux de tête',
        paragraphs: [
          "Notez les jours où vous avez mal à la tête, en même temps que vos règles. Après 2 ou 3 cycles, un schéma peut apparaître. Ce relevé est très utile si vous en parlez à un médecin.",
        ],
      ),
      ArticleSection(
        heading: 'Des habitudes qui peuvent aider',
        bullets: [
          "Des repas réguliers et assez d'eau.",
          "Des horaires de sommeil réguliers, même le week-end.",
          "Repérer d'autres déclencheurs, comme les repas sautés ou le stress.",
        ],
      ),
      ArticleSection(
        heading: 'Migraine et contraception',
        paragraphs: [
          "Si vous avez des migraines avec aura (par exemple des éclairs lumineux ou des lignes en zigzag avant le mal de tête), dites-le à la personne qui vous prescrit votre contraception, car cela peut changer les méthodes qui vous conviennent.",
        ],
      ),
      ArticleSection(
        heading: 'Reposez-vous quand vous en avez besoin',
        paragraphs: [
          "Pendant une crise, beaucoup de personnes trouvent qu'une pièce sombre et calme aide. Si les maux de tête perturbent souvent votre travail ou vos études, c'est une bonne raison de demander de l'aide, pas quelque chose à endurer.",
        ],
      ),
    ],
    doctorNote:
        "Consultez un médecin si vos maux de tête sont fréquents, intenses ou changent. Appelez les urgences en cas de mal de tête soudain et très intense, ou de mal de tête avec raideur de la nuque et fièvre, confusion, faiblesse, difficulté à parler ou perte de la vue.",
    sources: [
      ArticleSource(_nhs, 'Migraine'),
      ArticleSource(_nhs, 'Headaches'),
    ],
    related: ['sleep-cycle', 'period-pms', 'stress-cycle'],
  ),
  Article(
    id: 'discharge',
    title: 'Les pertes vaginales au fil du mois',
    category: ArticleCategory.symptoms,
    summary:
        "Les pertes sont normales et changent au cours du cycle. Ce qui est habituel, et quels changements méritent d'être vérifiés.",
    emoji: 'sparkles',
    sections: [
      ArticleSection(
        paragraphs: [
          "Les pertes sont un liquide produit par le col de l'utérus et le vagin. Elles gardent le vagin propre et humide et aident à le protéger des infections. Leur quantité et leur texture changent avec vos hormones.",
        ],
      ),
      ArticleSection(
        heading: 'Un schéma habituel',
        bullets: [
          "Juste après les règles : peu ou pas de pertes, ou légèrement collantes.",
          "Avant l'ovulation : plus crémeuses, puis plus humides.",
          "Autour de l'ovulation : claires, glissantes et élastiques, un peu comme du blanc d'œuf cru.",
          "Après l'ovulation : plus épaisses et moins abondantes.",
        ],
      ),
      ArticleSection(
        heading: 'Prendre soin de la zone intime',
        paragraphs: [
          "Le vagin se nettoie tout seul. Laver l'extérieur à l'eau ou avec un savon doux sans parfum suffit. Les douches vaginales et les produits parfumés peuvent perturber son équilibre naturel.",
        ],
      ),
      ArticleSection(
        heading: 'Les changements à remarquer',
        paragraphs: [
          "Un changement nouveau pour vous mérite votre attention : une forte odeur de poisson, une couleur verte, jaune ou grise, une texture blanche et épaisse comme du fromage blanc caillé, ou des démangeaisons et une irritation.",
        ],
      ),
      ArticleSection(
        heading: 'Les pertes et vos jours fertiles',
        paragraphs: [
          "Les pertes claires et élastiques autour de l'ovulation aident les spermatozoïdes à se déplacer. Certaines personnes s'en servent comme l'un des signes de leur fenêtre fertile. C'est une estimation, comme tout autre signe, et pas un moyen fiable d'éviter une grossesse à lui seul.",
        ],
        bullets: [
          "De légers saignements isolés (spotting) peuvent arriver, mais notez-les pour voir s'ils reviennent.",
        ],
      ),
    ],
    doctorNote:
        "Consultez un médecin ou un centre de santé sexuelle si vos pertes changent de couleur, d'odeur ou de texture, ou s'accompagnent de démangeaisons, de brûlures, de douleurs en urinant, de douleurs pelviennes ou de saignements entre les règles ou après un rapport sexuel.",
    sources: [
      ArticleSource(_nhs, 'Vaginal discharge'),
      ArticleSource(_owh, 'Vaginal yeast infections'),
    ],
    related: ['fertile-window', 'cycle-phases', 'ovulation-tests'],
  ),
  Article(
    id: 'sleep-cycle',
    title: 'Le sommeil au fil du cycle',
    category: ArticleCategory.symptoms,
    summary:
        "Les nuits agitées avant les règles sont fréquentes. Comment les hormones influencent votre sommeil, et de petites habitudes qui l'aident.",
    emoji: 'moon',
    sections: [
      ArticleSection(
        paragraphs: [
          "Certaines personnes dorment bien tout le mois. D'autres remarquent un sommeil plus léger et plus haché les jours avant les règles, ou se sentent particulièrement somnolentes pendant celles-ci.",
        ],
      ),
      ArticleSection(
        heading: 'Ce qui change',
        paragraphs: [
          "Après l'ovulation, la progestérone augmente et la température du corps monte légèrement. Un corps plus chaud peut avoir plus de mal à s'endormir et à rester endormi. Les crampes, les maux de tête et le moral en baisse avant les règles peuvent aussi gêner le repos.",
        ],
      ),
      ArticleSection(
        heading: 'Des habitudes qui aident à dormir',
        bullets: [
          "Vous coucher et vous lever à peu près à la même heure chaque jour.",
          "Garder votre chambre fraîche, sombre et calme.",
          "Réduire la caféine l'après-midi et le soir.",
          "Ranger les écrans un peu avant de dormir.",
          "Les nuits de flux abondant, utiliser une protection en laquelle vous avez confiance pour ne pas vous inquiéter des fuites.",
        ],
      ),
      ArticleSection(
        heading: 'Repérez votre schéma',
        paragraphs: [
          "Noter votre sommeil et votre énergie pendant quelques cycles peut montrer si les mauvaises nuits se regroupent avant les règles. Le savoir peut aider à prévoir une semaine plus douce.",
        ],
      ),
      ArticleSection(
        heading: 'Le repos compte aussi',
        paragraphs: [
          "Si vos nuits sont courtes, une soirée plus calme et un court repos dans la journée peuvent vous aider à tenir. Soyez indulgente avec vous-même les jours de faible énergie.",
        ],
      ),
    ],
    doctorNote:
        "Consultez un médecin si votre mauvais sommeil dure plusieurs semaines et pèse sur vos journées, si vous ronflez fort ou arrêtez de respirer pendant le sommeil, ou si un moral en baisse vous empêche de dormir.",
    sources: [
      ArticleSource(_nhs, 'Insomnia'),
      ArticleSource(_owh, 'Premenstrual syndrome (PMS)'),
    ],
    related: ['mood-cycle', 'headaches', 'stress-cycle'],
  ),

  // ------------------------------------------------------------ fertility
  Article(
    id: 'fertile-window',
    title: 'Votre fenêtre fertile, expliquée',
    category: ArticleCategory.fertility,
    summary:
        "Une grossesse n'est possible que certains jours du cycle. Comment fonctionne la fenêtre fertile, et pourquoi les dates d'une appli sont des estimations.",
    emoji: 'seedling',
    sections: [
      ArticleSection(
        paragraphs: [
          "La fenêtre fertile est la période de chaque cycle pendant laquelle un rapport sexuel peut mener à une grossesse. Elle dure environ 6 jours : les 5 jours avant l'ovulation et le jour de l'ovulation lui-même.",
        ],
      ),
      ArticleSection(
        heading: 'Pourquoi ces jours-là',
        paragraphs: [
          "Les spermatozoïdes peuvent vivre jusqu'à environ 5 jours dans le corps. Un ovule vit environ 12 à 24 heures après sa libération. Une grossesse est donc plus probable quand des spermatozoïdes sont déjà là au moment où l'ovule arrive.",
        ],
      ),
      ArticleSection(
        heading: "Repérer l'ovulation",
        paragraphs: [
          "L'ovulation a lieu en général environ 12 à 16 jours avant les règles suivantes, pas toujours le jour 14. Les signes peuvent être des pertes claires et élastiques, un test d'ovulation positif, ou une petite hausse durable de la température du corps après l'ovulation.",
        ],
      ),
      ArticleSection(
        heading: 'Des estimations, pas des garanties',
        paragraphs: [
          "Petaly estime votre fenêtre fertile à partir des dates de règles que vous notez. L'ovulation peut se décaler d'un cycle à l'autre, donc l'estimation peut être fausse, surtout quand les cycles sont irréguliers. Ce n'est pas une méthode de contraception.",
        ],
      ),
      ArticleSection(
        heading: 'Les signes à observer',
        paragraphs: [
          "Combiner plusieurs signes peut rendre votre estimation plus utile. Certaines personnes suivent ensemble leurs pertes, des tests d'ovulation et leurs dates de règles. Chaque signe seul a ses limites : regardez le schéma sur quelques cycles.",
        ],
      ),
    ],
    doctorNote:
        "Si vous voulez éviter une grossesse, parlez de contraception à un médecin, une infirmière ou un pharmacien. Si vous essayez d'avoir un bébé et que vos cycles sont très irréguliers, demandez conseil à un médecin sans attendre.",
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
    title: "Comment fonctionnent les tests d'ovulation",
    category: ArticleCategory.fertility,
    summary:
        "Les tests d'ovulation à faire chez soi détectent un pic hormonal avant l'ovulation. Quand commencer et comment lire les résultats.",
    emoji: 'eyes',
    sections: [
      ArticleSection(
        paragraphs: [
          "Les tests d'ovulation, aussi appelés tests de LH, recherchent l'hormone lutéinisante (LH) dans l'urine. La LH augmente fortement 1 à 2 jours avant qu'un ovaire libère un ovule.",
        ],
      ),
      ArticleSection(
        heading: 'Quand faire le test',
        bullets: [
          "Commencez quelques jours avant la date prévue de votre ovulation. Avec un cycle de 28 jours, c'est souvent vers le jour 10 ou 11.",
          "Faites le test à peu près à la même heure chaque jour, et suivez les instructions du kit sur le moment et les boissons.",
          "Continuez jusqu'à obtenir un résultat positif.",
        ],
      ),
      ArticleSection(
        heading: 'Lire le résultat',
        paragraphs: [
          "Un résultat positif signifie que le pic de LH a commencé, et que l'ovulation est probable dans la journée qui suit environ. Le jour du test positif et le lendemain sont les plus fertiles.",
        ],
      ),
      ArticleSection(
        heading: 'Les limites à connaître',
        paragraphs: [
          "Un test positif ne prouve pas qu'un ovule a été libéré. Certaines affections, comme le SOPK, peuvent donner des résultats positifs plusieurs jours. Certains médicaments peuvent aussi fausser les résultats : lisez la notice. Vous pouvez noter vos tests dans Petaly pour les voir à côté de votre cycle.",
        ],
      ),
      ArticleSection(
        heading: 'Conseils pour des résultats plus clairs',
        paragraphs: [
          "Lisez le résultat dans le délai indiqué sur la notice, car les lignes peuvent changer ensuite. Si vos cycles varient beaucoup, vous devrez peut-être commencer plus tôt et utiliser plus de tests.",
        ],
      ),
    ],
    doctorNote:
        "Parlez-en à un médecin si vous n'obtenez jamais de résultat positif sur plusieurs cycles, si vos règles sont très irrégulières, ou si vous essayez d'être enceinte depuis un an (ou 6 mois si vous avez 35 ans ou plus).",
    sources: [
      ArticleSource(_mayo, 'Ovulation signs: When is conception most likely?'),
      ArticleSource(_nhs, 'Trying to get pregnant'),
    ],
    related: ['fertile-window', 'ttc-first-steps', 'cycle-irregular'],
  ),
  Article(
    id: 'ttc-first-steps',
    title: 'Essayer de concevoir : les premières étapes',
    category: ArticleCategory.fertility,
    summary:
        "Vous pensez à un bébé ? Quelques étapes simples, avant et pendant les essais, peuvent favoriser un bon départ.",
    emoji: 'heart',
    sections: [
      ArticleSection(
        paragraphs: [
          "Tomber enceinte peut prendre du temps, même quand tout fonctionne bien. La plupart des couples qui ont des rapports réguliers sans contraception conçoivent en moins d'un an.",
        ],
      ),
      ArticleSection(
        heading: 'Avant de commencer',
        bullets: [
          "Prenez chaque jour un complément d'acide folique (400 microgrammes, c'est le conseil habituel) dès avant les essais et jusqu'à 12 semaines de grossesse. Il aide à prévenir certaines malformations du cerveau et de la colonne vertébrale.",
          "Vérifiez avec un médecin ou un pharmacien les médicaments que vous prenez.",
          "Arrêtez de fumer et supprimez l'alcool si vous le pouvez.",
          "Demandez si vos vaccins et vos bilans de santé sont à jour.",
        ],
      ),
      ArticleSection(
        heading: 'Pendant les essais',
        paragraphs: [
          "Avoir des rapports tous les 2 à 3 jours tout au long du cycle permet que des spermatozoïdes soient probablement présents pendant la fenêtre fertile. Pas besoin de viser le moment parfait. Noter vos règles vous aide à connaître la durée habituelle de votre cycle.",
        ],
      ),
      ArticleSection(
        heading: "Prenez soin l'un de l'autre",
        paragraphs: [
          "Essayer d'avoir un bébé peut être chargé en émotions. Vous avez le droit de faire des pauses dans le suivi si cela devient une pression.",
        ],
      ),
      ArticleSection(
        heading: 'Une bonne hygiène de vie pour les deux partenaires',
        paragraphs: [
          "Bien manger, rester active, garder un poids sain et limiter l'alcool peuvent soutenir la fertilité de chaque personne concernée, pas seulement de celle qui porterait la grossesse.",
        ],
      ),
    ],
    doctorNote:
        "Consultez un médecin si vous essayez depuis 12 mois (ou 6 mois si vous avez 35 ans ou plus), ou plus tôt si vos règles sont irrégulières ou absentes, ou si vous avez une affection connue qui peut influencer la fertilité.",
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
    title: 'Premiers signes de grossesse et quand faire un test',
    category: ArticleCategory.pregnancy,
    summary:
        "Un retard de règles est le signe le plus connu, mais pas le seul. Quand un test à domicile donne la réponse la plus fiable.",
    emoji: 'hourglass',
    sections: [
      ArticleSection(
        paragraphs: [
          "Le début d'une grossesse peut beaucoup ressembler aux jours qui précèdent les règles, ce qui rend la distinction difficile avec les seuls symptômes.",
        ],
      ),
      ArticleSection(
        heading: 'Premiers signes possibles',
        bullets: [
          "Un retard de règles.",
          "Des nausées, avec ou sans vomissements.",
          "Des seins douloureux ou sensibles.",
          "Une grande fatigue.",
          "Un besoin d'uriner plus souvent.",
          "De légers saignements vers la date prévue des règles.",
        ],
      ),
      ArticleSection(
        heading: 'Quand faire un test',
        paragraphs: [
          "Les tests de grossesse à domicile détectent une hormone appelée hCG dans l'urine. La plupart sont les plus fiables à partir du premier jour de retard des règles. Faire le test plus tôt peut donner un résultat négatif même si vous êtes enceinte. Si vos règles n'arrivent toujours pas, refaites un test quelques jours plus tard.",
        ],
      ),
      ArticleSection(
        heading: 'Les étapes suivantes',
        paragraphs: [
          "Si le test est positif, contactez un médecin, une sage-femme ou un centre de santé pour commencer le suivi de grossesse. Si vous ne savez pas trop ce que vous ressentez face au résultat, ils peuvent aussi parler avec vous de vos options.",
        ],
      ),
      ArticleSection(
        heading: 'Si le résultat est négatif',
        paragraphs: [
          "Un test négatif sans règles peut quand même correspondre à un tout début de grossesse, ou votre cycle est peut-être simplement en retard. Refaites un test dans quelques jours, et parlez-en à un médecin si vos règles n'arrivent pas.",
        ],
      ),
    ],
    doctorNote:
        "Demandez une aide médicale urgente si vous pourriez être enceinte et que vous avez des saignements avec une forte douleur d'un côté du ventre, une douleur au bout de l'épaule, ou une sensation de malaise. Ce peuvent être des signes de grossesse extra-utérine.",
    sources: [
      ArticleSource(_nhs, 'Signs and symptoms of pregnancy'),
      ArticleSource(_nhs, 'Doing a pregnancy test'),
      ArticleSource(_nhs, 'Ectopic pregnancy'),
    ],
    related: ['pregnancy-first-weeks', 'ttc-first-steps', 'cycle-irregular'],
  ),
  Article(
    id: 'pregnancy-first-weeks',
    title: 'Les premières semaines après un test positif',
    category: ArticleCategory.pregnancy,
    summary:
        "Une liste sereine pour les premières semaines : qui contacter, quoi commencer et quoi éviter.",
    emoji: 'baby',
    sections: [
      ArticleSection(
        paragraphs: [
          "Un test positif peut apporter de la joie, de l'inquiétude, ou les deux. Pas besoin de tout régler d'un coup. Ces étapes couvrent l'essentiel.",
        ],
      ),
      ArticleSection(
        heading: 'Prenez votre premier rendez-vous',
        paragraphs: [
          "Contactez un médecin, une sage-femme ou un centre de santé pour commencer le suivi de grossesse. Les premiers examens aident à repérer ce qui demande de l'attention et vous offrent un lieu pour poser vos questions.",
        ],
      ),
      ArticleSection(
        heading: "L'essentiel au quotidien",
        bullets: [
          "Continuez l'acide folique jusqu'à au moins 12 semaines.",
          "Évitez l'alcool et le tabac. On ne connaît aucune quantité d'alcool sans risque pendant la grossesse.",
          "Vérifiez tous les médicaments et compléments avec un médecin ou un pharmacien.",
          "Renseignez-vous sur les aliments à éviter, comme certains fromages au lait cru et la viande pas assez cuite.",
          "Limitez la caféine.",
        ],
      ),
      ArticleSection(
        heading: "Ce que l'on ressent souvent au début",
        paragraphs: [
          "La fatigue, les nausées et les seins sensibles sont fréquents les premières semaines. Des repas petits et fréquents et du repos peuvent aider. Votre équipe de suivi peut proposer d'autres solutions si les nausées sont difficiles à gérer.",
        ],
      ),
      ArticleSection(
        heading: 'Prenez aussi soin de votre moral',
        paragraphs: [
          "Une grande nouvelle peut faire naître des sentiments mêlés. C'est normal de se sentir enthousiaste un jour et inquiète le lendemain. Parlez à des personnes de confiance, et dites à votre équipe de suivi si l'inquiétude ou le moral en baisse persistent.",
        ],
        bullets: [
          "Notez vos questions avant les rendez-vous pour ne pas les oublier.",
        ],
      ),
    ],
    doctorNote:
        "Contactez en urgence un médecin ou une sage-femme si vous avez des saignements, des crampes ou une forte douleur, si vous ne gardez ni nourriture ni boisson, ou si vous avez une forte fièvre.",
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
    title: "Pourquoi votre humeur change avec votre cycle",
    category: ArticleCategory.mind,
    summary:
        "Se sentir pleine d'entrain une semaine et à plat la suivante, c'est fréquent. Le rôle possible des hormones, et des façons d'être bienveillante avec vous-même.",
    emoji: 'thinking',
    sections: [
      ArticleSection(
        paragraphs: [
          "L'humeur dépend de beaucoup de choses : le sommeil, le stress, les relations, la santé, et plus encore. Votre cycle en fait partie. Beaucoup de personnes remarquent des schémas dès qu'elles commencent à noter ce qu'elles ressentent.",
        ],
      ),
      ArticleSection(
        heading: 'Un schéma fréquent',
        paragraphs: [
          "Certaines personnes se sentent plus énergiques et sociables quand les œstrogènes montent avant l'ovulation. Les jours avant les règles, quand les hormones baissent, elles peuvent se sentir plus irritables, avoir la larme facile ou être plus anxieuses. Tout le monde n'a pas ce schéma, et c'est normal aussi.",
        ],
      ),
      ArticleSection(
        heading: 'Des façons de vous soutenir',
        bullets: [
          "Prévoir des journées plus légères quand vous vous attendez à un coup de moins bien, si c'est possible.",
          "Bouger d'une façon qui vous fait plaisir.",
          "Garder des repas et un sommeil réguliers.",
          "Parler de ce que vous ressentez à une personne de confiance.",
          "Noter votre humeur, pour voir si elle suit votre cycle.",
        ],
      ),
      ArticleSection(
        heading: "Ce n'est pas « juste les hormones »",
        paragraphs: [
          "Vos émotions sont réelles, quelle que soit leur cause. Si un moral en baisse dure la plus grande partie du mois, il n'est peut-être pas lié à votre cycle, et il mérite qu'on s'en occupe pour lui-même.",
        ],
      ),
      ArticleSection(
        heading: 'Parlez-en',
        paragraphs: [
          "Parler de votre schéma à vos proches peut les aider à mieux vous comprendre, et rendre les jours plus difficiles moins solitaires.",
        ],
      ),
    ],
    doctorNote:
        "Consultez un médecin si un moral en baisse ou de l'anxiété durent plus de 2 semaines, s'ils rendent le quotidien difficile, ou si les sautes d'humeur avant les règles sont intenses. Si vous avez des pensées de vous faire du mal, contactez immédiatement les services d'urgence ou une ligne d'écoute.",
    sources: [
      ArticleSource(_nhs, 'PMS (premenstrual syndrome)'),
      ArticleSource(_owh, 'Premenstrual syndrome (PMS)'),
    ],
    related: ['stress-cycle', 'period-pms', 'sleep-cycle'],
  ),
  Article(
    id: 'stress-cycle',
    title: 'Le stress et votre cycle',
    category: ArticleCategory.mind,
    summary:
        "Un mois stressant peut décaler vos règles. Le lien entre stress et cycle, et de petites façons d'alléger la charge.",
    emoji: 'lotus',
    sections: [
      ArticleSection(
        paragraphs: [
          "Des examens, un déménagement, un deuil ou un mois chargé au travail peuvent tous se voir dans votre cycle. Des règles en retard après une période stressante, c'est fréquent.",
        ],
      ),
      ArticleSection(
        heading: 'Comment le stress agit sur le cycle',
        paragraphs: [
          "Le cerveau contrôle les hormones qui déclenchent l'ovulation. Un stress qui dure peut retarder l'ovulation, ce qui repousse les règles. Un stress très intense, associé à une alimentation insuffisante ou à beaucoup de sport, peut arrêter les règles pendant un temps.",
        ],
      ),
      ArticleSection(
        heading: 'De petites façons de réduire le stress',
        bullets: [
          "Respirer lentement : inspirer sur 4 temps, expirer sur 6, pendant quelques minutes.",
          "Une courte marche dehors.",
          "Des repas réguliers et assez de sommeil.",
          "Dire non à une chose cette semaine.",
          "En parler avec une amie, un proche ou un professionnel.",
        ],
      ),
      ArticleSection(
        heading: "Écartez d'abord l'évidence",
        paragraphs: [
          "Si vos règles sont en retard et que vous avez eu un rapport sexuel, faites un test de grossesse avant de mettre ce retard sur le compte du stress.",
        ],
      ),
      ArticleSection(
        heading: 'Repérez-le dans votre journal',
        paragraphs: [
          "Ajoutez une note dans votre journal quand vous vivez une semaine stressante. Plus tard, vous pourrez voir si votre cycle s'est décalé ensuite. Ce genre de schéma rend votre corps moins imprévisible.",
        ],
        bullets: [
          "Le stress peut aussi rendre le SPM et les crampes plus forts.",
        ],
      ),
    ],
    doctorNote:
        "Consultez un médecin si vos règles s'arrêtent pendant 3 mois ou plus alors que vous n'êtes pas enceinte, ou si le stress devient difficile à gérer. De l'aide existe, et la demander est une démarche courageuse.",
    sources: [
      ArticleSource(_nhs, 'Stopped or missed periods'),
      ArticleSource(_mayo, 'Stress management'),
    ],
    related: ['mood-cycle', 'cycle-irregular', 'sleep-cycle'],
  ),

  // ------------------------------------------------------------ nutrition
  Article(
    id: 'iron-periods',
    title: 'Fer, règles et fatigue',
    category: ArticleCategory.nutrition,
    summary:
        "Les saignements de chaque mois consomment du fer. Les signes d'un manque possible, et les aliments qui en sont riches.",
    emoji: 'herb',
    sections: [
      ArticleSection(
        paragraphs: [
          "Le fer aide le sang à transporter l'oxygène dans tout le corps. Chaque période de règles en consomme une partie, et des règles abondantes sont une cause fréquente de manque de fer chez les personnes qui ont leurs règles.",
        ],
      ),
      ArticleSection(
        heading: 'Signes possibles de manque',
        bullets: [
          "Une fatigue et un manque d'énergie que le repos ne règle pas.",
          "Un essoufflement, ou des battements de cœur forts.",
          "Une peau pâle, des maux de tête ou une sensation de froid.",
        ],
      ),
      ArticleSection(
        heading: 'Les aliments riches en fer',
        bullets: [
          "La viande rouge, la volaille et le poisson.",
          "Les haricots, les lentilles et les pois chiches.",
          "Les légumes à feuilles vert foncé.",
          "Les céréales du petit-déjeuner et les pains enrichis en fer.",
          "Les fruits secs, les noix et les graines.",
        ],
      ),
      ArticleSection(
        heading: "Aidez votre corps à mieux l'absorber",
        paragraphs: [
          "La vitamine C, présente dans les agrumes, les poivrons et les tomates, aide le corps à absorber le fer des aliments végétaux. Le thé et le café peuvent réduire cette absorption : essayez de les boire entre les repas plutôt qu'en mangeant.",
        ],
      ),
      ArticleSection(
        heading: 'À propos des compléments',
        paragraphs: [
          "Ne commencez pas de comprimés de fer sans avis médical. Une simple prise de sang peut montrer si vous en avez besoin, et trop de fer peut être nocif.",
        ],
      ),
      ArticleSection(
        heading: 'Des idées de repas simples',
        paragraphs: [
          "Un chili aux haricots et aux poivrons, une soupe de lentilles avec un filet de citron, ou des céréales enrichies avec un verre de jus d'orange associent tous du fer et de la vitamine C.",
        ],
        bullets: [
          "Si vous ne mangez pas de viande, prévoyez des haricots, des lentilles, du tofu et des aliments enrichis la plupart des jours.",
        ],
      ),
    ],
    doctorNote:
        "Consultez un médecin si vous êtes fatiguée en permanence, essoufflée ou prise de vertiges, ou si vous avez des règles abondantes. Une prise de sang peut vérifier votre taux de fer.",
    sources: [
      ArticleSource(_nhs, 'Iron deficiency anaemia'),
      ArticleSource(_mayo, 'Iron deficiency anemia'),
      ArticleSource(_who, 'Anaemia'),
    ],
    related: ['period-heavy', 'move-cycle', 'pregnancy-first-weeks'],
  ),
  Article(
    id: 'move-cycle',
    title: 'Bouger au rythme de votre cycle',
    category: ArticleCategory.nutrition,
    summary:
        "Vous pouvez faire du sport à chaque phase. Comment écouter votre énergie, et pourquoi bouger régulièrement peut atténuer les symptômes des règles.",
    emoji: 'tulip',
    sections: [
      ArticleSection(
        paragraphs: [
          "Il n'y a aucune phase du cycle où vous devez arrêter de bouger. Beaucoup de personnes trouvent qu'une activité régulière aide contre les crampes, et pour l'humeur et le sommeil.",
        ],
      ),
      ArticleSection(
        heading: 'Écoutez votre énergie',
        bullets: [
          "Pendant les règles : la marche douce, les étirements ou le yoga peuvent faire du bien. Faites-en plus si vous en avez envie.",
          "Pendant la phase folliculaire : l'énergie augmente souvent, un bon moment pour essayer quelque chose de nouveau ou de plus intense.",
          "Avant les règles : vous préférerez peut-être des séances plus régulières et plus calmes.",
        ],
      ),
      ArticleSection(
        heading: 'Quelle quantité est bénéfique',
        paragraphs: [
          "Le conseil général pour les adultes est d'au moins 150 minutes d'activité modérée par semaine, comme la marche rapide ou le vélo, plus des exercices de renforcement musculaire 2 jours par semaine. Tout mouvement compte, et les courtes séances s'additionnent.",
        ],
      ),
      ArticleSection(
        heading: "L'énergie vient de l'assiette",
        paragraphs: [
          "S'entraîner dur sans manger assez peut arrêter les règles. L'absence de règles chez une personne active est un signal pour ralentir et se faire examiner, pas un signe de bonne forme.",
        ],
      ),
      ArticleSection(
        heading: 'Faites-vous plaisir',
        paragraphs: [
          "Le meilleur exercice est celui que vous continuez à faire. Danser, nager, marcher avec une amie ou faire une courte séance à la maison, tout compte. Les jours plus difficiles, cinq minutes d'étirements, c'est déjà une victoire.",
        ],
      ),
    ],
    doctorNote:
        "Consultez un médecin si vos règles s'arrêtent ou deviennent irrégulières alors que vous vous entraînez beaucoup, si l'effort provoque une douleur à la poitrine ou un malaise, ou avant de commencer une nouvelle routine si vous avez un problème de santé ou êtes enceinte.",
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
    title: 'Lire votre calendrier de cycle',
    category: ArticleCategory.app,
    summary:
        'Comment les jours notés et les jours estimés apparaissent dans Calendrier.',
    emoji: 'calendar',
    sections: [
      ArticleSection(
        paragraphs: [
          "Ouvrez Calendrier et choisissez un jour. La date que vous enregistrez comme début des règles sert de repère à l'historique de votre cycle. La légende distingue les règles notées des dates estimées.",
          "Utilisez la vue de l'année pour revenir à un mois précédent. Sélectionnez un jour passé pour modifier ce que vous avez noté.",
        ],
      ),
    ],
    related: ['app-journal', 'cycle-normal'],
  ),
  Article(
    id: 'app-low-energy',
    title: 'Prévoir une journée à faible énergie',
    category: ArticleCategory.app,
    summary:
        "Utilisez le niveau d'énergie dans Aujourd'hui pour construire un programme plus léger.",
    emoji: 'fatigue',
    sections: [
      ArticleSection(
        paragraphs: [
          "Dans Aujourd'hui, choisissez le niveau d'énergie qui vous correspond. Ouvrez l'idée d'activité pour voir les étapes, ou remplacez-la par une autre option.",
          "Choisissez la durée de votre activité dans Réglages. Un programme de dix minutes reste possible, même les jours où vous choisissez habituellement trente.",
        ],
      ),
    ],
    related: ['move-cycle', 'app-meals'],
  ),
  Article(
    id: 'app-journal',
    title: 'Commencer un journal des symptômes',
    category: ArticleCategory.app,
    summary:
        'Notez votre humeur et vos symptômes, puis retrouvez-les dans Analyses.',
    emoji: 'book',
    sections: [
      ArticleSection(
        paragraphs: [
          "Choisissez un jour dans Calendrier. Notez l'humeur et les symptômes dont vous vous souvenez, et ajoutez une note si quelque chose mérite plus de contexte.",
          "Ouvrez Analyses pour revoir vos notes ensemble. Noter le même détail sur différents jours permet de revenir plus facilement sur ce que vous avez vécu.",
        ],
      ),
    ],
    related: ['period-pms', 'app-calendar'],
  ),
  Article(
    id: 'app-meals',
    title: 'Choisir des repas adaptés à votre journée',
    category: ArticleCategory.app,
    summary:
        "Changez les idées de repas dans Aujourd'hui selon ce que vous avez sous la main.",
    emoji: 'cravings',
    sections: [
      ArticleSection(
        paragraphs: [
          "Aujourd'hui propose deux idées de repas. Touchez-en une pour lire les étapes de préparation, ou changez-la si vous avez d'autres ingrédients.",
          "Dans Réglages, choisissez Tout, Végétarien ou Végan pour changer les idées proposées.",
        ],
      ),
    ],
    related: ['iron-periods', 'app-low-energy'],
  ),
];
