import 'package:phosphor_icons/phosphor_icons.dart';

import 'package:flutter/material.dart';

import 'package:cycle_app/core/theme/app_theme.dart';

const _guides = [
  (
    topic: 'Cycle journal',
    title: 'Read your cycle calendar',
    image: 'empty_calendar',
    color: Color(0xfffce6ec),
    text:
        'Open Calendar and choose a day. The date you record as a period start anchors your cycle history. The legend distinguishes logged periods from estimated dates.\n\nUse the year view to jump to an earlier month. Select a past day to update its entry.',
  ),
  (
    topic: 'Daily routine',
    title: 'Make a plan for a low-energy day',
    image: 'empty_chat',
    color: Color(0xffffebdf),
    text:
        'On Today, select the energy level that feels right for you. Open the movement idea to see the steps, or swap it for another option.\n\nChoose your movement time in Settings. A ten-minute plan is an option even on days when you usually choose thirty.',
  ),
  (
    topic: 'Your patterns',
    title: 'Start a symptom journal',
    image: 'empty_insights',
    color: Color(0xffeee8f4),
    text:
        'Choose a day in Calendar. Record the mood and symptoms you remember, and add a note if something needs more context.\n\nOpen Insights to review your entries together. Recording the same detail on different days makes it easier to look back on your experience.',
  ),
  (
    topic: 'Food ideas',
    title: 'Pick meals that fit your day',
    image: 'onboarding_ready',
    color: Color(0xfff8eadf),
    text:
        'Today offers two meal ideas. Tap one to read the preparation steps, or swap it if you have different ingredients.\n\nIn Settings, choose Everything, Vegetarian or Vegan to change which ideas appear.',
  ),
];

class AdviceScreen extends StatefulWidget {
  const AdviceScreen({super.key});

  @override
  State<AdviceScreen> createState() => _AdviceScreenState();
}

class _AdviceScreenState extends State<AdviceScreen> {
  String query = '';
  @override
  Widget build(BuildContext context) {
    final matches = _guides.where(
      (guide) => '${guide.topic} ${guide.title} ${guide.text}'
          .toLowerCase()
          .contains(query.trim().toLowerCase()),
    );

    return ListView(
      padding: EdgeInsets.fromLTRB(20, 24, 20, AppDims.bottomReserve(context)),
      children: [
        Text('Daily advice', style: AppText.headline),
        const SizedBox(height: 20),
        TextField(
          decoration: const InputDecoration(
            prefixIcon: Icon(PhosphorIconsRegular.magnifyingGlass),
            hintText: 'Search advice',
          ),
          onChanged: (value) => setState(() => query = value),
        ),
        const SizedBox(height: 16),
        if (matches.isEmpty)
          const Text('No matching guides. Try a different word.'),
        for (final guide in matches)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Material(
              color: guide.color,
              borderRadius: BorderRadius.circular(18),
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute<void>(
                    builder: (context) => Scaffold(
                      backgroundColor: AppColors.cream,
                      appBar: AppBar(title: Text(guide.topic)),
                      body: Center(
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 560),
                          child: ListView(
                            padding: const EdgeInsets.all(24),
                            children: [
                              Container(
                                height: 200,
                                decoration: BoxDecoration(
                                  color: guide.color,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Image.asset(
                                  'assets/images/${guide.image}.png',
                                ),
                              ),
                              const SizedBox(height: 24),
                              Text(guide.title, style: AppText.headline),
                              const SizedBox(height: 18),
                              Text(
                                guide.text,
                                style: AppText.body.copyWith(height: 1.65),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(guide.topic, style: AppText.caption),
                            const SizedBox(height: 8),
                            Text(guide.title, style: AppText.titleSmall),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      Image.asset(
                        'assets/images/${guide.image}.png',
                        height: 88,
                        width: 78,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
