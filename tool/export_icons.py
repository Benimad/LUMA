# Exports Petaly icons into assets/icons/{linear,bold,bulk}.
# Source: the official `iconsax` npm package (MIT, iconsax.io), free set.
# usage: npm pack iconsax && tar xzf iconsax-*.tgz
#        python3 tool/export_icons.py package/dist assets/icons
import json, glob, os, re, sys
dist, out = sys.argv[1], sys.argv[2]
data = {}
for f in glob.glob(os.path.join(dist, 'data', '*.json')):
    data.update(json.load(open(f)))

# Petaly name -> Iconsax free name (named by what the drawing shows).
MAP = {
  # navigation and actions
  'chevron_right': 'arrow-right-02', 'chevron_left': 'arrow-left-02',
  'chevron_down': 'arrow-down-02', 'chevron_up': 'arrow-up-02',
  'arrow_right': 'arrow-right-01', 'arrow_left': 'arrow-left-01',
  'arrow_up': 'arrow-up-01', 'arrow_down': 'arrow-down-01',
  'plus': 'add', 'minus': 'minus', 'add_circle': 'add-circle',
  'check_circle': 'tick-circle', 'close_circle': 'close-circle',
  'verify': 'verify', 'trash': 'trash', 'edit': 'edit-2', 'more': 'more',
  'menu': 'menu', 'search': 'search-normal', 'send': 'send-2',
  'share': 'share', 'export': 'export-arrow-01', 'download': 'document-download',
  'refresh': 'refresh-arrow-01', 'undo': 'rotate-left', 'logout': 'logout-01',
  'setting': 'setting-2', 'home': 'home-2', 'link': 'link',
  # tabs and screens
  'calendar': 'calendar', 'calendar_day': 'calendar-1', 'calendar_dots': 'calendar-2',
  'calendar_check': 'calendar-tick', 'calendar_edit': 'calendar-edit',
  'calendar_add': 'calendar-add', 'chart': 'chart-2', 'trend_up': 'trend-up',
  'graph': 'graph', 'book': 'book-open', 'journal': 'book-saved',
  'note': 'note-text', 'message': 'message-text', 'message_circle': 'message-circle',
  'notification': 'notification', 'notification_bing': 'notification-bing',
  'bookmark': 'bookmark', 'clock': 'clock', 'timer': 'timer', 'hourglass': 'hourglass',
  # cycle, body, mood
  'drop': 'drop', 'drop_sparkle': 'fire', 'sparkle': 'magic-star', 'star': 'star',
  'heart': 'heart', 'heart_add': 'heart-add', 'heart_slash': 'heart-slash',
  'lovely': 'lovely', 'pulse': 'health', 'activity': 'activity', 'woman': 'woman',
  'flash': 'flash', 'moon': 'moon', 'sun': 'sun', 'sunrise': 'sun-fog',
  'snow': 'snow', 'wind': 'wind', 'tree': 'tree', 'dumbbell': 'weight',
  'hospital': 'hospital', 'cake': 'cake', 'coffee': 'coffee', 'music': 'music',
  'lamp': 'lamp-on', 'airplane': 'airplane', 'party': 'party-popper', 'gift': 'gift',
  'emoji_happy': 'emoji-happy', 'emoji_calm': 'emoji-normal', 'emoji_sad': 'emoji-sad',
  'blend': 'blend', 'record': 'record', 'colorfilter': 'colorfilter',
  # privacy, account, data
  'shield_check': 'shield-tick', 'shield_slash': 'shield-slash', 'lock': 'lock',
  'unlock': 'unlock', 'key': 'key', 'eye': 'eye', 'eye_slash': 'eye-slash',
  'user': 'user', 'profile': 'profile-circle', 'crown': 'crown', 'card': 'card',
  'cloud': 'cloud', 'cloud_check': 'cloud-add', 'cloud_sync': 'cloud-change',
  'cloud_error': 'cloud-cross', 'document': 'document-text', 'document_plain': 'document',
  'info': 'info-circle', 'warning': 'danger', 'forbidden': 'forbidden',
  'translate': 'translate', 'sms': 'sms', 'call': 'call', 'code': 'code',
  'battery_low': 'battery-empty-1', 'battery_full': 'battery-full',
  'camera': 'camera', 'gallery': 'gallery', 'microphone': 'microphone-2',
  'apple': 'apple', 'google': 'google', 'ruler': 'ruler',
  'swap': 'swap-horizontal-01', 'people': 'people', 'upload': 'document-upload',
}
STYLES = ['linear', 'bold', 'bulk']

def clean(svg):
    svg = re.sub(r'(fill|stroke)="(?!none)[^"]*"', r'\1="#000000"', svg)
    svg = re.sub(r'<g clip-path="[^"]*">', '', svg, count=1)
    svg = re.sub(r'</g>\s*<defs>.*?</defs>', '', svg, flags=re.S)
    svg = re.sub(r'\s+', ' ', svg).replace('> <', '><').strip()
    return svg + '\n'

def write(style, name, svg):
    d = os.path.join(out, style); os.makedirs(d, exist_ok=True)
    open(os.path.join(d, name + '.svg'), 'w').write(svg)

for name, src in MAP.items():
    for s in STYLES:
        write(s, name, clean(data[src][s]))

# Derived: close (add turned 45 degrees), check (tick without the circle).
for s in STYLES:
    a = clean(data['add'][s])
    a = re.sub(r'(<svg[^>]*>)(.*)(</svg>)', r'\1<g transform="rotate(45 12 12)">\2</g>\3', a, flags=re.S)
    write(s, 'close', a)
tick = clean(data['tick-circle']['linear'])
paths = re.findall(r'<path[^>]*/>', tick)
check_path = paths[-1]
for s in STYLES:
    write(s, 'check', '<svg width="24" height="24" viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">'
          + check_path.replace('stroke-width="1.5"', 'stroke-width="2"' if s == 'bold' else 'stroke-width="1.5"') + '</svg>\n')

for s_ in STYLES:
    b = clean(data['notification'][s_])
    slash = '<path d="M3 3L21 21" stroke="#000000" stroke-width="1.5" stroke-linecap="round"/>'
    write(s_, 'notification_slash', b.replace('</svg>', slash + '</svg>'))

# Petaly icons missing from Iconsax free, drawn on the same grid:
# 24 px, stroke 1.5, round caps and joins. Linear and bulk (0.4 base).
S = 'stroke="#000000" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round"'
F = 'fill="#000000"'
O = 'fill="#000000" opacity="0.4"'
FAINT = ' opacity="0.4"'
def svg(body):
    return ('<svg width="24" height="24" viewBox="0 0 24 24" fill="none" '
            'xmlns="http://www.w3.org/2000/svg">' + body + '</svg>\n')
petals = ''.join(f'<ellipse cx="12" cy="6.3" rx="2.7" ry="3.6" transform="rotate({k*72} 12 12)" {{X}}/>' for k in range(5))
face = 'M9 22H15C20 22 22 20 22 15V9C22 4 20 2 15 2H9C4 2 2 4 2 9V15C2 20 4 22 9 22Z'
CUSTOM = {
  'flower': (petals.replace('{X}', S) + f'<circle cx="12" cy="12" r="2.2" {S}/>',
             petals.replace('{X}', O) + f'<circle cx="12" cy="12" r="2.6" {F}/>'),
  'pill': (f'<g transform="rotate(45 12 12)"><rect x="8.25" y="2.75" width="7.5" height="18.5" rx="3.75" {S}/><path d="M8.25 12H15.75" {S}/></g>',
           f'<g transform="rotate(45 12 12)"><path d="M8.25 12V6.5A3.75 3.75 0 0 1 15.75 6.5V12Z" {O}/><path d="M8.25 12H15.75V17.5A3.75 3.75 0 0 1 8.25 17.5Z" {F}/></g>'),
  'test_tube': (f'<path d="M8 2.75H16" {S}/><path d="M9.5 2.75V17.75A2.5 2.5 0 0 0 14.5 17.75V2.75" {S}/><path d="M9.5 11.5H14.5" {S}/>',
                f'<path d="M9.5 2.75H14.5V17.75A2.5 2.5 0 0 1 9.5 17.75Z" {O}/><path d="M9.5 11.5H14.5V17.75A2.5 2.5 0 0 1 9.5 17.75Z" {F}/><path d="M8 2.75H16" {S}/>'),
  'baby': (f'<circle cx="12" cy="13" r="8.25" {S}/><path d="M12 4.75C11 3.75 11.6 2.5 12.8 2.75C13.7 2.95 13.8 4 13.1 4.4" {S}/><circle cx="9" cy="12.5" r="0.9" {F}/><circle cx="15" cy="12.5" r="0.9" {F}/><path d="M9.75 16C11 17.2 13 17.2 14.25 16" {S}/>',
           f'<circle cx="12" cy="13" r="9" {O}/><path d="M12 4.75C11 3.75 11.6 2.5 12.8 2.75C13.7 2.95 13.8 4 13.1 4.4" {S}/><circle cx="9" cy="12.5" r="1.1" {F}/><circle cx="15" cy="12.5" r="1.1" {F}/><path d="M9.75 16C11 17.2 13 17.2 14.25 16" {S}/>'),
  'bandaid': (f'<g transform="rotate(-45 12 12)"><rect x="2.25" y="7.75" width="19.5" height="8.5" rx="4.25" {S}/><path d="M9 7.75V16.25M15 7.75V16.25" {S}/></g><circle cx="11" cy="11" r="0.6" {F}/><circle cx="13" cy="13" r="0.6" {F}/>',
              f'<g transform="rotate(-45 12 12)"><rect x="2.25" y="7.75" width="19.5" height="8.5" rx="4.25" {O}/><rect x="9" y="7.75" width="6" height="8.5" {F}/></g>'),
  'walk': (f'<circle cx="13.25" cy="4.25" r="1.75" {S}/><path d="M12.75 8.25L10.75 13.75L13.75 16.25L14.75 21.25" {S}/><path d="M10.75 13.75L9.25 17.25L6.75 21.25" {S}/><path d="M7.75 11L11.5 8.5L14.75 9.75L16.75 12.75" {S}/>',
           f'<ellipse cx="12" cy="21.5" rx="7" ry="1.2" {O}/><circle cx="13.25" cy="4.25" r="2" {F}/><path d="M12.75 8.25L10.75 13.75L13.75 16.25L14.75 20.5" {S}/><path d="M10.75 13.75L9.25 17.25L6.75 20.5" {S}/><path d="M7.75 11L11.5 8.5L14.75 9.75L16.75 12.75" {S}/>'),
  'bed': (f'<path d="M2.75 5.5V19.25M2.75 15.25H21.25V19.25" {S}/><path d="M10.5 15.25V8.75H18.25C19.9 8.75 21.25 10.1 21.25 11.75V15.25" {S}/><rect x="5" y="10" width="3.5" height="3" rx="1.5" {S}/>',
          f'<path d="M10.5 8.75H18.25C19.9 8.75 21.25 10.1 21.25 11.75V15.25H10.5Z" {O}/><rect x="5" y="10" width="3.5" height="3" rx="1.5" {F}/><path d="M2.75 5.5V19.25M2.75 15.25H21.25V19.25" {S}/>'),
  'thermometer': (f'<path d="M10 14.9V5A2 2 0 0 1 14 5V14.9A3.75 3.75 0 1 1 10 14.9Z" {S}/><path d="M12 17V9.5" {S}/><path d="M17 6H19M17 9H19" {S}/>',
                  f'<path d="M10 14.9V5A2 2 0 0 1 14 5V14.9A3.75 3.75 0 1 1 10 14.9Z" {O}/><circle cx="12" cy="17.75" r="2.25" {F}/><path d="M12 17V9.5" {S}/><path d="M17 6H19M17 9H19" {S}/>'),
  'leaf': (f'<path d="M4.75 19.25C4.75 10.5 10 4.75 20 4.25C19.5 14 14 19.25 4.75 19.25Z" {S}/><path d="M4.75 19.25L13 11" {S}/>',
           f'<path d="M4.75 19.25C4.75 10.5 10 4.75 20 4.25C19.5 14 14 19.25 4.75 19.25Z" {O}/><path d="M4.75 19.25L13 11" {S}/>'),
  'waves': (''.join(f'<path d="M2.75 {y}C4.25 {y-1.5} 5.75 {y-1.5} 7.25 {y}S10.25 {y+1.5} 11.75 {y}S14.75 {y-1.5} 16.25 {y}S19.25 {y+1.5} 20.75 {y}" {S}/>' for y in (7, 12, 17)),
            ''.join(f'<path d="M2.75 {y}C4.25 {y-1.5} 5.75 {y-1.5} 7.25 {y}S10.25 {y+1.5} 11.75 {y}S14.75 {y-1.5} 16.25 {y}S19.25 {y+1.5} 20.75 {y}" {S}{FAINT if y != 12 else ""}/>' for y in (7, 12, 17))),
  'cookie': (f'<circle cx="12" cy="12" r="9.25" {S}/>' + ''.join(f'<circle cx="{x}" cy="{y}" r="1" {F}/>' for x, y in ((9, 8.5), (15, 9.5), (9.5, 14.5), (15, 15.25))),
             f'<circle cx="12" cy="12" r="10" {O}/>' + ''.join(f'<circle cx="{x}" cy="{y}" r="1.25" {F}/>' for x, y in ((9, 8.5), (15, 9.5), (9.5, 14.5), (15, 15.25)))),
  'scale': (f'<rect x="2.75" y="2.75" width="18.5" height="18.5" rx="5" {S}/><path d="M7.75 10.25A4.5 4.5 0 0 1 16.25 10.25Z" {S}/><path d="M12 10.25L13.25 8" {S}/>',
            f'<rect x="2.75" y="2.75" width="18.5" height="18.5" rx="5" {O}/><path d="M7.75 10.25A4.5 4.5 0 0 1 16.25 10.25Z" {F}/>'),
  'fork_knife': (f'<path d="M6.75 2.75V8.25A2.25 2.25 0 0 0 11.25 8.25V2.75M9 2.75V21.25" {S}/><path d="M17.25 21.25V2.75C15.25 3.75 14 6.25 14 9.75V13.25H17.25" {S}/>',
                 f'<path d="M17.25 2.75C15.25 3.75 14 6.25 14 9.75V13.25H17.25Z" {O}/><path d="M6.75 2.75V8.25A2.25 2.25 0 0 0 11.25 8.25V2.75M9 2.75V21.25M17.25 21.25V2.75" {S}/>'),
  'brain': (f'<path d="M12 5C10.75 3.25 7.5 3.5 7.25 6C5.25 6.25 4.25 8.25 5.25 10C4 11.25 4.25 13.75 6 14.5C5.75 16.75 7.75 18.5 9.75 17.75C10.25 19.25 11.25 19.75 12 19.25" {S}/><path d="M12 5C13.25 3.25 16.5 3.5 16.75 6C18.75 6.25 19.75 8.25 18.75 10C20 11.25 19.75 13.75 18 14.5C18.25 16.75 16.25 18.5 14.25 17.75C13.75 19.25 12.75 19.75 12 19.25" {S}/><path d="M12 5V19.25M8.5 9.5C9.5 9.5 10.25 10.25 10.25 11.25M15.5 9.5C14.5 9.5 13.75 10.25 13.75 11.25" {S}/>',
            f'<path d="M12 5C10.75 3.25 7.5 3.5 7.25 6C5.25 6.25 4.25 8.25 5.25 10C4 11.25 4.25 13.75 6 14.5C5.75 16.75 7.75 18.5 9.75 17.75C10.25 19.25 11.25 19.75 12 19.25C12.75 19.75 13.75 19.25 14.25 17.75C16.25 18.5 18.25 16.75 18 14.5C19.75 13.75 20 11.25 18.75 10C19.75 8.25 18.75 6.25 16.75 6C16.5 3.5 13.25 3.25 12 5Z" {O}/><path d="M12 5V19.25M8.5 9.5C9.5 9.5 10.25 10.25 10.25 11.25M15.5 9.5C14.5 9.5 13.75 10.25 13.75 11.25" {S}/>'),
  'spiral': (f'<path d="M12 12.75A0.75 0.75 0 0 1 11.25 12A1.5 1.5 0 0 1 12.75 10.5A2.25 2.25 0 0 1 15 12.75A3 3 0 0 1 12 15.75A3.75 3.75 0 0 1 8.25 12A4.5 4.5 0 0 1 12.75 7.5A5.25 5.25 0 0 1 18 12.75A6 6 0 0 1 12 18.75A6.75 6.75 0 0 1 5.25 12A7.5 7.5 0 0 1 12.75 4.5" {S}/>',
             f'<circle cx="12" cy="12" r="9.5" {O}/><path d="M12 12.75A0.75 0.75 0 0 1 11.25 12A1.5 1.5 0 0 1 12.75 10.5A2.25 2.25 0 0 1 15 12.75A3 3 0 0 1 12 15.75A3.75 3.75 0 0 1 8.25 12A4.5 4.5 0 0 1 12.75 7.5A5.25 5.25 0 0 1 18 12.75A6 6 0 0 1 12 18.75" {S}/>'),
  'fire': (f'<path d="M12 21.25C8.4 21.25 5.5 18.55 5.5 15C5.5 11.5 8 9.75 9 7C10.5 8.25 11 9.75 11 11.25C12 10.5 12.75 8.75 12.75 6.5C15.75 8.5 18.5 12 18.5 15C18.5 18.55 15.6 21.25 12 21.25Z" {S}/><path d="M12 21.25C10.35 21.25 9.25 20 9.25 18.5C9.25 16.75 10.75 15.75 11.25 14.25C12.75 15.25 14.75 16.75 14.75 18.5C14.75 20 13.65 21.25 12 21.25Z" {S}/>',
           f'<path d="M12 21.25C8.4 21.25 5.5 18.55 5.5 15C5.5 11.5 8 9.75 9 7C10.5 8.25 11 9.75 11 11.25C12 10.5 12.75 8.75 12.75 6.5C15.75 8.5 18.5 12 18.5 15C18.5 18.55 15.6 21.25 12 21.25Z" {O}/><path d="M12 21.25C10.35 21.25 9.25 20 9.25 18.5C9.25 16.75 10.75 15.75 11.25 14.25C12.75 15.25 14.75 16.75 14.75 18.5C14.75 20 13.65 21.25 12 21.25Z" {F}/>'),
  'toilet': (f'<rect x="5.75" y="2.75" width="7" height="6" rx="1.75" {S}/><path d="M4.75 11.25H19.25C19.25 14.75 16.75 17.25 13.5 17.75L14.25 21.25H8.25L9 17.5C6.5 16.75 4.75 14.25 4.75 11.25Z" {S}/>',
             f'<rect x="5.75" y="2.75" width="7" height="6" rx="1.75" {F}/><path d="M4.75 11.25H19.25C19.25 14.75 16.75 17.25 13.5 17.75L14.25 21.25H8.25L9 17.5C6.5 16.75 4.75 14.25 4.75 11.25Z" {O}/>'),
  'wine': (f'<path d="M7.75 2.75H16.25L16.9 8.1A4.95 4.95 0 0 1 7.1 8.1Z" {S}/><path d="M12 13V21.25M8.75 21.25H15.25M7.4 6.5H16.6" {S}/>',
           f'<path d="M7.4 6.5H16.6L16.9 8.1A4.95 4.95 0 0 1 7.1 8.1Z" {F}/><path d="M7.75 2.75H16.25L16.6 6.5H7.4Z" {O}/><path d="M12 13V21.25M8.75 21.25H15.25" {S}/>'),
  'bike': (f'<circle cx="6" cy="16.25" r="3.5" {S}/><circle cx="18" cy="16.25" r="3.5" {S}/><path d="M6 16.25L9.5 9.25H15.5L18 16.25M9.5 9.25L12.25 16.25L15.5 9.25M8.25 6.75H11" {S}/>',
           f'<circle cx="6" cy="16.25" r="3.5" {O}/><circle cx="18" cy="16.25" r="3.5" {O}/><path d="M6 16.25L9.5 9.25H15.5L18 16.25M9.5 9.25L12.25 16.25L15.5 9.25M8.25 6.75H11" {S}/>'),
  'emoji_angry': (f'<path d="{face}" {S}/><path d="M7 8L10.5 9.5M17 8L13.5 9.5" {S}/><path d="M8.5 16.75C10.5 14.75 13.5 14.75 15.5 16.75" {S}/>',
                  f'<path d="{face}" {O}/><path d="M7 8L10.5 9.5M17 8L13.5 9.5" {S}/><path d="M8.5 16.75C10.5 14.75 13.5 14.75 15.5 16.75" {S}/>'),
  'emoji_anxious': (f'<path d="{face}" {S}/><path d="M7 9.25L10.5 7.75M17 9.25L13.5 7.75" {S}/><path d="M7.5 16C8.25 15 9 15 9.75 16S11.25 17 12 16S13.5 15 14.25 16S15.75 17 16.5 16" {S}/>',
                    f'<path d="{face}" {O}/><path d="M7 9.25L10.5 7.75M17 9.25L13.5 7.75" {S}/><path d="M7.5 16C8.25 15 9 15 9.75 16S11.25 17 12 16S13.5 15 14.25 16S15.75 17 16.5 16" {S}/>'),
}
for name, (lin, bulk) in CUSTOM.items():
    write('linear', name, svg(lin))
    write('bulk', name, svg(bulk))
print(len(MAP) + 2, 'Iconsax icons x3 styles,', len(CUSTOM), 'Petaly icons (linear + bulk)')
