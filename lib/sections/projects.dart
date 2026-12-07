import 'package:flutter/material.dart';

import '../data.dart' as d;
import '../theme.dart';
import '../widgets/common.dart';
import 'personal_projects.dart' show showImageGallery;

class ProjectsSection extends StatelessWidget {
  final AppTheme t;
  const ProjectsSection({super.key, required this.t});

  @override
  Widget build(BuildContext context) {
    return Section(
      t: t,
      alt: true,
      title: 'Featured Projects',
      subtitle: 'My work: apps shipped to production',
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Reveal(child: _FlagshipCard(t: t, f: d.pma)),
        const SizedBox(height: 24),
        LayoutBuilder(builder: (context, c) {
          final cols = c.maxWidth >= 900 ? 2 : 1;
          return EqualGrid(
              columns: cols,
              spacing: 24,
              runSpacing: 24,
              children: [
                for (var i = 0; i < d.projects.length; i++)
                  Reveal(
                    delayMs: (i % cols) * 100,
                    child: _ProjectCard(t: t, p: d.projects[i]),
                  ),
              ]);
        }),
        const SizedBox(height: 28),
        Reveal(
          child: Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: t.card,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: t.border),
            ),
            child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 2),
                    child: Icon(Icons.info_outline,
                        size: 18, color: t.textSoft),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(d.projectsDisclaimer,
                        style: t.font(12.5, color: t.textSoft, height: 1.6)),
                  ),
                ]),
          ),
        ),
      ]),
    );
  }
}

class _ProjectCard extends StatelessWidget {
  final AppTheme t;
  final d.Project p;
  const _ProjectCard({required this.t, required this.p});

  @override
  Widget build(BuildContext context) => HoverBox(
        t: t,
        padding: const EdgeInsets.all(26),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            if (p.featured) ...[
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                    color: t.accentSoft, borderRadius: BorderRadius.circular(5)),
                child: Text('FEATURED',
                    style: t.font(11,
                        weight: FontWeight.w800,
                        color: t.accentText,
                        spacing: 1)),
              ),
              const SizedBox(width: 10),
            ],
            Expanded(
              child: Text(p.period, style: t.font(12, color: t.textSoft)),
            ),
          ]),
          const SizedBox(height: 14),
          Text(p.title, style: t.font(22, weight: FontWeight.w800)),
          const SizedBox(height: 4),
          Text(p.org,
              style: t.font(13, weight: FontWeight.w600, color: t.accentText)),
          const SizedBox(height: 16),
          Text('Overview',
              style: t.font(12,
                  weight: FontWeight.w700, color: t.textSoft, spacing: 1)),
          const SizedBox(height: 6),
          Text(p.overview, style: t.font(14, color: t.text, height: 1.6)),
          const SizedBox(height: 16),
          Text('Key Features',
              style: t.font(12,
                  weight: FontWeight.w700, color: t.textSoft, spacing: 1)),
          const SizedBox(height: 8),
          for (final f in p.features)
            Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 2),
                      child: Icon(Icons.check_circle_outline,
                          size: 16, color: t.accent),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(f,
                          style: t.font(13, color: t.textSoft, height: 1.5)),
                    ),
                  ]),
            ),
          const SizedBox(height: 14),
          Wrap(spacing: 8, runSpacing: 8, children: [
            for (final tag in p.tags) Tag(t: t, label: tag),
          ]),
          if (p.playStore != null) ...[
            const SizedBox(height: 20),
            Btn(
              t: t,
              label: 'Play Store',
              icon: Icons.play_arrow_rounded,
              onTap: () => openUrl(p.playStore!),
            ),
          ],
        ]),
      );
}

// ── Flagship card: PMA, full width ─────────────────────────────────────────
class _FlagshipCard extends StatefulWidget {
  final AppTheme t;
  final d.Flagship f;
  const _FlagshipCard({required this.t, required this.f});

  @override
  State<_FlagshipCard> createState() => _FlagshipCardState();
}

class _FlagshipCardState extends State<_FlagshipCard> {
  bool _h = false;

  void _gallery(BuildContext context, int start) => showImageGallery(
      context, widget.f.title, widget.f.gallery, start, widget.t.accent);

  @override
  Widget build(BuildContext context) {
    final t = widget.t;
    final f = widget.f;
    final w = MediaQuery.sizeOf(context).width;
    final pad = w > 700 ? 32.0 : 20.0;

    return MouseRegion(
      onEnter: (_) => setState(() => _h = true),
      onExit: (_) => setState(() => _h = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        decoration: BoxDecoration(
          color: t.card,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: _h ? t.accent : t.accent.withOpacity(0.45)),
          boxShadow: [
            BoxShadow(
                color: t.accent.withOpacity(_h ? 0.25 : 0.12),
                blurRadius: _h ? 40 : 28,
                offset: const Offset(0, 12))
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(19),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            // ── Ecosystem graphic ──────────────────────────────────────────
            MouseRegion(
              cursor: SystemMouseCursors.click,
              child: GestureDetector(
                onTap: () => _gallery(context, 0),
                child: AspectRatio(
                  aspectRatio: 2,
                  child: Image.asset(f.banner,
                      fit: BoxFit.cover, filterQuality: FilterQuality.high),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(pad, 26, pad, pad),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Header: logo + org + badges
                    Row(children: [
                      _Logo(t: t, asset: f.logo),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(f.org,
                                  style: t.font(14,
                                      weight: FontWeight.w700,
                                      color: t.accentText)),
                              const SizedBox(height: 2),
                              Text(f.period,
                                  style: t.font(13, color: t.textSoft)),
                            ]),
                      ),
                      if (w > 600)
                        _Badge(t: t, label: 'FLAGSHIP PROJECT'),
                    ]),
                    const SizedBox(height: 18),
                    Text(f.title,
                        style: t.font(w > 700 ? 30 : 24,
                            weight: FontWeight.w800, spacing: -0.5)),
                    const SizedBox(height: 12),
                    Text(f.overview,
                        style: t.font(15, color: t.text, height: 1.65)),
                    const SizedBox(height: 24),
                    // Stats
                    LayoutBuilder(builder: (context, c) {
                      final cols = c.maxWidth >= 700 ? 4 : 2;
                      return EqualGrid(
                          columns: cols,
                          spacing: 14,
                          runSpacing: 14,
                          children: [
                            for (final s in f.stats) _StatTile(t: t, s: s),
                          ]);
                    }),
                    const SizedBox(height: 28),
                    // Lines / fleet / payments
                    Wrap(spacing: 36, runSpacing: 20, children: [
                      _Group(t: t, label: 'SERVICE LINES', children: [
                        for (final l in f.lines)
                          _Pill(
                              t: t,
                              label: l.name,
                              note: l.note,
                              dot: l.color),
                      ]),
                      _Group(t: t, label: 'BUS FLEET', children: [
                        for (final b in f.fleet)
                          _Pill(t: t, label: b, icon: Icons.directions_bus),
                      ]),
                      _Group(t: t, label: 'PAYMENTS', children: [
                        for (final p in f.payments)
                          _Pill(
                              t: t,
                              label: p,
                              icon: p.contains('L3')
                                  ? Icons.verified
                                  : Icons.credit_card,
                              highlight: p.contains('L3')),
                      ]),
                    ]),
                    const SizedBox(height: 30),
                    Text('PLATFORM COMPONENTS',
                        style: t.font(12,
                            weight: FontWeight.w800,
                            color: t.textSoft,
                            spacing: 1.4)),
                    const SizedBox(height: 14),
                    LayoutBuilder(builder: (context, c) {
                      final cols = c.maxWidth >= 900
                          ? 3
                          : (c.maxWidth >= 560 ? 2 : 1);
                      return EqualGrid(
                          columns: cols,
                          spacing: 16,
                          runSpacing: 16,
                          children: [
                            for (final s in f.subsystems)
                              _SubsystemTile(t: t, s: s),
                          ]);
                    }),
                    if (f.photos.isNotEmpty) ...[
                      const SizedBox(height: 24),
                      SizedBox(
                        height: 160,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemCount: f.photos.length,
                          separatorBuilder: (_, __) =>
                              const SizedBox(width: 12),
                          itemBuilder: (context, i) => MouseRegion(
                            cursor: SystemMouseCursors.click,
                            child: GestureDetector(
                              onTap: () => _gallery(context, i + 1),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: Image.asset(f.photos[i],
                                    fit: BoxFit.cover),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                    const SizedBox(height: 24),
                    Wrap(spacing: 8, runSpacing: 8, children: [
                      for (final tag in f.tags) Tag(t: t, label: tag),
                    ]),
                    const SizedBox(height: 24),
                    Wrap(spacing: 12, runSpacing: 12, children: [
                      Btn(
                        t: t,
                        filled: true,
                        label: 'Play Store',
                        icon: Icons.play_arrow_rounded,
                        onTap: () => openUrl(f.playStore),
                      ),
                      Btn(
                        t: t,
                        label: 'View architecture',
                        icon: Icons.hub_outlined,
                        onTap: () => _gallery(context, 0),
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

/// PITB logo if assets/images/pitb_logo.png exists, otherwise a text badge.
class _Logo extends StatelessWidget {
  final AppTheme t;
  final String asset;
  const _Logo({required this.t, required this.asset});

  @override
  Widget build(BuildContext context) => Container(
        width: 56,
        height: 56,
        padding: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: t.border),
        ),
        child: Image.asset(
          asset,
          fit: BoxFit.contain,
          errorBuilder: (_, __, ___) => Center(
            child: Text('PITB',
                style: t.font(14,
                    weight: FontWeight.w800,
                    color: const Color(0xFF0B6B3A),
                    spacing: 0.5)),
          ),
        ),
      );
}

class _Badge extends StatelessWidget {
  final AppTheme t;
  final String label;
  const _Badge({required this.t, required this.label});

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: [t.accent, t.accentLight]),
          borderRadius: BorderRadius.circular(6),
        ),
        child: Text(label,
            style: t.font(11,
                weight: FontWeight.w800, color: t.onAccent, spacing: 1.2)),
      );
}

class _StatTile extends StatelessWidget {
  final AppTheme t;
  final d.Stat s;
  const _StatTile({required this.t, required this.s});

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
        decoration: BoxDecoration(
          color: t.accentSoft,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: t.accent.withOpacity(0.25)),
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(s.value,
              style: t.font(28, weight: FontWeight.w800, color: t.accentText)),
          const SizedBox(height: 2),
          Text(s.label, style: t.font(13, color: t.textSoft)),
        ]),
      );
}

class _Group extends StatelessWidget {
  final AppTheme t;
  final String label;
  final List<Widget> children;
  const _Group({required this.t, required this.label, required this.children});

  @override
  Widget build(BuildContext context) =>
      Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
        Text(label,
            style: t.font(12,
                weight: FontWeight.w800, color: t.textSoft, spacing: 1.4)),
        const SizedBox(height: 10),
        Wrap(spacing: 8, runSpacing: 8, children: children),
      ]);
}

class _Pill extends StatelessWidget {
  final AppTheme t;
  final String label;
  final String? note;
  final Color? dot;
  final IconData? icon;
  final bool highlight;
  const _Pill(
      {required this.t,
      required this.label,
      this.note,
      this.dot,
      this.icon,
      this.highlight = false});

  @override
  Widget build(BuildContext context) {
    final good = t.dark ? const Color(0xFF66FFBC) : const Color(0xFF0A7A4B);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: highlight ? good.withOpacity(0.12) : t.surface,
        borderRadius: BorderRadius.circular(9),
        border: Border.all(
            color: highlight ? good.withOpacity(0.5) : t.border),
      ),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        if (dot != null) ...[
          Container(
              width: 10,
              height: 10,
              decoration: BoxDecoration(
                  color: dot, borderRadius: BorderRadius.circular(3))),
          const SizedBox(width: 8),
        ],
        if (icon != null) ...[
          Icon(icon, size: 15, color: highlight ? good : t.textSoft),
          const SizedBox(width: 7),
        ],
        Text(label,
            style: t.font(14,
                weight: FontWeight.w700, color: highlight ? good : t.text)),
        if (note != null) ...[
          const SizedBox(width: 7),
          Text(note!, style: t.font(12, color: t.textSoft)),
        ],
      ]),
    );
  }
}

class _SubsystemTile extends StatelessWidget {
  final AppTheme t;
  final d.Subsystem s;
  const _SubsystemTile({required this.t, required this.s});

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: t.surface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: t.border),
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                  color: t.accentSoft, borderRadius: BorderRadius.circular(10)),
              child: Icon(s.icon, size: 20, color: t.accentText),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(s.title,
                  style: t.font(15, weight: FontWeight.w700, height: 1.3)),
            ),
          ]),
          const SizedBox(height: 12),
          for (final p in s.points)
            Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 3),
                      child: Icon(Icons.check_circle_outline,
                          size: 14, color: t.accent),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(p,
                          style: t.font(13, color: t.textSoft, height: 1.5)),
                    ),
                  ]),
            ),
        ]),
      );
}
