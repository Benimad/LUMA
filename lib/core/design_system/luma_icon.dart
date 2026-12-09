import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// How an [Ix] icon is drawn (DESIGN.md 43).
enum IxStyle {
  /// Line, stroke 1.5. The default.
  linear,

  /// Filled. Selected states (tab bar).
  bold,

  /// Two-tone: base at 40 % opacity. Feature marks on soft discs.
  bulk,
}

/// An SVG icon from `assets/icons/<style>/<name>.svg`: Iconsax (MIT) plus a
/// few health icons drawn for Petaly on the same grid. See
/// `assets/icons/README.md`.
@immutable
class Ix {
  const Ix(this.name, {this.style = IxStyle.linear, this.mirror = false});

  final String name;
  final IxStyle style;

  /// Flip in right-to-left languages (arrows, chevrons).
  final bool mirror;

  Ix get linear => Ix(name, mirror: mirror);
  Ix get bold => Ix(name, style: IxStyle.bold, mirror: mirror);
  Ix get bulk => Ix(name, style: IxStyle.bulk, mirror: mirror);

  /// Icons drawn for Petaly have no bold file; they fall back to bulk.
  static const _drawn = {
    'flower', 'pill', 'test_tube', 'baby', 'bandaid', 'walk', 'bed', //
    'thermometer', 'leaf', 'waves', 'cookie', 'emoji_angry', //
    'emoji_anxious', 'scale', 'fork_knife',
  };

  String get asset {
    final s = style == IxStyle.bold && _drawn.contains(name)
        ? IxStyle.bulk
        : style;
    return 'assets/icons/${s.name}/$name.svg';
  }

  @override
  bool operator ==(Object other) =>
      other is Ix && other.name == name && other.style == style;

  @override
  int get hashCode => Object.hash(name, style);

  @override
  String toString() => 'Ix($name, ${style.name})';

  // Navigation and actions.
  static const chevronRight = Ix('chevron_right', mirror: true);
  static const chevronLeft = Ix('chevron_left', mirror: true);
  static const chevronDown = Ix('chevron_down');
  static const arrowRight = Ix('arrow_right', mirror: true);
  static const arrowUp = Ix('arrow_up');
  static const plus = Ix('plus');
  static const minus = Ix('minus');
  static const check = Ix('check');
  static const checkCircle = Ix('check_circle');
  static const close = Ix('close');
  static const edit = Ix('edit');
  static const trash = Ix('trash');
  static const swap = Ix('swap');
  static const refresh = Ix('refresh');
  static const search = Ix('search');
  static const send = Ix('send');
  static const more = Ix('more');

  // Tabs and screens.
  static const home = Ix('home');
  static const calendar = Ix('calendar');
  static const calendarCheck = Ix('calendar_check');
  static const calendarEdit = Ix('calendar_edit');
  static const chart = Ix('chart');
  static const trendUp = Ix('trend_up');
  static const book = Ix('book');
  static const journal = Ix('journal');
  static const message = Ix('message');
  static const messageCircle = Ix('message_circle');
  static const notification = Ix('notification');
  static const user = Ix('user');
  static const profile = Ix('profile');
  static const info = Ix('info');
  static const lock = Ix('lock');
  static const unlock = Ix('unlock');
  static const shieldCheck = Ix('shield_check');

  // Cycle, body, mood.
  static const drop = Ix('drop');
  static const dropSparkle = Ix('drop_sparkle');
  static const sparkle = Ix('sparkle');
  static const heart = Ix('heart');
  static const lovely = Ix('lovely');
  static const flower = Ix('flower');
  static const pill = Ix('pill');
  static const testTube = Ix('test_tube');
  static const bandaid = Ix('bandaid');
  static const walk = Ix('walk');
  static const bed = Ix('bed');
  static const scale = Ix('scale');
  static const forkKnife = Ix('fork_knife');
  static const thermometer = Ix('thermometer');
  static const moon = Ix('moon');
  static const sun = Ix('sun');
  static const flash = Ix('flash');
  static const pulse = Ix('pulse');
  static const woman = Ix('woman');
  static const emojiHappy = Ix('emoji_happy');
  static const emojiCalm = Ix('emoji_calm');
  static const emojiSad = Ix('emoji_sad');
  static const emojiAnxious = Ix('emoji_anxious');
  static const emojiAngry = Ix('emoji_angry');
}

/// Draws an [Ix] in one colour (the bulk base keeps its 40 %). Size and
/// colour default to the surrounding [IconTheme], like [Icon].
class LumaIcon extends StatelessWidget {
  const LumaIcon(
    this.icon, {
    super.key,
    this.size,
    this.color,
    this.semanticLabel,
  });

  final Ix icon;
  final double? size;
  final Color? color;

  /// Read by screen readers; without it the icon is decorative.
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final theme = IconTheme.of(context);
    final s = size ?? theme.size ?? 24;
    final c = color ?? theme.color ?? const Color(0xFF000000);
    Widget pic = SvgPicture.asset(
      icon.asset,
      width: s,
      height: s,
      colorFilter: ColorFilter.mode(c, BlendMode.srcIn),
      excludeFromSemantics: true,
    );
    if (icon.mirror && Directionality.of(context) == TextDirection.rtl) {
      pic = Transform.flip(flipX: true, child: pic);
    }
    // Like Icon: keep its own size and sit centred when the parent forces
    // a bigger box (a 58 pt disc), instead of stretching to fill it.
    pic = Center(
      widthFactor: 1,
      heightFactor: 1,
      child: SizedBox.square(dimension: s, child: pic),
    );
    return semanticLabel == null
        ? ExcludeSemantics(child: pic)
        : Semantics(label: semanticLabel, image: true, child: pic);
  }
}
