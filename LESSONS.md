# Lessons

2026-12-07 - A calendar assertion could not reach a lazily built summary through nested scrolling - Give the widget test enough viewport height when checking summary visibility across modes.
2026-12-07 - Calendar summary test scrolled the hidden Today tab instead of the calendar - Scope scroll finders to the active screen when tabs keep their widgets mounted.
2026-12-07 - A calendar surface redesign broke a test tied to a specific card widget - Assert that the grid and legend share the named calendar surface rather than its implementation type.
2026-12-07 - Adding a program hero moved the back button above the test viewport - Scroll navigation controls into view before tapping them in long pages.
2026-12-07 - Concurrent Flutter test runs collided while signing a shared native asset - Run visual and full Flutter tests sequentially in the same checkout.
2026-12-07 - Editing a test while the previous suite was still running caused a stale compiler snapshot to fail - Let test runs finish before changing source or tests, then start a fresh run.
2026-12-07 - iOS launch timed out while Xcode read build settings under heavy load - Check xcodebuild directly and allow it to finish before retrying the simulator build.
2026-12-07 - Settings tests could not load illustrations created after the test run started - Add all assets before starting Flutter tests so the asset bundle includes them.

2026-12-04 - Bicubic resizing introduced partial alpha at an opaque app icon's edges - Export launcher icons to an RGB canvas and check alpha after resizing.

One line per rule, newest at the top. Format: date - what went wrong - the rule.

2026-12-01 - Flutter on Windows rejects the iOS simulator build command - Validate iOS native plugins on macOS/Codemagic; Windows analysis and widget tests cannot replace that build.

2026-12-01 - Adding the Premium section pushed Reminders below the lazy Settings viewport and broke its test - Scroll to each Settings row before asserting or interacting with it.

2026-12-01 - Windows had Flutter 3.41.4 and pub get failed the Dart SDK constraint - Verify the pinned Flutter version before resolving packages; use an isolated SDK rather than lowering project constraints.

2026-12-01 - pumpAndSettle hung with a focused TextField under GlassHost (the caret repaints the glass every frame) - In tests, end text entry with testTextInput.receiveAction(TextInputAction.next) before settling.
2026-12-01 - Onboarding tests timed out: an endlessly repeating float animation never lets pumpAndSettle finish - Decorative animations stop after a few rounds (repeat(count:)); only the AI thinking dots may loop forever.
2026-12-01 - A test failed to compile: CupertinoActivityIndicator / CupertinoPageTransitionsBuilder are not exported by material.dart in Flutter 3.44 - Import package:flutter/cupertino.dart (with `show`) whenever a file uses a Cupertino class.
2026-11-28 - A Material chip came out 42 high instead of 40 (its border adds to the size) and a title + date Row overflowed - Pin component heights with SizedBox and measure them in a widget test; put a text pair that can grow in a Wrap, not a Row.
2026-11-28 - Onboarding grew taller and the test could not find a button below the fold (ListView builds lazily) - Use tester.scrollUntilVisible() before finding any widget that may sit below the first screen.
2026-11-28 - Widget test tapped a button at the edge of a scroll view and missed - Call tester.ensureVisible() and pumpAndSettle() before tapping inside a scrollable screen.

<!-- Example:
2027-01-12 - Apple rejected the build: the paywall hid the price - Show the full price and period next to every plan.
-->
- Run the Supabase CLI with `</dev/null` and never pipe `supabase migration new`: it hangs waiting for input (cost 14 min). macOS has no `timeout` command.
- Check a new plugin's Android needs (compileSdk, AGP) before adding it: flutter_local_notifications 23 needs AGP 9.1 + SDK 37, so we pinned 22. Run `flutter build apk --debug` and `flutter build ios --simulator` after adding any plugin; analyze and tests don't catch native build failures.
- Changing how period days are stored: every saveLog caller must keep the period (a mood saved without flow must never erase it). Test the direct callers (onboarding first log, Today), not only the day sheet.
- Arrow and chevron icons mirror themselves in RTL (Ix.mirror). Never pick chevronLeft/chevronRight by text direction: it mirrors twice and the arrow points the wrong way in Arabic.
- A widget test that opens a glass sheet needs `MaterialApp(builder: (c, child) => GlassHost(child: child!))`, and must unfocus a TextField before `pumpAndSettle` (it never settles under GlassHost).
- In widget tests on Today, `tester.ensureVisible` can leave a card under the tab bar, so the tap misses silently. Use `Scrollable.ensureVisible(tester.element(f), alignment: 0.5)`, and pass `scrollable: find.byType(Scrollable).first` to `scrollUntilVisible` (Today has horizontal lists).
- Never animate a decoration with an overshooting curve (easeOutBack, elastic): the shadow lerp goes past 1, the blur turns negative and the user gets the red screen. This reached the simulator. Overshoot only scales (AnimatedScale). `test/smoke_frames_test.dart` checks every frame of the main flows; extend it with each new screen.
- Never call an AppState setter (anything that notifies) from initState or build: it throws "setState() called during build". Use `addPostFrameCallback`. Caught by `test/threads_test.dart` before it reached the user.
- Supabase free plan: email templates cannot be changed (config push returns 400) without custom SMTP. Use the default magic link + a deep link, or add SMTP first. Always `config pull` then `config diff` before `config push`: the local config.jsonc was far from the real project.
- health 13.3.2+ (Health Connect 1.2 alpha) needs AGP 9.1 + compileSdk 37; health 13.2.x needs win32 5, so share_plus stays on 12. Before adding a plugin, check its Android client library version and its transitive win32 / device_info_plus constraints, then build both platforms.
- A bottom bar pinned under a scroll view must unpin (move into the scroll) on short screens and large text, or the scroll area collapses. Test the screen at 320x568 with text scale 2 (`test/premium_screen_test.dart`). Never put a Row of fixed-width pieces (title + badge) in a card: use Wrap.
- 2026-12-04 - A new avatar key format (`avatar_N` portraits) crashed the Today avatar, which still read every key as an emoji asset - Grep every reader of a stored value before adding a new kind of value (`test/avatars_test.dart`).
- 2026-12-04 - `flutter_launcher_icons` rewrote unrelated `ASSETCATALOG_COMPILER_*` settings in project.pbxproj and minified Contents.json - After running it, keep only the PNGs: `git checkout` the pbxproj and Contents.json.
- When a feature moves behind Premium, tests that walk it must load a premium FakeBillingService and call refreshBilling(); add a test for the locked state too.
- Type-check Edge Functions (npx -y deno@latest check index.ts) before every deploy: a name clash (ctx) passed review but failed to boot in production.
- Fade painted art by baking alpha into the asset, never with a ShaderMask over an Image: it made pumpAndSettle time out across widget_test.dart (27 failures).
- Asset tests must check the exact path the code loads (extension included); advice_photos_test kept passing on stale .png files after the switch to .webp.
- An SVG icon must not stretch to its parent: LumaIcon centres itself at its own size like Icon, or icons in fixed discs blow up.
- Compare stored values with the keys they are saved under (moods are lowercase: 'energetic'), and render a logged state in the visual check; a capitalised key silently never matched.
- Before a redesign moves a label into a tile, a toggle or a row, grep test/ for the old text and update those finders in the same change.
- When a style change writes labels in capitals (overlines), update every test finder that matched the old casing in the same change.
- Gemma 4 (ask function): put rules, app guide and her data in ONE short system message; split system messages get ignored and long rule lists make it think until max_tokens with no answer.
- Never put SelectableText inside a scrolling list: it takes the vertical drag, so a long AI answer can't be scrolled. Use Text inside one SelectionArea, and open a new answer at its first line.
- A once-per-launch gate on the paywall hid every Premium button after the first close: release such gates when the screen closes, and test the second tap.
- Tests that pick a calendar day must scroll only vertically (ensureVisible also pages the month view and breaks on some weekdays).
