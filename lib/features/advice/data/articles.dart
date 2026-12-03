// The Advice library: original, offline articles. Education only, never
// diagnosis or treatment. Sources are named by organisation and page title.

import 'package:cycle_app/features/advice/data/article.dart';

const _nhs = 'NHS';
const _acog = 'ACOG';
const _mayo = 'Mayo Clinic';
const _owh = 'Office on Women\'s Health';
const _who = 'WHO';
const _cdc = 'CDC';
const _fda = 'FDA';

/// The article shown big at the top of the library.
const featuredArticleId = 'cycle-phases';

/// Every article, grouped by category in reading order.
const List<Article> articles = [
  // ---------------------------------------------------------------- cycle
  Article(
    id: 'cycle-phases',
    title: 'The four phases of your cycle',
    category: ArticleCategory.cycle,
    summary:
        'Your cycle is more than your period. Here is what your body is doing '
        'in each phase, and why you may feel different from week to week.',
    emoji: 'blossom',
    sections: [
      ArticleSection(
        paragraphs: [
          "A menstrual cycle starts on the first day of your period and ends "
              "the day before the next one. Over that time, the hormones "
              "oestrogen and progesterone rise and fall. Those changes are "
              "behind many of the ups and downs you notice in your body and "
              "your mood.",
        ],
      ),
      ArticleSection(
        heading: 'Menstrual phase',
        paragraphs: [
          "This is your period. The lining of the uterus sheds because no "
              "pregnancy started. Hormone levels are low, so some people feel "
              "tired or want more rest. Bleeding usually lasts between 2 and "
              "7 days.",
        ],
      ),
      ArticleSection(
        heading: 'Follicular phase',
        paragraphs: [
          "The follicular phase also starts on day 1 and runs until "
              "ovulation. Oestrogen slowly rises as an egg matures in one of "
              "the ovaries, and the lining of the uterus builds up again. "
              "Many people notice more energy as this phase goes on.",
        ],
      ),
      ArticleSection(
        heading: 'Ovulation',
        paragraphs: [
          "Around the middle of the cycle, a surge of luteinising hormone "
              "(LH) makes an ovary release an egg. The egg can be fertilised "
              "for about a day. Some people feel a twinge on one side of the "
              "lower belly or notice clear, stretchy discharge.",
        ],
      ),
      ArticleSection(
        heading: 'Luteal phase',
        paragraphs: [
          "After ovulation, progesterone rises to prepare the uterus for a "
              "possible pregnancy. If no pregnancy starts, both hormones drop "
              "and your period begins. This drop is when premenstrual "
              "symptoms like bloating, tender breasts or low mood can show up.",
        ],
      ),
      ArticleSection(
        heading: 'Every cycle is a little different',
        paragraphs: [
          "Phase lengths vary from person to person and from month to month. "
              "The follicular phase changes the most, which is why ovulation "
              "dates in an app are always estimates. Logging how you feel "
              "helps you see your own pattern over time.",
        ],
      ),
    ],
    doctorNote:
        "Talk to a doctor if your periods suddenly change a lot, if they stop "
        "for 3 months or more and you are not pregnant, or if you bleed "
        "between periods or after sex.",
    sources: [
      ArticleSource(_owh, 'Your menstrual cycle'),
      ArticleSource(_nhs, 'Periods and fertility in the menstrual cycle'),
      ArticleSource(_mayo, "Menstrual cycle: What's normal, what's not"),
    ],
    related: ['cycle-normal', 'fertile-window', 'mood-cycle'],
  ),
  Article(
    id: 'cycle-normal',
    title: 'What counts as a normal cycle?',
    category: ArticleCategory.cycle,
    summary:
        'Twenty-eight days is an average, not a rule. Learn the usual ranges '
        'for cycle length, period length and flow.',
    emoji: 'regular',
    sections: [
      ArticleSection(
        paragraphs: [
          "You may have heard that a cycle lasts 28 days. That number is only "
              "an average. Healthy cycles come in a range of lengths, and "
              "yours can change a little from one month to the next.",
        ],
      ),
      ArticleSection(
        heading: 'The usual ranges',
        bullets: [
          "Cycle length: for most adults, about 21 to 35 days, counted from "
              "the first day of one period to the first day of the next.",
          "In the first few years after periods start, cycles can be longer "
              "and less regular. That usually settles with time.",
          "Period length: usually 2 to 7 days.",
          "Variation: a few days' difference between cycles is common.",
        ],
      ),
      ArticleSection(
        heading: 'Flow and colour',
        paragraphs: [
          "Flow is often heavier in the first two days and lighter after. "
              "Blood can be bright red, dark red or brown, especially at the "
              "start or end of a period. Small clots can be normal on "
              "heavier days.",
        ],
      ),
      ArticleSection(
        heading: 'Why tracking helps',
        paragraphs: [
          "What matters most is what is normal for you. When you log your "
              "periods for a few months, it becomes easier to notice a real "
              "change, and to describe it clearly if you ever talk to a "
              "doctor or nurse.",
        ],
      ),
    ],
    doctorNote:
        "See a doctor if your cycles are often shorter than 21 days or longer "
        "than 35 days, if a period lasts more than 7 days, if your periods "
        "stop for 3 months or more, or if you bleed between periods, after "
        "sex or after menopause.",
    sources: [
      ArticleSource(_nhs, 'Periods'),
      ArticleSource(_acog, 'Abnormal Uterine Bleeding'),
      ArticleSource(_mayo, "Menstrual cycle: What's normal, what's not"),
    ],
    related: ['cycle-irregular', 'period-heavy', 'cycle-phases'],
  ),
  Article(
    id: 'cycle-irregular',
    title: 'Why cycles change from month to month',
    category: ArticleCategory.cycle,
    summary:
        'A late or early period is common. These are some everyday reasons '
        'your cycle may shift, and the signs worth checking.',
    emoji: 'irregular',
    sections: [
      ArticleSection(
        paragraphs: [
          "Your cycle responds to what is happening in your life and your "
              "body. A period that comes a few days early or late now and "
              "then is usually nothing to worry about.",
        ],
      ),
      ArticleSection(
        heading: 'Common reasons',
        bullets: [
          "Stress, travel or a change in routine, which can delay ovulation.",
          "Big changes in weight, eating or exercise.",
          "Illness, even a bad cold.",
          "Starting, stopping or changing hormonal contraception.",
          "Breastfeeding.",
          "The years after periods start, and the years before menopause "
              "(perimenopause).",
          "Pregnancy. If you have had sex and your period is late, a "
              "pregnancy test is a good first step.",
        ],
      ),
      ArticleSection(
        heading: 'When it may be something else',
        paragraphs: [
          "Some conditions can make cycles irregular, such as polycystic "
              "ovary syndrome (PCOS) or thyroid problems. Only a doctor can "
              "check for these. Your logged dates are useful to bring along.",
        ],
      ),
      ArticleSection(
        heading: 'What tracking can show',
        paragraphs: [
          "One unusual month tells you little. Several months of logs show "
              "whether your cycle is shifting a little or changing a lot. "
              "Petaly's predictions also become estimates with a wider range "
              "when your cycles vary.",
        ],
      ),
      ArticleSection(
        heading: "A good habit",
        paragraphs: [
          "Log each period start, even when it is early or late. Over time, Petaly can show you the range your cycles usually fall into.",
        ],
      ),
    ],
    doctorNote:
        "See a doctor if your periods stop for 3 months or more and you are "
        "not pregnant, if cycle lengths swing a lot from month to month, if "
        "you bleed between periods or after sex, or if you also notice extra "
        "hair growth, acne or weight change you can't explain.",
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
    title: 'Period cramps: why they happen',
    category: ArticleCategory.periods,
    summary:
        'Cramps are common, but they should not stop your life. What causes '
        'them, what many people find helpful, and when to get checked.',
    emoji: 'cramps',
    sections: [
      ArticleSection(
        paragraphs: [
          "Period pain is one of the most common reasons people search for "
              "advice. It often starts just before or as bleeding begins and "
              "is usually strongest in the first day or two.",
        ],
      ),
      ArticleSection(
        heading: 'Why it happens',
        paragraphs: [
          "During your period, the uterus tightens to help shed its lining. "
              "Chemicals called prostaglandins drive these contractions. "
              "Higher levels can mean stronger cramps, felt in the lower "
              "belly, back or thighs.",
        ],
      ),
      ArticleSection(
        heading: 'What many people find helpful',
        bullets: [
          "Warmth on the belly or back, like a hot water bottle or a warm "
              "bath.",
          "Gentle movement such as walking, stretching or yoga.",
          "Rest, and a light massage of the lower belly.",
          "Over-the-counter pain relief. A pharmacist can tell you which "
              "kind suits you and how to take it safely.",
        ],
      ),
      ArticleSection(
        heading: 'Pain that is not typical',
        paragraphs: [
          "Sometimes painful periods are linked to conditions such as "
              "endometriosis or fibroids. Signs can include pain that gets "
              "worse over time, pain that lasts beyond your period, or pain "
              "during sex. These are worth talking about with a doctor, not "
              "pushing through.",
        ],
      ),
      ArticleSection(
        heading: "Track your pain",
        paragraphs: [
          "Logging cramps and how strong they feel helps you see whether pain is staying the same, easing or getting worse over the months. That is useful to share with a doctor.",
        ],
      ),
    ],
    doctorNote:
        "See a doctor if pain stops you from going to school, work or daily "
        "activities, if pain relief does not help, if the pain is new or "
        "getting worse, or if you also have pain during sex, a fever or "
        "unusual discharge.",
    sources: [
      ArticleSource(_nhs, 'Period pain'),
      ArticleSource(_acog, 'Dysmenorrhea: Painful Periods'),
      ArticleSource(_mayo, 'Menstrual cramps'),
    ],
    related: ['period-heavy', 'move-cycle', 'period-pms'],
  ),
  Article(
    id: 'period-heavy',
    title: 'How heavy is too heavy?',
    category: ArticleCategory.periods,
    summary:
        'Heavy periods are common and often treatable. Simple signs can help '
        'you tell whether your flow is heavier than usual.',
    emoji: 'drop',
    sections: [
      ArticleSection(
        paragraphs: [
          "It is hard to know what a heavy period looks like when you have "
              "only ever had your own. Heavy menstrual bleeding is common, "
              "and it is worth knowing the signs, because it can leave you "
              "tired and low on iron.",
        ],
      ),
      ArticleSection(
        heading: 'Signs your flow may be heavy',
        bullets: [
          "Soaking through a pad or tampon every hour for several hours in "
              "a row.",
          "Needing to use two products at once, or to change in the night.",
          "Passing blood clots about the size of a coin or larger.",
          "A period that lasts longer than 7 days.",
          "Planning your days around your period, or bleeding through "
              "clothes.",
          "Feeling very tired or short of breath during your period.",
        ],
      ),
      ArticleSection(
        heading: 'Possible reasons',
        paragraphs: [
          "Sometimes there is no clear cause. Other times heavy periods are "
              "linked to fibroids, polyps, endometriosis, a bleeding "
              "disorder, thyroid problems or some types of contraception. A "
              "doctor can look into it and talk through options.",
        ],
      ),
      ArticleSection(
        heading: 'Logging helps',
        paragraphs: [
          "Logging your flow level each day gives a clearer picture than "
              "memory. It can help you explain what is going on in an "
              "appointment.",
        ],
      ),
      ArticleSection(
        heading: "You don't have to put up with it",
        paragraphs: [
          "Many people think heavy periods are just something to live with. They are not. There are several ways to manage them, and a doctor can help you find one that suits you.",
        ],
      ),
    ],
    doctorNote:
        "See a doctor if heavy periods affect your daily life or you notice "
        "any of the signs above. Get urgent help if you soak through more "
        "than one pad or tampon an hour for over 2 hours, or feel faint or "
        "dizzy.",
    sources: [
      ArticleSource(_nhs, 'Heavy periods'),
      ArticleSource(_acog, 'Heavy Menstrual Bleeding'),
      ArticleSource(_cdc, 'Heavy Menstrual Bleeding'),
    ],
    related: ['iron-periods', 'period-products', 'cycle-normal'],
  ),
  Article(
    id: 'period-pms',
    title: 'PMS: the days before your period',
    category: ArticleCategory.periods,
    summary:
        'Bloating, sore breasts, low mood or cravings in the week before a '
        'period are common. Here is what is behind them.',
    emoji: 'worried',
    sections: [
      ArticleSection(
        paragraphs: [
          "Premenstrual syndrome (PMS) is the name for physical and emotional "
              "symptoms that show up in the week or two before a period and "
              "ease once bleeding starts. Most people who menstruate notice "
              "at least some of them.",
        ],
      ),
      ArticleSection(
        heading: 'Common symptoms',
        bullets: [
          "Bloating, tender breasts, headaches or spots.",
          "Tiredness or trouble sleeping.",
          "Food cravings.",
          "Irritability, anxiety, sadness or mood swings.",
        ],
      ),
      ArticleSection(
        heading: 'Why it happens',
        paragraphs: [
          "PMS is linked to the rise and fall of hormones after ovulation. "
              "It is not fully understood why some people feel it strongly "
              "and others hardly at all.",
        ],
      ),
      ArticleSection(
        heading: 'Things that may help',
        bullets: [
          "Regular movement, even short walks.",
          "Regular meals, and less salt, caffeine and alcohol in the days "
              "before your period.",
          "Enough sleep, and time to unwind.",
          "Logging symptoms for 2 or 3 cycles to see your pattern.",
        ],
      ),
      ArticleSection(
        heading: 'When it is more than PMS',
        paragraphs: [
          "For some people, symptoms are severe enough to affect work, "
              "relationships or how they see themselves. This can be "
              "premenstrual dysphoric disorder (PMDD). It is a real "
              "condition, and support is available.",
        ],
      ),
      ArticleSection(
        heading: "Your log as a guide",
        paragraphs: [
          "When you know which days tend to be harder, you can plan around them: an earlier night, a lighter workload or a calmer weekend.",
        ],
      ),
    ],
    doctorNote:
        "See a doctor if symptoms make daily life hard or do not ease after "
        "your period starts. If you ever have thoughts of harming yourself, "
        "contact emergency services or a crisis line right away.",
    sources: [
      ArticleSource(_nhs, 'PMS (premenstrual syndrome)'),
      ArticleSource(_acog, 'Premenstrual Syndrome (PMS)'),
      ArticleSource(_owh, 'Premenstrual syndrome (PMS)'),
    ],
    related: ['mood-cycle', 'bloating', 'period-cramps'],
  ),
  Article(
    id: 'period-products',
    title: 'Pads, tampons, cups and period underwear',
    category: ArticleCategory.periods,
    summary:
        'There is no single right choice. A quick guide to the main period '
        'products and how to use them safely.',
    emoji: 'hibiscus',
    sections: [
      ArticleSection(
        paragraphs: [
          "The best period product is the one that feels comfortable and "
              "fits your day. Many people use more than one, for example a "
              "cup in the day and period underwear at night.",
        ],
      ),
      ArticleSection(
        heading: 'The main options',
        bullets: [
          "Pads stick inside underwear. Change them every few hours, or "
              "sooner when they feel full.",
          "Tampons sit inside the vagina. Use the lowest absorbency you "
              "need, and change them every 4 to 8 hours.",
          "Menstrual cups and discs collect blood instead of absorbing it. "
              "Empty and wash them as the maker's instructions say.",
          "Period underwear has an absorbent layer and is washed after use. "
              "It suits light days or works as a backup.",
        ],
      ),
      ArticleSection(
        heading: 'A word on toxic shock syndrome',
        paragraphs: [
          "Toxic shock syndrome (TSS) is a rare but serious infection that "
              "has been linked to tampons and other products worn inside the "
              "body. Changing products regularly and using the lowest "
              "absorbency you need lowers the risk.",
        ],
      ),
      ArticleSection(
        heading: 'A useful habit',
        paragraphs: [
          "How often you change products is also a simple way to judge your "
              "flow. If you need to change much more often than before, it "
              "is worth noting it in your log.",
        ],
      ),
      ArticleSection(
        heading: "Comfort and cost",
        paragraphs: [
          "Reusable products such as cups and period underwear cost more at first but can save money and waste over time. Try what fits your body, budget and routine. You can change your mind at any point.",
        ],
      ),
    ],
    doctorNote:
        "Get urgent medical help if you suddenly feel very unwell while using "
        "a tampon or cup, with a high temperature, a rash like sunburn, "
        "vomiting, diarrhoea or dizziness. Remove the product straight away.",
    sources: [
      ArticleSource(_fda, 'The Facts on Tampons—and How to Use Them Safely'),
      ArticleSource(_nhs, 'Toxic shock syndrome'),
    ],
    related: ['period-heavy', 'period-cramps', 'cycle-normal'],
  ),

  // ------------------------------------------------------------- symptoms
  Article(
    id: 'bloating',
    title: 'Bloating around your period',
    category: ArticleCategory.symptoms,
    summary:
        'That tight, puffy feeling often comes and goes with your cycle. Why '
        'it happens and a few gentle ways to ease it.',
    emoji: 'bloating',
    sections: [
      ArticleSection(
        paragraphs: [
          "Many people feel bloated in the days before and during their "
              "period. Your belly may feel full, tight or swollen, and your "
              "jeans may fit differently for a few days.",
        ],
      ),
      ArticleSection(
        heading: 'Why it happens',
        paragraphs: [
          "Hormone changes in the second half of the cycle can make the body "
              "hold on to more water. They can also slow digestion a little, "
              "which can add gas and a heavy feeling.",
        ],
      ),
      ArticleSection(
        heading: 'Gentle things to try',
        bullets: [
          "Eat smaller meals more often, and eat slowly.",
          "Go easy on very salty foods, which can add to water retention.",
          "Drink water through the day.",
          "Move a little. A walk after a meal can help.",
          "Notice whether fizzy drinks or certain foods make it worse.",
        ],
      ),
      ArticleSection(
        heading: 'Use your log',
        paragraphs: [
          "If bloating shows up at the same point each cycle and fades after "
              "your period starts, it is likely linked to your hormones. "
              "Bloating that stays most days, whatever the cycle day, is "
              "different and worth checking.",
        ],
      ),
      ArticleSection(
        heading: "It usually passes",
        paragraphs: [
          "Cycle-related bloating often eases within a day or two after bleeding starts. Comfortable clothes and a little patience can make those days easier.",
        ],
      ),
    ],
    doctorNote:
        "See a doctor if you feel bloated most days for 3 weeks or more, or "
        "if bloating comes with weight loss you can't explain, blood in your "
        "poo, ongoing tummy pain, or feeling full very quickly.",
    sources: [
      ArticleSource(_nhs, 'Bloating'),
      ArticleSource(_nhs, 'PMS (premenstrual syndrome)'),
    ],
    related: ['period-pms', 'move-cycle', 'headaches'],
  ),
  Article(
    id: 'headaches',
    title: 'Headaches and your cycle',
    category: ArticleCategory.symptoms,
    summary:
        'Some headaches follow a monthly rhythm. How hormones play a part and '
        'how a simple diary can help you and your doctor.',
    emoji: 'headache',
    sections: [
      ArticleSection(
        paragraphs: [
          "If your headaches seem to arrive around your period, you are not "
              "imagining it. For some people, migraine attacks are linked to "
              "the menstrual cycle.",
        ],
      ),
      ArticleSection(
        heading: 'The hormone link',
        paragraphs: [
          "Oestrogen drops just before a period starts. In people who are "
              "sensitive to it, this drop can trigger a headache or a "
              "migraine attack, often from 2 days before to 3 days after "
              "bleeding begins.",
        ],
      ),
      ArticleSection(
        heading: 'Keep a headache diary',
        paragraphs: [
          "Log the days you get a headache along with your period. After 2 "
              "or 3 cycles, a pattern may appear. This record is very "
              "helpful if you talk to a doctor about it.",
        ],
      ),
      ArticleSection(
        heading: 'Everyday habits that may help',
        bullets: [
          "Regular meals and enough water.",
          "A steady sleep routine, even on weekends.",
          "Noticing other triggers, such as skipped meals or stress.",
        ],
      ),
      ArticleSection(
        heading: 'Migraine and contraception',
        paragraphs: [
          "If you have migraine with aura (for example flashing lights or "
              "zigzag lines before the headache), tell the person who "
              "prescribes your contraception, as this can affect which "
              "methods are suitable.",
        ],
      ),
      ArticleSection(
        heading: "Rest when you need it",
        paragraphs: [
          "During an attack, many people find a dark, quiet room helps. If headaches affect your work or study often, that is a good reason to ask for help, not something to push through.",
        ],
      ),
    ],
    doctorNote:
        "See a doctor if headaches are frequent, severe or changing. Get "
        "emergency help for a sudden, very severe headache, or a headache "
        "with a stiff neck and fever, confusion, weakness, slurred speech or "
        "loss of vision.",
    sources: [
      ArticleSource(_nhs, 'Migraine'),
      ArticleSource(_nhs, 'Headaches'),
    ],
    related: ['sleep-cycle', 'period-pms', 'stress-cycle'],
  ),
  Article(
    id: 'discharge',
    title: 'Vaginal discharge through the month',
    category: ArticleCategory.symptoms,
    summary:
        'Discharge is normal and it changes across your cycle. What is '
        'typical, and which changes are worth checking.',
    emoji: 'sparkles',
    sections: [
      ArticleSection(
        paragraphs: [
          "Discharge is fluid made by the cervix and vagina. It keeps the "
              "vagina clean and moist and helps protect it from infection. "
              "Its amount and texture change with your hormones.",
        ],
      ),
      ArticleSection(
        heading: 'A typical pattern',
        bullets: [
          "Just after a period: little or none, or slightly sticky.",
          "Before ovulation: creamier, then wetter.",
          "Around ovulation: clear, slippery and stretchy, a bit like raw "
              "egg white.",
          "After ovulation: thicker and less of it.",
        ],
      ),
      ArticleSection(
        heading: 'Caring for the area',
        paragraphs: [
          "The vagina cleans itself. Washing the outside with water or a "
              "plain, unscented soap is enough. Douching and perfumed "
              "products can upset its natural balance.",
        ],
      ),
      ArticleSection(
        heading: 'Changes to notice',
        paragraphs: [
          "A change that is new for you is worth paying attention to, such "
              "as a strong fishy smell, a green, yellow or grey colour, a "
              "thick white texture like cottage cheese, or itching and "
              "soreness.",
        ],
      ),
      ArticleSection(
        heading: "Discharge and your fertile days",
        paragraphs: [
          "The clear, stretchy discharge around ovulation helps sperm travel. Some people use it as one sign of their fertile window. It is an estimate, like any other sign, and not a reliable way to avoid pregnancy on its own.",
        ],
        bullets: [
          "Light spotting on its own can happen, but log it so you can see if it keeps coming back.",
        ],
      ),
    ],
    doctorNote:
        "See a doctor or sexual health clinic if your discharge changes "
        "colour, smell or texture, or comes with itching, burning, pain when "
        "you pee, pelvic pain or bleeding between periods or after sex.",
    sources: [
      ArticleSource(_nhs, 'Vaginal discharge'),
      ArticleSource(_owh, 'Vaginal yeast infections'),
    ],
    related: ['fertile-window', 'cycle-phases', 'ovulation-tests'],
  ),
  Article(
    id: 'sleep-cycle',
    title: 'Sleep across your cycle',
    category: ArticleCategory.symptoms,
    summary:
        'Restless nights before your period are common. How hormones touch '
        'your sleep and small habits that support it.',
    emoji: 'moon',
    sections: [
      ArticleSection(
        paragraphs: [
          "Some people sleep well all month. Others notice lighter, more "
              "broken sleep in the days before their period, or feel extra "
              "sleepy during it.",
        ],
      ),
      ArticleSection(
        heading: 'What changes',
        paragraphs: [
          "After ovulation, progesterone rises and your body temperature "
              "goes up slightly. A warmer body can make it harder to fall "
              "and stay asleep. Cramps, headaches and low mood before a "
              "period can also get in the way of rest.",
        ],
      ),
      ArticleSection(
        heading: 'Habits that support sleep',
        bullets: [
          "Go to bed and get up at about the same time each day.",
          "Keep your bedroom cool, dark and quiet.",
          "Cut back on caffeine in the afternoon and evening.",
          "Put screens away a little before bed.",
          "On heavy nights, use protection you trust so you are not "
              "worrying about leaks.",
        ],
      ),
      ArticleSection(
        heading: 'Notice your pattern',
        paragraphs: [
          "Logging your sleep and energy for a few cycles can show whether "
              "bad nights cluster before your period. Knowing that can make "
              "it easier to plan a gentler week.",
        ],
      ),
      ArticleSection(
        heading: "Rest counts too",
        paragraphs: [
          "If sleep is short, a slower evening and a short daytime rest can help you get through the day. Be gentle with yourself on low-energy days.",
        ],
      ),
    ],
    doctorNote:
        "See a doctor if poor sleep goes on for several weeks and affects "
        "your days, if you snore loudly or stop breathing in your sleep, or "
        "if low mood is keeping you awake.",
    sources: [
      ArticleSource(_nhs, 'Insomnia'),
      ArticleSource(_owh, 'Premenstrual syndrome (PMS)'),
    ],
    related: ['mood-cycle', 'headaches', 'stress-cycle'],
  ),

  // ------------------------------------------------------------ fertility
  Article(
    id: 'fertile-window',
    title: 'Your fertile window, explained',
    category: ArticleCategory.fertility,
    summary:
        'Pregnancy is only possible on some days of the cycle. How the '
        'fertile window works and why app dates are estimates.',
    emoji: 'seedling',
    sections: [
      ArticleSection(
        paragraphs: [
          "The fertile window is the time in each cycle when sex can lead to "
              "pregnancy. It is about 6 days long: the 5 days before "
              "ovulation and the day of ovulation itself.",
        ],
      ),
      ArticleSection(
        heading: 'Why it is those days',
        paragraphs: [
          "Sperm can live inside the body for up to about 5 days. An egg "
              "lives for about 12 to 24 hours after it is released. So "
              "pregnancy is most likely when sperm are already waiting when "
              "the egg arrives.",
        ],
      ),
      ArticleSection(
        heading: 'Finding ovulation',
        paragraphs: [
          "Ovulation usually happens about 12 to 16 days before the next "
              "period, not always on day 14. Signs can include clear, "
              "stretchy discharge, a positive ovulation test, or a small, "
              "lasting rise in body temperature after ovulation.",
        ],
      ),
      ArticleSection(
        heading: 'Estimates, not guarantees',
        paragraphs: [
          "Petaly estimates your fertile window from the period dates you log. "
              "Ovulation can move from cycle to cycle, so the estimate can be "
              "off, especially when cycles are irregular. It is not a method "
              "of contraception.",
        ],
      ),
      ArticleSection(
        heading: "Signs you can watch",
        paragraphs: [
          "Combining signs can make your estimate more useful. Some people track discharge, ovulation tests and period dates together. Each sign alone has limits, so look at the pattern over a few cycles.",
        ],
      ),
    ],
    doctorNote:
        "If you want to avoid pregnancy, talk to a doctor, nurse or "
        "pharmacist about contraception. If you are trying for a baby and "
        "your cycles are very irregular, ask a doctor for advice early.",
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
    title: 'How ovulation tests work',
    category: ArticleCategory.fertility,
    summary:
        'Home ovulation tests look for a hormone surge before ovulation. When '
        'to start testing and how to read the results.',
    emoji: 'eyes',
    sections: [
      ArticleSection(
        paragraphs: [
          "Ovulation tests, also called LH tests or ovulation predictor "
              "kits, check your pee for luteinising hormone (LH). LH rises "
              "sharply 1 to 2 days before an ovary releases an egg.",
        ],
      ),
      ArticleSection(
        heading: 'When to test',
        bullets: [
          "Start a few days before you expect to ovulate. With a 28-day "
              "cycle, that is often around day 10 or 11.",
          "Test at about the same time each day, and follow the kit's "
              "instructions on timing and drinks.",
          "Keep testing until you see a positive result.",
        ],
      ),
      ArticleSection(
        heading: 'Reading the result',
        paragraphs: [
          "A positive result means the LH surge has started, and ovulation "
              "is likely within the next day or so. The day of the positive "
              "test and the next day are the most fertile.",
        ],
      ),
      ArticleSection(
        heading: 'Limits to know',
        paragraphs: [
          "A positive test does not prove that an egg was released. Some "
              "conditions, such as PCOS, can give positive results on many "
              "days. Some medicines can affect results too, so read the "
              "leaflet. You can log tests in Petaly to see them next to your "
              "cycle.",
        ],
      ),
      ArticleSection(
        heading: "Tips for clearer results",
        paragraphs: [
          "Read the result within the time on the leaflet, as lines can change after that. If your cycles vary a lot, you may need to start testing earlier and use more tests.",
        ],
      ),
    ],
    doctorNote:
        "Talk to a doctor if you never get a positive result over several "
        "cycles, if your periods are very irregular, or if you have been "
        "trying to get pregnant for a year (or 6 months if you are 35 or "
        "older).",
    sources: [
      ArticleSource(_mayo, 'Ovulation signs: When is conception most likely?'),
      ArticleSource(_nhs, 'Trying to get pregnant'),
    ],
    related: ['fertile-window', 'ttc-first-steps', 'cycle-irregular'],
  ),
  Article(
    id: 'ttc-first-steps',
    title: 'Trying to conceive: first steps',
    category: ArticleCategory.fertility,
    summary:
        'Thinking about a baby? A few simple steps before and while trying '
        'can support a healthy start.',
    emoji: 'heart',
    sections: [
      ArticleSection(
        paragraphs: [
          "Getting pregnant can take time, even when everything is working "
              "well. Most couples who have regular sex without contraception "
              "conceive within a year.",
        ],
      ),
      ArticleSection(
        heading: 'Before you start',
        bullets: [
          "Take a daily folic acid supplement (400 micrograms is the usual "
              "advice) from before you start trying until 12 weeks of "
              "pregnancy. It helps prevent some birth defects of the brain "
              "and spine.",
          "Check with a doctor or pharmacist about any medicines you take.",
          "Stop smoking and cut out alcohol if you can.",
          "Ask whether your vaccinations and health checks are up to date.",
        ],
      ),
      ArticleSection(
        heading: 'While trying',
        paragraphs: [
          "Having sex every 2 to 3 days through the cycle means sperm are "
              "likely to be there during the fertile window. You don't have "
              "to time it perfectly. Logging your periods helps you see "
              "your usual cycle length.",
        ],
      ),
      ArticleSection(
        heading: 'Look after each other',
        paragraphs: [
          "Trying for a baby can be emotional. It is fine to take breaks "
              "from tracking if it starts to feel like pressure.",
        ],
      ),
      ArticleSection(
        heading: "A healthy routine for both partners",
        paragraphs: [
          "Eating well, staying active, keeping to a healthy weight and limiting alcohol can support fertility for everyone involved, not just the person who would carry the pregnancy.",
        ],
      ),
    ],
    doctorNote:
        "See a doctor if you have been trying for 12 months (or 6 months if "
        "you are 35 or older), or sooner if your periods are irregular or "
        "absent, or you know of a condition that may affect fertility.",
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
    title: 'Early signs of pregnancy and when to test',
    category: ArticleCategory.pregnancy,
    summary:
        'A missed period is the best-known sign, but not the only one. When a '
        'home test gives the most reliable answer.',
    emoji: 'hourglass',
    sections: [
      ArticleSection(
        paragraphs: [
          "Early pregnancy can feel a lot like the days before a period, "
              "which makes it hard to tell from symptoms alone.",
        ],
      ),
      ArticleSection(
        heading: 'Possible early signs',
        bullets: [
          "A missed period.",
          "Feeling sick, with or without vomiting.",
          "Sore or tender breasts.",
          "Feeling very tired.",
          "Needing to pee more often.",
          "Light spotting around the time your period was due.",
        ],
      ),
      ArticleSection(
        heading: 'When to take a test',
        paragraphs: [
          "Home pregnancy tests detect a hormone called hCG in your pee. "
              "Most are most reliable from the first day of a missed period. "
              "Testing earlier can give a negative result even if you are "
              "pregnant. If your period still doesn't come, test again a "
              "few days later.",
        ],
      ),
      ArticleSection(
        heading: 'Next steps',
        paragraphs: [
          "If the test is positive, contact a doctor, midwife or clinic to "
              "start pregnancy care. If you are unsure how you feel about "
              "the result, they can also talk through your options.",
        ],
      ),
      ArticleSection(
        heading: "If the result is negative",
        paragraphs: [
          "A negative test with no period can still be early pregnancy, or your cycle may simply be late. Test again in a few days, and talk to a doctor if your period does not come.",
        ],
      ),
    ],
    doctorNote:
        "Get urgent medical help if you could be pregnant and have bleeding "
        "with severe pain on one side of your belly, pain in the tip of your "
        "shoulder, or feel faint. These can be signs of an ectopic pregnancy.",
    sources: [
      ArticleSource(_nhs, 'Signs and symptoms of pregnancy'),
      ArticleSource(_nhs, 'Doing a pregnancy test'),
      ArticleSource(_nhs, 'Ectopic pregnancy'),
    ],
    related: ['pregnancy-first-weeks', 'ttc-first-steps', 'cycle-irregular'],
  ),
  Article(
    id: 'pregnancy-first-weeks',
    title: 'The first weeks after a positive test',
    category: ArticleCategory.pregnancy,
    summary:
        'A calm checklist for the early weeks: who to contact, what to start '
        'and what to avoid.',
    emoji: 'baby',
    sections: [
      ArticleSection(
        paragraphs: [
          "A positive test can bring joy, worry or both. You don't have to "
              "sort everything out at once. These steps cover the basics.",
        ],
      ),
      ArticleSection(
        heading: 'Book your first appointment',
        paragraphs: [
          "Contact a doctor, midwife or clinic to start pregnancy care. "
              "Early checks help spot anything that needs attention and give "
              "you a place to ask questions.",
        ],
      ),
      ArticleSection(
        heading: 'Daily basics',
        bullets: [
          "Keep taking folic acid until at least 12 weeks.",
          "Avoid alcohol and smoking. There is no known safe amount of "
              "alcohol in pregnancy.",
          "Check all medicines and supplements with a doctor or pharmacist.",
          "Ask about foods to avoid, such as some unpasteurised cheeses and "
              "undercooked meat.",
          "Keep caffeine low.",
        ],
      ),
      ArticleSection(
        heading: 'Common early feelings',
        paragraphs: [
          "Tiredness, nausea and tender breasts are common in the first "
              "weeks. Small, frequent meals and rest can help. Your care "
              "team can suggest more if nausea is hard to manage.",
        ],
      ),
      ArticleSection(
        heading: "Look after your mind too",
        paragraphs: [
          "Big news can bring mixed feelings. It is normal to feel excited one day and worried the next. Talk to people you trust, and tell your care team if worry or low mood stays with you.",
        ],
        bullets: [
          "Write down your questions before appointments so you don't forget them.",
        ],
      ),
    ],
    doctorNote:
        "Contact a doctor or midwife urgently if you have bleeding, cramping "
        "or severe pain, if you can't keep any food or drink down, or if you "
        "have a high temperature.",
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
    title: 'Why your mood shifts with your cycle',
    category: ArticleCategory.mind,
    summary:
        'Feeling bright one week and flat the next is common. How hormones '
        'may play a part, and ways to be kind to yourself.',
    emoji: 'thinking',
    sections: [
      ArticleSection(
        paragraphs: [
          "Mood is shaped by many things: sleep, stress, relationships, "
              "health and more. Your cycle is one of them. Many people "
              "notice patterns once they start logging how they feel.",
        ],
      ),
      ArticleSection(
        heading: 'A common pattern',
        paragraphs: [
          "Some people feel more energetic and social as oestrogen rises "
              "before ovulation. In the days before a period, as hormones "
              "fall, they may feel more irritable, tearful or anxious. Not "
              "everyone has this pattern, and that is normal too.",
        ],
      ),
      ArticleSection(
        heading: 'Ways to support yourself',
        bullets: [
          "Plan lighter days when you expect to feel low, if you can.",
          "Move your body in a way you enjoy.",
          "Keep regular meals and sleep.",
          "Talk to someone you trust about how you feel.",
          "Log your mood, so you can see whether it follows your cycle.",
        ],
      ),
      ArticleSection(
        heading: 'It is not "just hormones"',
        paragraphs: [
          "Your feelings are real, whatever their cause. If low mood lasts "
              "for most of the month, it may not be linked to your cycle, "
              "and it deserves care in its own right.",
        ],
      ),
      ArticleSection(
        heading: "Talk about it",
        paragraphs: [
          "Telling the people close to you about your pattern can help them understand you better, and can make the harder days feel less lonely.",
        ],
      ),
    ],
    doctorNote:
        "See a doctor if low mood or anxiety lasts more than 2 weeks, if it "
        "makes daily life hard, or if mood swings before your period are "
        "severe. If you have thoughts of harming yourself, contact emergency "
        "services or a crisis line right away.",
    sources: [
      ArticleSource(_nhs, 'PMS (premenstrual syndrome)'),
      ArticleSource(_owh, 'Premenstrual syndrome (PMS)'),
    ],
    related: ['stress-cycle', 'period-pms', 'sleep-cycle'],
  ),
  Article(
    id: 'stress-cycle',
    title: 'Stress and your cycle',
    category: ArticleCategory.mind,
    summary:
        'A stressful month can shift your period. How stress and cycles '
        'connect, and small ways to ease the load.',
    emoji: 'lotus',
    sections: [
      ArticleSection(
        paragraphs: [
          "Exams, a move, a loss or a busy month at work can all show up in "
              "your cycle. A late period after a stressful time is common.",
        ],
      ),
      ArticleSection(
        heading: 'How stress affects your cycle',
        paragraphs: [
          "The brain controls the hormones that trigger ovulation. Ongoing "
              "stress can delay ovulation, which pushes your period later. "
              "Very high stress, together with low food intake or a lot of "
              "exercise, can stop periods for a while.",
        ],
      ),
      ArticleSection(
        heading: 'Small ways to ease stress',
        bullets: [
          "Slow breathing: breathe in for 4, out for 6, for a few minutes.",
          "A short walk outside.",
          "Regular meals and enough sleep.",
          "Saying no to one thing this week.",
          "Talking it through with a friend, family member or professional.",
        ],
      ),
      ArticleSection(
        heading: 'Rule out the obvious first',
        paragraphs: [
          "If your period is late and you have had sex, take a pregnancy "
              "test before putting it down to stress.",
        ],
      ),
      ArticleSection(
        heading: "Notice it in your log",
        paragraphs: [
          "Add a note in your log when a stressful week happens. Later, you can see whether your cycle shifted after it. Patterns like this make your body feel less unpredictable.",
        ],
        bullets: ["Stress can also make PMS and cramps feel stronger."],
      ),
    ],
    doctorNote:
        "See a doctor if your periods stop for 3 months or more and you are "
        "not pregnant, or if stress feels hard to cope with. Support is "
        "available, and asking for it is a strong step.",
    sources: [
      ArticleSource(_nhs, 'Stopped or missed periods'),
      ArticleSource(_mayo, 'Stress management'),
    ],
    related: ['mood-cycle', 'cycle-irregular', 'sleep-cycle'],
  ),

  // ------------------------------------------------------------ nutrition
  Article(
    id: 'iron-periods',
    title: 'Iron, periods and feeling tired',
    category: ArticleCategory.nutrition,
    summary:
        'Monthly bleeding uses up iron. Signs that you may be low and foods '
        'that are rich in it.',
    emoji: 'herb',
    sections: [
      ArticleSection(
        paragraphs: [
          "Iron helps your blood carry oxygen around your body. Each period "
              "uses some of it, and heavy periods are a common reason for "
              "low iron in people who menstruate.",
        ],
      ),
      ArticleSection(
        heading: 'Signs you may be low',
        bullets: [
          "Tiredness and low energy that rest does not fix.",
          "Shortness of breath, or a pounding heartbeat.",
          "Pale skin, headaches or feeling cold.",
        ],
      ),
      ArticleSection(
        heading: 'Foods rich in iron',
        bullets: [
          "Red meat, poultry and fish.",
          "Beans, lentils and chickpeas.",
          "Dark green leafy vegetables.",
          "Iron-fortified breakfast cereals and breads.",
          "Dried fruit, nuts and seeds.",
        ],
      ),
      ArticleSection(
        heading: 'Help your body use it',
        paragraphs: [
          "Vitamin C, found in citrus fruit, peppers and tomatoes, helps the "
              "body absorb iron from plant foods. Tea and coffee can reduce "
              "absorption, so try to have them between meals rather than "
              "with them.",
        ],
      ),
      ArticleSection(
        heading: 'About supplements',
        paragraphs: [
          "Don't start iron tablets without advice. A simple blood test can "
              "show whether you need them, and too much iron can be harmful.",
        ],
      ),
      ArticleSection(
        heading: "Simple meal ideas",
        paragraphs: [
          "A bean chilli with peppers, lentil soup with a squeeze of lemon, or fortified cereal with a glass of orange juice all pair iron with vitamin C.",
        ],
        bullets: [
          "If you eat no meat, plan beans, lentils, tofu and fortified foods into most days.",
        ],
      ),
    ],
    doctorNote:
        "See a doctor if you feel tired all the time, short of breath or "
        "dizzy, or if you have heavy periods. A blood test can check your "
        "iron levels.",
    sources: [
      ArticleSource(_nhs, 'Iron deficiency anaemia'),
      ArticleSource(_mayo, 'Iron deficiency anemia'),
      ArticleSource(_who, 'Anaemia'),
    ],
    related: ['period-heavy', 'move-cycle', 'pregnancy-first-weeks'],
  ),
  Article(
    id: 'move-cycle',
    title: 'Moving with your cycle',
    category: ArticleCategory.nutrition,
    summary:
        'You can exercise during every phase. How to listen to your energy, '
        'and why regular movement may ease period symptoms.',
    emoji: 'tulip',
    sections: [
      ArticleSection(
        paragraphs: [
          "There is no phase of the cycle when you have to stop moving. "
              "Many people find that regular activity helps with cramps, "
              "mood and sleep.",
        ],
      ),
      ArticleSection(
        heading: 'Listen to your energy',
        bullets: [
          "On your period: gentle walks, stretching or yoga may feel best. "
              "Do more if you feel like it.",
          "In the follicular phase: energy often rises, a good time for "
              "something new or more intense.",
          "Before your period: you may prefer steadier, calmer workouts.",
        ],
      ),
      ArticleSection(
        heading: 'How much is good',
        paragraphs: [
          "General advice for adults is at least 150 minutes of moderate "
              "activity a week, such as brisk walking or cycling, plus "
              "muscle-strengthening activity on 2 days. Any movement counts, "
              "and short sessions add up.",
        ],
      ),
      ArticleSection(
        heading: 'Fuel matters',
        paragraphs: [
          "Training hard without eating enough can stop periods. A missing "
              "period in an active person is a signal to slow down and get "
              "checked, not a sign of fitness.",
        ],
      ),
      ArticleSection(
        heading: "Make it enjoyable",
        paragraphs: [
          "The best exercise is the kind you keep doing. Dancing, swimming, walking with a friend or a short home workout all count. On harder days, five minutes of stretching is still a win.",
        ],
      ),
    ],
    doctorNote:
        "See a doctor if your periods stop or become irregular while you "
        "train a lot, if exercise causes chest pain or fainting, or before "
        "starting a new routine if you have a health condition or are "
        "pregnant.",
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
    title: 'Read your cycle calendar',
    category: ArticleCategory.app,
    summary: 'How logged and estimated days show up in Calendar.',
    emoji: 'calendar',
    sections: [
      ArticleSection(
        paragraphs: [
          "Open Calendar and choose a day. The date you record as a period "
              "start anchors your cycle history. The legend distinguishes "
              "logged periods from estimated dates.",
          "Use the year view to jump to an earlier month. Select a past day "
              "to update its entry.",
        ],
      ),
    ],
    related: ['app-journal', 'cycle-normal'],
  ),
  Article(
    id: 'app-low-energy',
    title: 'Make a plan for a low-energy day',
    category: ArticleCategory.app,
    summary: 'Use the energy level on Today to shape a lighter plan.',
    emoji: 'fatigue',
    sections: [
      ArticleSection(
        paragraphs: [
          "On Today, select the energy level that feels right for you. Open "
              "the movement idea to see the steps, or swap it for another "
              "option.",
          "Choose your movement time in Settings. A ten-minute plan is an "
              "option even on days when you usually choose thirty.",
        ],
      ),
    ],
    related: ['move-cycle', 'app-meals'],
  ),
  Article(
    id: 'app-journal',
    title: 'Start a symptom journal',
    category: ArticleCategory.app,
    summary: 'Log moods and symptoms, then look back in Insights.',
    emoji: 'book',
    sections: [
      ArticleSection(
        paragraphs: [
          "Choose a day in Calendar. Record the mood and symptoms you "
              "remember, and add a note if something needs more context.",
          "Open Insights to review your entries together. Recording the "
              "same detail on different days makes it easier to look back "
              "on your experience.",
        ],
      ),
    ],
    related: ['period-pms', 'app-calendar'],
  ),
  Article(
    id: 'app-meals',
    title: 'Pick meals that fit your day',
    category: ArticleCategory.app,
    summary: 'Swap the meal ideas on Today to suit what you have.',
    emoji: 'cravings',
    sections: [
      ArticleSection(
        paragraphs: [
          "Today offers two meal ideas. Tap one to read the preparation "
              "steps, or swap it if you have different ingredients.",
          "In Settings, choose Everything, Vegetarian or Vegan to change "
              "which ideas appear.",
        ],
      ),
    ],
    related: ['iron-periods', 'app-low-energy'],
  ),
];

final Map<String, Article> _byId = {for (final a in articles) a.id: a};

/// The article with [id], or null.
Article? articleById(String id) => _byId[id];

/// Articles in [category], in library order.
List<Article> articlesIn(ArticleCategory category) =>
    articles.where((a) => a.category == category).toList();

/// Related articles that exist, in the order the article lists them.
List<Article> relatedTo(Article article) =>
    article.related.map((id) => _byId[id]).whereType<Article>().toList();
