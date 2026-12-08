import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../data.dart' as d;
import '../theme.dart';
import '../widgets/common.dart';

class HeroSection extends StatelessWidget {
  final AppTheme t;
  final VoidCallback onProjects;
  final VoidCallback onContact;
  const HeroSection({
    super.key,
    required this.t,
    required this.onProjects,
    required this.onContact,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final wide = size.width >= 900;
    final pad = hPad(size.width);

    final text = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (d.openToWork) ...[
          _Pill(t: t, label: 'Open to new opportunities'),
          const SizedBox(height: 24),
        ],
        Text("Hi, I'm", style: t.font(20, color: t.textSoft)),
        const SizedBox(height: 4),
        Text(d.name,
            style: t.font(wide ? 76 : 46,
                weight: FontWeight.w800, height: 1.05, spacing: -2)),
        const SizedBox(height: 12),
        Typewriter(
          words: d.roles,
          style: t.font(wide ? 28 : 20,
              weight: FontWeight.w600, color: t.accentText),
        ),
        const SizedBox(height: 18),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: Text(d.tagline,
              style: t.font(17, color: t.textSoft, height: 1.6)),
        ),
        const SizedBox(height: 32),
        Wrap(spacing: 12, runSpacing: 12, children: [
          Btn(
              t: t,
              filled: true,
              label: 'View Projects',
              icon: Icons.rocket_launch_outlined,
              onTap: onProjects),
          Btn(t: t, label: 'Download CV', icon: Icons.download, onTap: openCv),
          Btn(
              t: t,
              label: 'Contact Me',
              icon: Icons.mail_outline,
              onTap: onContact),
        ]),
        const SizedBox(height: 28),
        SocialRow(t: t),
        const SizedBox(height: 40),
        _StatsStrip(t: t),
      ],
    );

    final avatar = _PlatformOrbit(t: t, size: wide ? 300 : 200);

    return Container(
      width: double.infinity,
      constraints: BoxConstraints(minHeight: size.height),
      color: t.bg,
      child: Stack(clipBehavior: Clip.hardEdge, children: [
        Positioned.fill(child: CustomPaint(painter: _DotsPainter(t.border))),
        Positioned(
          top: -140,
          right: -140,
          child: Container(
            width: 560,
            height: 560,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                  colors: [t.accent.withOpacity(0.2), Colors.transparent]),
            ),
          ),
        ),
        Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: kMaxW),
            child: Padding(
              padding: EdgeInsets.fromLTRB(pad, 120, pad, 64),
              child: wide
                  ? Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(flex: 6, child: text),
                        const SizedBox(width: 48),
                        Expanded(
                            flex: 4,
                            child: Center(
                                child: FittedBox(
                                    fit: BoxFit.scaleDown, child: avatar))),
                      ],
                    )
                  : Column(children: [
                      FittedBox(fit: BoxFit.scaleDown, child: avatar),
                      const SizedBox(height: 36),
                      Align(alignment: Alignment.centerLeft, child: text),
                    ]),
            ),
          ),
        ),
      ]),
    );
  }
}

class _Pill extends StatelessWidget {
  final AppTheme t;
  final String label;
  const _Pill({required this.t, required this.label});

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
        decoration: BoxDecoration(
          color: t.accentSoft,
          borderRadius: BorderRadius.circular(30),
          border: Border.all(color: t.accent.withOpacity(0.4)),
        ),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          Container(
            width: 8,
            height: 8,
            decoration: const BoxDecoration(
                color: Color(0xFF2ECC71), shape: BoxShape.circle),
          ),
          const SizedBox(width: 8),
          Text(label,
              style: t.font(13, weight: FontWeight.w600, color: t.accentText)),
        ]),
      );
}

class _StatsStrip extends StatelessWidget {
  final AppTheme t;
  const _StatsStrip({required this.t});

  static const _icons = <IconData>[
    Icons.workspace_premium_outlined,
    Icons.apartment_outlined,
    Icons.shop_outlined,
    Icons.devices_outlined,
  ];

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, c) {
      final cols = c.maxWidth < 560 ? 2 : 4;
      return EqualGrid(columns: cols, spacing: 14, runSpacing: 14, children: [
        for (var i = 0; i < d.stats.length; i++)
          _StatTile(t: t, stat: d.stats[i], icon: _icons[i % _icons.length]),
      ]);
    });
  }
}

/// Set to true to show the small icons on the hero stats.
const _showStatIcons = true;

class _StatTile extends StatefulWidget {
  final AppTheme t;
  final d.Stat stat;
  final IconData icon;
  const _StatTile({required this.t, required this.stat, required this.icon});

  @override
  State<_StatTile> createState() => _StatTileState();
}

class _StatTileState extends State<_StatTile> {
  bool _h = false;

  @override
  Widget build(BuildContext context) {
    final t = widget.t;
    return MouseRegion(
      onEnter: (_) => setState(() => _h = true),
      onExit: (_) => setState(() => _h = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.fromLTRB(18, 16, 16, 16),
        decoration: BoxDecoration(
          color: t.card.withOpacity(0.7),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
              color: _h ? t.accent.withOpacity(0.6) : t.border),
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
            Expanded(
              child: ShaderMask(
                shaderCallback: (r) =>
                    LinearGradient(colors: [t.accent, t.accentLight])
                        .createShader(r),
                child: Text(widget.stat.value,
                    maxLines: 1,
                    style: t.font(30,
                        weight: FontWeight.w800,
                        color: Colors.white,
                        height: 1,
                        spacing: -0.5)),
              ),
            ),
            if (_showStatIcons)
              Icon(widget.icon,
                  size: 20,
                  color: _h ? t.accentText : t.textSoft.withOpacity(0.7)),
          ]),
          const SizedBox(height: 10),
          Container(
            width: 24,
            height: 2,
            decoration: BoxDecoration(
              color: t.accent.withOpacity(0.6),
              borderRadius: BorderRadius.circular(1),
            ),
          ),
          const SizedBox(height: 10),
          Text(widget.stat.label,
              style: t.font(13,
                  weight: FontWeight.w500, color: t.textSoft, height: 1.3)),
        ]),
      ),
    );
  }
}

/// Profile photo with platform badges floating on an orbit ring.
class _PlatformOrbit extends StatefulWidget {
  final AppTheme t;
  final double size; // photo diameter
  const _PlatformOrbit({required this.t, required this.size});

  @override
  State<_PlatformOrbit> createState() => _PlatformOrbitState();
}

class _Platform {
  final String name;
  final Widget Function(double size) icon;
  final Color color;
  const _Platform(this.name, this.icon, this.color);
}

class _PlatformOrbitState extends State<_PlatformOrbit>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
      vsync: this, duration: const Duration(seconds: 6))
    ..repeat();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  List<_Platform> get _platforms => [
        _Platform('Android',
            (s) => FaIcon(FontAwesomeIcons.android, size: s, color: const Color(0xFF3DDC84)),
            const Color(0xFF3DDC84)),
        _Platform('Flutter',
            (s) => FlutterLogo(size: s),
            const Color(0xFF54C5F8)),
        _Platform('iOS',
            (s) => FaIcon(FontAwesomeIcons.apple, size: s, color: widget.t.text),
            widget.t.text),
        _Platform('Windows',
            (s) => FaIcon(FontAwesomeIcons.windows, size: s, color: const Color(0xFF00A4EF)),
            const Color(0xFF00A4EF)),
        _Platform('Linux',
            (s) => FaIcon(FontAwesomeIcons.linux, size: s, color: const Color(0xFFFCC624)),
            const Color(0xFFFCC624)),
        _Platform('Web',
            (s) => FaIcon(FontAwesomeIcons.globe, size: s, color: const Color(0xFF8AB4F8)),
            const Color(0xFF8AB4F8)),
      ];

  @override
  Widget build(BuildContext context) {
    final t = widget.t;
    final photo = widget.size;
    final badge = photo >= 260 ? 54.0 : 42.0;
    final ring = photo / 2 + badge * 0.55; // orbit radius
    final box = (ring + badge / 2 + 8) * 2;
    final center = box / 2;
    final ps = _platforms;

    return SizedBox(
      width: box,
      height: box,
      child: AnimatedBuilder(
        animation: _c,
        builder: (context, _) {
          return Stack(clipBehavior: Clip.none, children: [
            // dashed orbit ring
            Positioned.fill(
              child: CustomPaint(
                painter: _OrbitPainter(
                    radius: ring, color: t.accent.withOpacity(0.35)),
              ),
            ),
            // photo
            Positioned(
              left: center - photo / 2,
              top: center - photo / 2,
              child: _Avatar(t: t, size: photo),
            ),
            // badges
            for (var i = 0; i < ps.length; i++)
              () {
                final angle = -math.pi / 2 + math.pi / 6 + i * 2 * math.pi / ps.length;
                final bob = math.sin(_c.value * 2 * math.pi + i) * 4;
                return Positioned(
                  left: center + ring * math.cos(angle) - badge / 2,
                  top: center + ring * math.sin(angle) - badge / 2 + bob,
                  child: _Badge(t: t, p: ps[i], size: badge),
                );
              }(),
          ]);
        },
      ),
    );
  }
}

class _Badge extends StatefulWidget {
  final AppTheme t;
  final _Platform p;
  final double size;
  const _Badge({required this.t, required this.p, required this.size});

  @override
  State<_Badge> createState() => _BadgeState();
}

class _BadgeState extends State<_Badge> {
  bool _h = false;

  @override
  Widget build(BuildContext context) {
    final t = widget.t;
    final c = widget.p.color;
    return Tooltip(
      message: widget.p.name,
      child: MouseRegion(
        onEnter: (_) => setState(() => _h = true),
        onExit: (_) => setState(() => _h = false),
        child: AnimatedScale(
          scale: _h ? 1.12 : 1,
          duration: const Duration(milliseconds: 180),
          child: Container(
            width: widget.size,
            height: widget.size,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: t.card,
              borderRadius: BorderRadius.circular(widget.size * 0.3),
              border: Border.all(color: c.withOpacity(_h ? 0.9 : 0.35)),
              boxShadow: [
                BoxShadow(
                    color: c.withOpacity(_h ? 0.45 : 0.18),
                    blurRadius: _h ? 22 : 14,
                    offset: const Offset(0, 6)),
              ],
            ),
            child: widget.p.icon(widget.size * 0.42),
          ),
        ),
      ),
    );
  }
}

class _OrbitPainter extends CustomPainter {
  final double radius;
  final Color color;
  _OrbitPainter({required this.radius, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final c = Offset(size.width / 2, size.height / 2);
    final p = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4;
    const dashes = 72;
    for (var i = 0; i < dashes; i++) {
      final a0 = i * 2 * math.pi / dashes;
      final a1 = a0 + math.pi / dashes;
      canvas.drawArc(
          Rect.fromCircle(center: c, radius: radius), a0, a1 - a0, false, p);
    }
  }

  @override
  bool shouldRepaint(_OrbitPainter old) =>
      old.radius != radius || old.color != color;
}

/// Profile photo if assets/images/profile.jpg exists, otherwise initials.
class _Avatar extends StatelessWidget {
  final AppTheme t;
  final double size;
  const _Avatar({required this.t, required this.size});

  @override
  Widget build(BuildContext context) {
    final initialsBox = Container(
      color: t.card,
      alignment: Alignment.center,
      child: Text(d.initials,
          style: t.font(size * 0.34,
              weight: FontWeight.w800, color: t.accentText)),
    );
    return Container(
      width: size,
      height: size,
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
            colors: [t.accent, t.accentLight.withOpacity(0.3)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight),
        boxShadow: [
          BoxShadow(color: t.accent.withOpacity(0.35), blurRadius: 60)
        ],
      ),
      child: ClipOval(
        child: Image.asset(
          'assets/images/profile.jpg',
          fit: BoxFit.cover,
          alignment: const Alignment(0, -0.35),
          errorBuilder: (_, __, ___) => initialsBox,
        ),
      ),
    );
  }
}

class _DotsPainter extends CustomPainter {
  final Color color;
  _DotsPainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()..color = color.withOpacity(0.55);
    for (double x = 18; x < size.width; x += 36) {
      for (double y = 18; y < size.height; y += 36) {
        canvas.drawCircle(Offset(x, y), 1.1, p);
      }
    }
  }

  @override
  bool shouldRepaint(_DotsPainter old) => old.color != color;
}

/// Types each word out, pauses, deletes it, then moves to the next.
class Typewriter extends StatefulWidget {
  final List<String> words;
  final TextStyle style;
  const Typewriter({super.key, required this.words, required this.style});

  @override
  State<Typewriter> createState() => _TypewriterState();
}

class _TypewriterState extends State<Typewriter> {
  Timer? _timer;
  int _word = 0;
  int _chars = 0;
  bool _deleting = false;

  @override
  void initState() {
    super.initState();
    _timer = Timer(const Duration(milliseconds: 500), _tick);
  }

  void _tick() {
    if (!mounted) return;
    final word = widget.words[_word];
    var delay = 70;
    setState(() {
      if (!_deleting) {
        if (_chars < word.length) {
          _chars++;
          delay = 70;
        } else {
          _deleting = true;
          delay = 1500;
        }
      } else {
        if (_chars > 0) {
          _chars--;
          delay = 35;
        } else {
          _deleting = false;
          _word = (_word + 1) % widget.words.length;
          delay = 300;
        }
      }
      _timer = Timer(Duration(milliseconds: delay), _tick);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final shown = widget.words[_word].substring(0, _chars);
    return Text('$shown|',
        maxLines: 1, overflow: TextOverflow.ellipsis, style: widget.style);
  }
}
