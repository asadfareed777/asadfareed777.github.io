import 'package:flutter/material.dart';

import '../data.dart' as d;
import '../theme.dart';
import '../widgets/common.dart';

class EducationSection extends StatelessWidget {
  final AppTheme t;
  const EducationSection({super.key, required this.t});

  @override
  Widget build(BuildContext context) {
    return Section(
      t: t,
      alt: true,
      title: 'Education',
      subtitle: 'Academic background',
      child: LayoutBuilder(builder: (context, c) {
        final cols = c.maxWidth >= 900 ? 3 : (c.maxWidth >= 600 ? 2 : 1);
        return EqualGrid(columns: cols, children: [
          for (final e in d.education)
            Reveal(
              child: _Card(
                t: t,
                icon: Icons.school_outlined,
                title: e.degree,
                subtitle: e.school,
                trailing: e.note == null ? e.year : '${e.year} · ${e.note}',
              ),
            ),
        ]);
      }),
    );
  }
}

class TrainingSection extends StatelessWidget {
  final AppTheme t;
  const TrainingSection({super.key, required this.t});

  @override
  Widget build(BuildContext context) {
    return Section(
      t: t,
      title: 'Training, Certifications & Awards',
      subtitle: 'Professional training, certifications and recognition',
      child: LayoutBuilder(builder: (context, c) {
        final cols = c.maxWidth >= 900 ? 3 : (c.maxWidth >= 600 ? 2 : 1);
        Widget cert(d.Cert c) => Reveal(
              child: _Card(
                t: t,
                icon: Icons.verified_outlined,
                title: c.title,
                subtitle: c.issuer.isEmpty ? 'Certification' : c.issuer,
                trailing: c.image != null ? 'Tap to view certificate' : null,
                onTap: c.image == null
                    ? null
                    : () => _showCert(context, c.image!, c.title),
              ),
            );
        Widget award(d.Award a) => Reveal(
              child: _Card(
                t: t,
                icon: Icons.emoji_events_outlined,
                title: a.title,
                subtitle: a.subtitle,
                trailing: a.image != null ? 'Tap to view certificate' : null,
                onTap: a.image == null
                    ? null
                    : () => _showCert(context, a.image!, a.title, pdf: a.pdf),
              ),
            );
        // Items with a certificate image first (PCI DSS, then Tech Innovator), then the rest.
        return EqualGrid(columns: cols, children: [
          for (final c in d.certifications.where((c) => c.image != null)) cert(c),
          for (final a in d.awards.where((a) => a.image != null)) award(a),
          for (final c in d.certifications.where((c) => c.image == null)) cert(c),
          for (final a in d.awards.where((a) => a.image == null)) award(a),
        ]);
      }),
    );
  }
}

class _Card extends StatelessWidget {
  final AppTheme t;
  final IconData icon;
  final String title;
  final String subtitle;
  final String? trailing;
  final VoidCallback? onTap;
  const _Card({
    required this.t,
    required this.icon,
    required this.title,
    required this.subtitle,
    this.trailing,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) => HoverBox(
        t: t,
        onTap: onTap,
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
                color: t.accentSoft, borderRadius: BorderRadius.circular(12)),
            child: Icon(icon, color: t.accentText),
          ),
          const SizedBox(height: 16),
          Text(title, style: t.font(16, weight: FontWeight.w700, height: 1.3)),
          const SizedBox(height: 6),
          Text(subtitle, style: t.font(14, color: t.textSoft, height: 1.5)),
          if (trailing != null) ...[
            const SizedBox(height: 12),
            Text(trailing!,
                style: t.font(13, weight: FontWeight.w600, color: t.accentText)),
          ],
        ]),
      );
}

void _showCert(BuildContext context, String asset, String title,
    {String? pdf}) {
  showDialog<void>(
    context: context,
    builder: (_) => Dialog(
      backgroundColor: Colors.black87,
      insetPadding: const EdgeInsets.all(20),
      child: Stack(children: [
        InteractiveViewer(
          maxScale: 4,
          child: Image.asset(asset, fit: BoxFit.contain),
        ),
        if (pdf != null)
          Positioned(
            top: 4,
            left: 4,
            child: TextButton.icon(
              onPressed: () =>
                  openUrl(Uri.base.resolve('assets/$pdf').toString()),
              icon: const Icon(Icons.picture_as_pdf_outlined,
                  color: Colors.white),
              label: const Text('Download PDF',
                  style: TextStyle(color: Colors.white)),
            ),
          ),
        Positioned(
          top: 4,
          right: 4,
          child: IconButton(
            tooltip: 'Close',
            onPressed: () => Navigator.of(context).pop(),
            icon: const Icon(Icons.close, color: Colors.white),
          ),
        ),
      ]),
    ),
  );
}
