import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// How an [Ix] icon is drawn (DESIGN.md 43).
enum IxStyle {
  /// Line, stroke 1.5. The default.
  linear,

  /// Filled. Selected states (tab bar), filled period drops.
  bold,

  /// Two-tone: base at 40 % opacity. Marks on soft discs.
  bulk,
}

/// An SVG icon from `assets/icons/<style>/<name>.svg`: Iconsax (MIT) plus
/// health icons drawn for Petaly on the same grid. See
/// `assets/icons/README.md`. The constants below are generated from the
/// files (one per icon).
@immutable
class Ix {
  const Ix(this.name, {this.style = IxStyle.linear, this.mirror = false});
  const Ix.bold(this.name, {this.mirror = false}) : style = IxStyle.bold;
  const Ix.bulk(this.name, {this.mirror = false}) : style = IxStyle.bulk;

  final String name;
  final IxStyle style;

  /// Flip in right-to-left languages (arrows, chevrons).
  final bool mirror;

  Ix get asLinear => Ix(name, mirror: mirror);
  Ix get asBold => Ix.bold(name, mirror: mirror);
  Ix get asBulk => Ix.bulk(name, mirror: mirror);

  /// Icons drawn for Petaly have no bold file; they fall back to bulk.
  static const _drawn = {
    'baby',
    'bandaid',
    'bed',
    'bike',
    'brain',
    'cookie',
    'emoji_angry',
    'emoji_anxious',
    'fire',
    'flower',
    'fork_knife',
    'leaf',
    'pill',
    'scale',
    'spiral',
    'test_tube',
    'thermometer',
    'toilet',
    'walk',
    'waves',
    'wine',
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

  static const activity = Ix('activity');
  static const addCircle = Ix('add_circle');
  static const airplane = Ix('airplane');
  static const apple = Ix('apple');
  static const arrowDown = Ix('arrow_down');
  static const arrowLeft = Ix('arrow_left', mirror: true);
  static const arrowRight = Ix('arrow_right', mirror: true);
  static const arrowUp = Ix('arrow_up');
  static const baby = Ix('baby');
  static const bandaid = Ix('bandaid');
  static const batteryFull = Ix('battery_full');
  static const batteryLow = Ix('battery_low');
  static const bed = Ix('bed');
  static const bike = Ix('bike');
  static const blend = Ix('blend');
  static const book = Ix('book');
  static const bookmark = Ix('bookmark');
  static const brain = Ix('brain');
  static const cake = Ix('cake');
  static const calendar = Ix('calendar');
  static const calendarAdd = Ix('calendar_add');
  static const calendarCheck = Ix('calendar_check');
  static const calendarDay = Ix('calendar_day');
  static const calendarDots = Ix('calendar_dots');
  static const calendarEdit = Ix('calendar_edit');
  static const call = Ix('call');
  static const camera = Ix('camera');
  static const card = Ix('card');
  static const chart = Ix('chart');
  static const check = Ix('check');
  static const checkCircle = Ix('check_circle');
  static const chevronDown = Ix('chevron_down');
  static const chevronLeft = Ix('chevron_left', mirror: true);
  static const chevronRight = Ix('chevron_right', mirror: true);
  static const chevronUp = Ix('chevron_up');
  static const clock = Ix('clock');
  static const close = Ix('close');
  static const closeCircle = Ix('close_circle');
  static const cloud = Ix('cloud');
  static const cloudCheck = Ix('cloud_check');
  static const cloudError = Ix('cloud_error');
  static const cloudSync = Ix('cloud_sync');
  static const code = Ix('code');
  static const coffee = Ix('coffee');
  static const colorfilter = Ix('colorfilter');
  static const cookie = Ix('cookie');
  static const crown = Ix('crown');
  static const document = Ix('document');
  static const documentPlain = Ix('document_plain');
  static const download = Ix('download');
  static const drop = Ix('drop');
  static const dropSparkle = Ix('drop_sparkle');
  static const dumbbell = Ix('dumbbell');
  static const edit = Ix('edit');
  static const emojiAngry = Ix('emoji_angry');
  static const emojiAnxious = Ix('emoji_anxious');
  static const emojiCalm = Ix('emoji_calm');
  static const emojiHappy = Ix('emoji_happy');
  static const emojiSad = Ix('emoji_sad');
  static const export = Ix('export');
  static const eye = Ix('eye');
  static const eyeSlash = Ix('eye_slash');
  static const fire = Ix('fire');
  static const flash = Ix('flash');
  static const flower = Ix('flower');
  static const forbidden = Ix('forbidden');
  static const forkKnife = Ix('fork_knife');
  static const gallery = Ix('gallery');
  static const gift = Ix('gift');
  static const google = Ix('google');
  static const graph = Ix('graph');
  static const heart = Ix('heart');
  static const heartAdd = Ix('heart_add');
  static const heartSlash = Ix('heart_slash');
  static const home = Ix('home');
  static const hospital = Ix('hospital');
  static const hourglass = Ix('hourglass');
  static const info = Ix('info');
  static const journal = Ix('journal');
  static const key = Ix('key');
  static const lamp = Ix('lamp');
  static const leaf = Ix('leaf');
  static const link = Ix('link');
  static const lock = Ix('lock');
  static const logout = Ix('logout');
  static const lovely = Ix('lovely');
  static const menu = Ix('menu');
  static const message = Ix('message');
  static const messageCircle = Ix('message_circle');
  static const microphone = Ix('microphone');
  static const minus = Ix('minus');
  static const moon = Ix('moon');
  static const more = Ix('more');
  static const music = Ix('music');
  static const note = Ix('note');
  static const notification = Ix('notification');
  static const notificationBing = Ix('notification_bing');
  static const notificationSlash = Ix('notification_slash');
  static const party = Ix('party');
  static const people = Ix('people');
  static const pill = Ix('pill');
  static const plus = Ix('plus');
  static const profile = Ix('profile');
  static const pulse = Ix('pulse');
  static const record = Ix('record');
  static const refresh = Ix('refresh');
  static const ruler = Ix('ruler');
  static const scale = Ix('scale');
  static const search = Ix('search');
  static const send = Ix('send');
  static const setting = Ix('setting');
  static const share = Ix('share');
  static const shieldCheck = Ix('shield_check');
  static const shieldSlash = Ix('shield_slash');
  static const sms = Ix('sms');
  static const snow = Ix('snow');
  static const sparkle = Ix('sparkle');
  static const spiral = Ix('spiral');
  static const star = Ix('star');
  static const sun = Ix('sun');
  static const sunrise = Ix('sunrise');
  static const swap = Ix('swap');
  static const testTube = Ix('test_tube');
  static const thermometer = Ix('thermometer');
  static const timer = Ix('timer');
  static const toilet = Ix('toilet');
  static const translate = Ix('translate');
  static const trash = Ix('trash');
  static const tree = Ix('tree');
  static const trendUp = Ix('trend_up');
  static const undo = Ix('undo', mirror: true);
  static const unlock = Ix('unlock');
  static const upload = Ix('upload');
  static const user = Ix('user');
  static const verify = Ix('verify');
  static const walk = Ix('walk');
  static const warning = Ix('warning');
  static const waves = Ix('waves');
  static const wind = Ix('wind');
  static const wine = Ix('wine');
  static const woman = Ix('woman');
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
