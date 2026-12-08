import 'package:flutter/material.dart';

import '../data.dart' as d;
import '../theme.dart';
import '../widgets/common.dart';

class PersonalProjectsSection extends StatelessWidget {
  final AppTheme t;
  const PersonalProjectsSection({super.key, required this.t});

  @override
  Widget build(BuildContext context) {
    final featured = d.personalProjects.where((p) => p.featured).toList();
    final others = d.personalProjects.where((p) => !p.featured).toList();
    return Section(
      t: t,
      alt: true,
      title: 'Personal Projects',
      subtitle:
          'Products and open-source apps I designed and built end to end',
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        for (final p in featured) ...[
          Reveal(child: _PersonalCard(t: t, p: p, wideAllowed: true)),
          const SizedBox(height: 24),
        ],
        LayoutBuilder(builder: (context, c) {
          final cols = c.maxWidth >= 900 ? 2 : 1;
          return EqualGrid(
              columns: cols,
              spacing: 24,
              runSpacing: 24,
              children: [
                for (var i = 0; i < others.length; i++)
                  Reveal(
                    delayMs: (i % cols) * 100,
                    child: _PersonalCard(t: t, p: others[i]),
                  ),
              ]);
        }),
        const SizedBox(height: 36),
        Center(
          child: Btn(
            t: t,
            label: 'See all on GitHub',
            icon: Icons.open_in_new,
            onTap: () => openUrl(d.githubUrl),
          ),
        ),
      ]),
    );
  }
}

class AiSection extends StatelessWidget {
  final AppTheme t;
  const AiSection({super.key, required this.t});

  @override
  Widget build(BuildContext context) => Section(
        t: t,
        title: 'AI & Machine Learning',
        subtitle:
            'Computer vision, language and generative models, from training to on-device apps',
        child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _Label(t: t, text: 'WHAT I CAN BUILD'),
              const SizedBox(height: 16),
              LayoutBuilder(builder: (context, c) {
                final cols = c.maxWidth >= 1100
                    ? 4
                    : (c.maxWidth >= 640 ? 2 : 1);
                return EqualGrid(
                    columns: cols,
                    spacing: 18,
                    runSpacing: 18,
                    children: [
                      for (var i = 0; i < d.aiCapabilities.length; i++)
                        Reveal(
                          delayMs: (i % cols) * 80,
                          child: _CapabilityTile(t: t, c: d.aiCapabilities[i]),
                        ),
                    ]);
              }),
              const SizedBox(height: 44),
              _Label(t: t, text: 'FEATURED AI PROJECT'),
              const SizedBox(height: 16),
              for (var i = 0; i < d.aiProjects.length; i++) ...[
                if (i > 0) const SizedBox(height: 24),
                Reveal(
                    child: _PersonalCard(
                        t: t, p: d.aiProjects[i], wideAllowed: true)),
              ],
            ]),
      );
}

class _Label extends StatelessWidget {
  final AppTheme t;
  final String text;
  const _Label({required this.t, required this.text});

  @override
  Widget build(BuildContext context) => Row(children: [
        Container(
          width: 28,
          height: 3,
          decoration: BoxDecoration(
            gradient: LinearGradient(colors: [t.accent, t.accentLight]),
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(width: 10),
        Text(text,
            style: t.font(13,
                weight: FontWeight.w800, color: t.textSoft, spacing: 1.6)),
      ]);
}

class _CapabilityTile extends StatefulWidget {
  final AppTheme t;
  final d.AiCapability c;
  const _CapabilityTile({required this.t, required this.c});

  @override
  State<_CapabilityTile> createState() => _CapabilityTileState();
}

class _CapabilityTileState extends State<_CapabilityTile> {
  bool _h = false;

  @override
  Widget build(BuildContext context) {
    final t = widget.t;
    final c = widget.c;
    final cc = t.dark ? c.color : Color.lerp(c.color, Colors.black, 0.45)!;
    return MouseRegion(
      onEnter: (_) => setState(() => _h = true),
      onExit: (_) => setState(() => _h = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        transform: Matrix4.translationValues(0, _h ? -5 : 0, 0),
        decoration: BoxDecoration(
          color: _h ? t.cardHover : t.card,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: _h ? c.color : t.border),
          boxShadow: _h
              ? [
                  BoxShadow(
                      color: c.color.withOpacity(0.25),
                      blurRadius: 28,
                      offset: const Offset(0, 10))
                ]
              : const [],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(15),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            AspectRatio(
              aspectRatio: 5 / 3,
              child: AnimatedScale(
                scale: _h ? 1.05 : 1,
                duration: const Duration(milliseconds: 400),
                curve: Curves.easeOutCubic,
                child: Image.asset(c.asset,
                    fit: BoxFit.cover, filterQuality: FilterQuality.medium),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 16, 18, 18),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(children: [
                      Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                            color: c.color, shape: BoxShape.circle),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(c.title,
                            style: t.font(17, weight: FontWeight.w800)),
                      ),
                    ]),
                    const SizedBox(height: 8),
                    Text(c.detail,
                        style: t.font(13, color: t.textSoft, height: 1.55)),
                    const SizedBox(height: 12),
                    Wrap(spacing: 6, runSpacing: 6, children: [
                      for (final tag in c.tags)
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: c.color.withOpacity(t.dark ? 0.12 : 0.10),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(tag,
                              style: t.font(11.5,
                                  weight: FontWeight.w700, color: cc)),
                        ),
                    ]),
                  ]),
            ),
          ]),
        ),
      ),
    );
  }
}

class _PersonalCard extends StatefulWidget {
  final AppTheme t;
  final d.PersonalProject p;
  final bool wideAllowed; // side-by-side layout on wide screens
  const _PersonalCard(
      {required this.t, required this.p, this.wideAllowed = false});

  @override
  State<_PersonalCard> createState() => _PersonalCardState();
}

class _PersonalCardState extends State<_PersonalCard> {
  bool _h = false;

  void _open(int i) => showImageGallery(
      context, widget.p.name, widget.p.gallery, i, widget.p.color);

  @override
  Widget build(BuildContext context) {
    final t = widget.t;
    final p = widget.p;
    final pc = p.color;

    return MouseRegion(
      onEnter: (_) => setState(() => _h = true),
      onExit: (_) => setState(() => _h = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        transform: Matrix4.translationValues(0, _h ? -4 : 0, 0),
        decoration: BoxDecoration(
          color: _h ? t.cardHover : t.card,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
              color: _h
                  ? pc
                  : (p.featured ? pc.withOpacity(0.45) : t.border)),
          boxShadow: _h || p.featured
              ? [
                  BoxShadow(
                      color: pc.withOpacity(_h ? 0.22 : 0.10),
                      blurRadius: 32,
                      offset: const Offset(0, 12))
                ]
              : const [],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(17),
          child: LayoutBuilder(builder: (context, c) {
            final wide = widget.wideAllowed && c.maxWidth >= 1000;
            if (wide) {
              return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: 11,
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: _Banner(
                                    t: t,
                                    p: p,
                                    hover: _h,
                                    onTap: () => _open(0)),
                              ),
                              const SizedBox(height: 14),
                              _strip(t, p),
                              if (p.agents.isNotEmpty) ...[
                                const SizedBox(height: 22),
                                _agents(t, p),
                              ],
                            ]),
                      ),
                    ),
                    Expanded(
                      flex: 10,
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(8, 26, 28, 26),
                        child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _info(t, p, showAgents: false),
                              const SizedBox(height: 22),
                              _buttons(t, p),
                            ]),
                      ),
                    ),
                  ]);
            }
            return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _Banner(t: t, p: p, hover: _h, onTap: () => _open(0)),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(24, 22, 24, 0),
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _info(t, p, showAgents: true),
                          const SizedBox(height: 18),
                          _strip(t, p),
                        ]),
                  ),
                  if (c.hasBoundedHeight) const Spacer(),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(24, 22, 24, 24),
                    child: _buttons(t, p),
                  ),
                ]);
          }),
        ),
      ),
    );
  }

  Widget _info(AppTheme t, d.PersonalProject p, {required bool showAgents}) {
    final dark = t.dark;
    final pc = p.color;
    final pcText = dark ? pc : Color.lerp(pc, Colors.black, 0.45)!;
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Wrap(
          spacing: 8,
          runSpacing: 8,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            _Chip(
              t: t,
              label: p.category.toUpperCase(),
              color: pcText,
              bg: pc.withOpacity(dark ? 0.14 : 0.12),
            ),
            _Chip(
              t: t,
              label: p.platformLabel ??
                  (p.flutter ? 'FLUTTER' : 'NATIVE ANDROID'),
              icon: p.platformIcon ??
                  (p.flutter ? Icons.flutter_dash : Icons.android),
              color: t.textSoft,
              bg: t.text.withOpacity(0.06),
            ),
          ]),
      const SizedBox(height: 14),
      Text(p.name, style: t.font(24, weight: FontWeight.w800, spacing: -0.3)),
      const SizedBox(height: 4),
      Text(p.headline,
          style: t.font(15, weight: FontWeight.w600, color: pcText)),
      const SizedBox(height: 12),
      Text(p.summary, style: t.font(14, color: t.text, height: 1.6)),
      const SizedBox(height: 16),
      for (final f in p.features)
        Padding(
          padding: const EdgeInsets.only(bottom: 6),
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Padding(
              padding: const EdgeInsets.only(top: 2),
              child: Icon(Icons.check_circle_outline, size: 16, color: pc),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(f,
                  style: t.font(13, color: t.textSoft, height: 1.5)),
            ),
          ]),
        ),
      if (showAgents && p.agents.isNotEmpty) ...[
        const SizedBox(height: 16),
        _agents(t, p),
      ],
      const SizedBox(height: 18),
      Wrap(spacing: 8, runSpacing: 8, children: [
        for (final tag in p.tags) Tag(t: t, label: tag),
      ]),
    ]);
  }

  Widget _agents(AppTheme t, d.PersonalProject p) {
    final good = t.dark ? const Color(0xFF2EE6C5) : const Color(0xFF0A7A63);
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text('AGENTS',
          style: t.font(12,
              weight: FontWeight.w800, color: t.textSoft, spacing: 1.4)),
      const SizedBox(height: 10),
      for (final a in p.agents)
        Container(
          margin: const EdgeInsets.only(bottom: 10),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: t.surface,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
                color: a.live ? good.withOpacity(0.45) : t.border),
          ),
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Icon(
                a.name.startsWith('Android')
                    ? Icons.android
                    : (a.name.startsWith('Windows')
                        ? Icons.desktop_windows_outlined
                        : Icons.phone_iphone),
                size: 20,
                color: a.live ? good : t.textSoft),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(children: [
                      Flexible(
                        child: Text(a.name,
                            style: t.font(14, weight: FontWeight.w700)),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                          color: a.live
                              ? good.withOpacity(0.14)
                              : t.text.withOpacity(0.06),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(a.live ? 'LIVE' : 'PLANNED',
                            style: t.font(10,
                                weight: FontWeight.w800,
                                spacing: 1,
                                color: a.live ? good : t.textSoft)),
                      ),
                    ]),
                    const SizedBox(height: 4),
                    Text(a.detail,
                        style: t.font(12.5, color: t.textSoft, height: 1.5)),
                  ]),
            ),
          ]),
        ),
    ]);
  }

  Widget _strip(AppTheme t, d.PersonalProject p) {
    if (p.thumbAspect > 1) {
      return Row(children: [
        for (var i = 0; i < p.screens.length; i++) ...[
          if (i > 0) const SizedBox(width: 10),
          Expanded(
            child: AspectRatio(
              aspectRatio: p.thumbAspect,
              child: _Thumb(
                t: t,
                asset: p.screen(p.screens[i]),
                accent: p.color,
                onTap: () => _open(i + 1),
              ),
            ),
          ),
        ],
      ]);
    }
    return SizedBox(
      height: 190,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: p.screens.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (context, i) => _Thumb(
          t: t,
          width: 190 * p.thumbAspect,
          asset: p.screen(p.screens[i]),
          accent: p.color,
          onTap: () => _open(i + 1),
        ),
      ),
    );
  }

  Widget _buttons(AppTheme t, d.PersonalProject p) =>
      Wrap(spacing: 12, runSpacing: 12, children: [
        if (p.repo != null)
          Btn(
            t: t,
            filled: true,
            label: 'View code on GitHub',
            icon: Icons.code_rounded,
            onTap: () => openUrl(p.repo!),
          )
        else if (p.demoUrl != null && d.showDemoButtons)
          Btn(
            t: t,
            filled: true,
            label: 'Request a demo',
            icon: Icons.mail_outline,
            onTap: () => openUrl(p.demoUrl!),
          ),
        Btn(
          t: t,
          label: p.thumbAspect > 1 ? 'View gallery' : 'Screenshots',
          icon: Icons.photo_library_outlined,
          onTap: () => _open(1),
        ),
      ]);
}

class _Banner extends StatelessWidget {
  final AppTheme t;
  final d.PersonalProject p;
  final bool hover;
  final VoidCallback onTap;
  const _Banner(
      {required this.t,
      required this.p,
      required this.hover,
      required this.onTap});

  @override
  Widget build(BuildContext context) => MouseRegion(
        cursor: SystemMouseCursors.click,
        child: GestureDetector(
          onTap: onTap,
          child: AspectRatio(
            aspectRatio: 2,
            child: Stack(fit: StackFit.expand, children: [
              AnimatedScale(
                scale: hover ? 1.04 : 1,
                duration: const Duration(milliseconds: 400),
                curve: Curves.easeOutCubic,
                child: Image.asset(p.banner,
                    fit: BoxFit.cover, filterQuality: FilterQuality.medium),
              ),
              Positioned(
                right: 14,
                bottom: 14,
                child: AnimatedOpacity(
                  opacity: hover ? 1 : 0,
                  duration: const Duration(milliseconds: 200),
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.6),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(mainAxisSize: MainAxisSize.min, children: [
                      const Icon(Icons.zoom_out_map,
                          size: 15, color: Colors.white),
                      const SizedBox(width: 6),
                      Text('View gallery',
                          style: t.font(12,
                              weight: FontWeight.w700, color: Colors.white)),
                    ]),
                  ),
                ),
              ),
            ]),
          ),
        ),
      );
}

class _Thumb extends StatefulWidget {
  final AppTheme t;
  final String asset;
  final Color accent;
  final VoidCallback onTap;
  final double? width; // null = fill the parent
  const _Thumb(
      {required this.t,
      required this.asset,
      required this.accent,
      required this.onTap,
      this.width});

  @override
  State<_Thumb> createState() => _ThumbState();
}

class _ThumbState extends State<_Thumb> {
  bool _h = false;

  @override
  Widget build(BuildContext context) => MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _h = true),
        onExit: (_) => setState(() => _h = false),
        child: GestureDetector(
          onTap: widget.onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            width: widget.width,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                  color: _h ? widget.accent : widget.t.border, width: 1.5),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10.5),
              child: Image.asset(widget.asset,
                  fit: BoxFit.cover, filterQuality: FilterQuality.medium),
            ),
          ),
        ),
      );
}

class _Chip extends StatelessWidget {
  final AppTheme t;
  final String label;
  final IconData? icon;
  final Color color;
  final Color bg;
  const _Chip(
      {required this.t,
      required this.label, required this.color, required this.bg, this.icon});

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration:
            BoxDecoration(color: bg, borderRadius: BorderRadius.circular(6)),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          if (icon != null) ...[
            Icon(icon, size: 13, color: color),
            const SizedBox(width: 5),
          ],
          Text(label,
              style: t.font(11,
                  weight: FontWeight.w800, spacing: 1, color: color)),
        ]),
      );
}

// ── Full-screen gallery: banner + every screen, swipe or use arrows ───────
void showImageGallery(BuildContext context, String title, List<String> items,
    int start, Color color) {
  showDialog<void>(
    context: context,
    barrierColor: Colors.black.withOpacity(0.88),
    builder: (_) =>
        _Gallery(title: title, items: items, start: start, color: color),
  );
}

class _Gallery extends StatefulWidget {
  final String title;
  final List<String> items;
  final int start;
  final Color color;
  const _Gallery(
      {required this.title,
      required this.items,
      required this.start,
      required this.color});

  @override
  State<_Gallery> createState() => _GalleryState();
}

class _GalleryState extends State<_Gallery> {
  late final PageController _pc = PageController(initialPage: widget.start);
  late int _i = widget.start;

  @override
  void dispose() {
    _pc.dispose();
    super.dispose();
  }

  void _go(int i) {
    final n = widget.items.length;
    if (i < 0 || i >= n) return;
    _pc.animateToPage(i,
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeOutCubic);
  }

  @override
  Widget build(BuildContext context) {
    final items = widget.items;
    final size = MediaQuery.sizeOf(context);
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: EdgeInsets.zero,
      child: SizedBox(
        width: size.width,
        height: size.height,
        child: Stack(children: [
          Positioned.fill(
            child: GestureDetector(onTap: () => Navigator.of(context).pop()),
          ),
          Column(children: [
            const SizedBox(height: 24),
            Text(widget.title,
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w800)),
            const SizedBox(height: 4),
            Text('${_i + 1} / ${items.length}',
                style: const TextStyle(color: Colors.white70, fontSize: 13)),
            const SizedBox(height: 16),
            Expanded(
              child: PageView.builder(
                controller: _pc,
                itemCount: items.length,
                onPageChanged: (i) => setState(() => _i = i),
                itemBuilder: (_, i) => Padding(
                  padding: EdgeInsets.symmetric(
                      horizontal: size.width > 700 ? 90 : 16),
                  child: Center(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(i == 0 ? 14 : 22),
                      child: InteractiveViewer(
                        maxScale: 3,
                        child: Image.asset(items[i],
                            fit: BoxFit.contain,
                            filterQuality: FilterQuality.high),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            // Dots
            Row(mainAxisAlignment: MainAxisAlignment.center, children: [
              for (var i = 0; i < items.length; i++)
                GestureDetector(
                  onTap: () => _go(i),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    width: i == _i ? 22 : 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: i == _i ? widget.color : Colors.white30,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ),
            ]),
            const SizedBox(height: 24),
          ]),
          if (size.width > 700) ...[
            Positioned(
              left: 20,
              top: 0,
              bottom: 0,
              child: Center(
                child: _NavArrow(
                    icon: Icons.chevron_left,
                    enabled: _i > 0,
                    onTap: () => _go(_i - 1)),
              ),
            ),
            Positioned(
              right: 20,
              top: 0,
              bottom: 0,
              child: Center(
                child: _NavArrow(
                    icon: Icons.chevron_right,
                    enabled: _i < items.length - 1,
                    onTap: () => _go(_i + 1)),
              ),
            ),
          ],
          Positioned(
            top: 16,
            right: 16,
            child: IconButton(
              tooltip: 'Close',
              onPressed: () => Navigator.of(context).pop(),
              icon: const Icon(Icons.close, color: Colors.white, size: 28),
            ),
          ),
        ]),
      ),
    );
  }
}

class _NavArrow extends StatelessWidget {
  final IconData icon;
  final bool enabled;
  final VoidCallback onTap;
  const _NavArrow(
      {required this.icon, required this.enabled, required this.onTap});

  @override
  Widget build(BuildContext context) => AnimatedOpacity(
        opacity: enabled ? 1 : 0.25,
        duration: const Duration(milliseconds: 150),
        child: Material(
          color: Colors.white.withOpacity(0.12),
          shape: const CircleBorder(),
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: enabled ? onTap : null,
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Icon(icon, color: Colors.white, size: 30),
            ),
          ),
        ),
      );
}
