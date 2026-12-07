import 'package:flutter/material.dart';

import '../data.dart' as d;
import '../theme.dart';
import '../widgets/common.dart';

class PersonalProjectsSection extends StatelessWidget {
  final AppTheme t;
  const PersonalProjectsSection({super.key, required this.t});

  @override
  Widget build(BuildContext context) {
    return Section(
      t: t,
      title: 'Personal Projects',
      subtitle:
          'Open-source apps I designed and built end to end: code, tests, CI and visuals, all on GitHub',
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        LayoutBuilder(builder: (context, c) {
          final cols = c.maxWidth >= 900 ? 2 : 1;
          return EqualGrid(
              columns: cols,
              spacing: 24,
              runSpacing: 24,
              children: [
                for (var i = 0; i < d.personalProjects.length; i++)
                  Reveal(
                    delayMs: (i % cols) * 100,
                    child: _PersonalCard(t: t, p: d.personalProjects[i]),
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

class _PersonalCard extends StatefulWidget {
  final AppTheme t;
  final d.PersonalProject p;
  const _PersonalCard({required this.t, required this.p});

  @override
  State<_PersonalCard> createState() => _PersonalCardState();
}

class _PersonalCardState extends State<_PersonalCard> {
  bool _h = false;

  @override
  Widget build(BuildContext context) {
    final t = widget.t;
    final p = widget.p;
    final dark = t.dark;
    final pc = p.color;
    final pcText = dark ? pc : Color.lerp(pc, Colors.black, 0.45)!;

    return MouseRegion(
      onEnter: (_) => setState(() => _h = true),
      onExit: (_) => setState(() => _h = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        transform: Matrix4.translationValues(0, _h ? -4 : 0, 0),
        decoration: BoxDecoration(
          color: _h ? t.cardHover : t.card,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: _h ? pc : t.border),
          boxShadow: _h
              ? [
                  BoxShadow(
                      color: pc.withOpacity(0.22),
                      blurRadius: 32,
                      offset: const Offset(0, 12))
                ]
              : const [],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(17),
          child: LayoutBuilder(builder: (context, c) {
            return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ── Banner ─────────────────────────────────────────────
                  _Banner(
                    t: t,
                    p: p,
                    hover: _h,
                    onTap: () => showImageGallery(context, p.name, p.gallery, 0, p.color),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(24, 22, 24, 0),
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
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
                                  label: p.flutter ? 'FLUTTER' : 'NATIVE ANDROID',
                                  icon: p.flutter
                                      ? Icons.flutter_dash
                                      : Icons.android,
                                  color: t.textSoft,
                                  bg: t.text.withOpacity(0.06),
                                ),
                              ]),
                          const SizedBox(height: 14),
                          Text(p.name,
                              style: t.font(24,
                                  weight: FontWeight.w800, spacing: -0.3)),
                          const SizedBox(height: 4),
                          Text(p.headline,
                              style: t.font(15,
                                  weight: FontWeight.w600, color: pcText)),
                          const SizedBox(height: 12),
                          Text(p.summary,
                              style: t.font(14, color: t.text, height: 1.6)),
                          const SizedBox(height: 16),
                          for (final f in p.features)
                            Padding(
                              padding: const EdgeInsets.only(bottom: 6),
                              child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(top: 2),
                                      child: Icon(Icons.check_circle_outline,
                                          size: 16, color: pc),
                                    ),
                                    const SizedBox(width: 10),
                                    Expanded(
                                      child: Text(f,
                                          style: t.font(13,
                                              color: t.textSoft, height: 1.5)),
                                    ),
                                  ]),
                            ),
                          const SizedBox(height: 18),
                          // ── Screenshot strip ─────────────────────────
                          SizedBox(
                            height: 190,
                            child: ListView.separated(
                              scrollDirection: Axis.horizontal,
                              itemCount: p.screens.length,
                              separatorBuilder: (_, __) =>
                                  const SizedBox(width: 12),
                              itemBuilder: (context, i) => _Thumb(
                                t: t,
                                asset: p.screen(p.screens[i]),
                                accent: pc,
                                onTap: () => showImageGallery(context, p.name, p.gallery, i + 1, p.color),
                              ),
                            ),
                          ),
                          const SizedBox(height: 18),
                          Wrap(spacing: 8, runSpacing: 8, children: [
                            for (final tag in p.tags) Tag(t: t, label: tag),
                          ]),
                        ]),
                  ),
                  if (c.hasBoundedHeight) const Spacer(),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(24, 22, 24, 24),
                    child: Wrap(spacing: 12, runSpacing: 12, children: [
                      Btn(
                        t: t,
                        filled: true,
                        label: 'View code on GitHub',
                        icon: Icons.code_rounded,
                        onTap: () => openUrl(p.repo),
                      ),
                      Btn(
                        t: t,
                        label: 'Screenshots',
                        icon: Icons.photo_library_outlined,
                        onTap: () => showImageGallery(context, p.name, p.gallery, 1, p.color),
                      ),
                    ]),
                  ),
                ]);
          }),
        ),
      ),
    );
  }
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
  const _Thumb(
      {required this.t,
      required this.asset,
      required this.accent,
      required this.onTap});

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
            width: 190 * 414 / 868,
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
