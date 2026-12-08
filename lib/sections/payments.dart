import 'package:flutter/material.dart';

import '../data.dart' as d;
import '../theme.dart';
import '../widgets/common.dart';
import 'personal_projects.dart' show showImageGallery;

const _flow = 'assets/images/payments/flow.webp';
const _emv = 'assets/images/payments/emv.webp';
const _gold = Color(0xFFFBBF24);

class PaymentsSection extends StatelessWidget {
  final AppTheme t;
  const PaymentsSection({super.key, required this.t});

  void _open(BuildContext context, int i) => showImageGallery(
      context, 'Payments & EMV Certification', const [_flow, _emv], i, _gold);

  @override
  Widget build(BuildContext context) {
    return Section(
      t: t,
      title: 'Payments & EMV Certification',
      subtitle:
          'Card payments on validators and POS terminals, from secure transaction data to brand certification',
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        // ── End-to-end flow graphic ──────────────────────────────────────
        Reveal(
          child: _ImageCard(
            t: t,
            asset: _flow,
            aspect: 1600 / 560,
            onTap: () => _open(context, 0),
          ),
        ),
        const SizedBox(height: 20),
        // ── Stats ─────────────────────────────────────────────────────────
        LayoutBuilder(builder: (context, c) {
          final cols = c.maxWidth >= 800 ? 4 : 2;
          return EqualGrid(columns: cols, spacing: 14, runSpacing: 14, children: [
            for (final s in d.paymentStats) _Stat(t: t, s: s),
          ]);
        }),
        const SizedBox(height: 36),
        _Label(t: t, text: 'EXPERTISE'),
        const SizedBox(height: 16),
        LayoutBuilder(builder: (context, c) {
          final cols = c.maxWidth >= 1000 ? 3 : (c.maxWidth >= 620 ? 2 : 1);
          return EqualGrid(columns: cols, spacing: 18, runSpacing: 18, children: [
            for (var i = 0; i < d.paymentExpertise.length; i++)
              Reveal(
                delayMs: (i % cols) * 80,
                child: _ExpertiseCard(t: t, e: d.paymentExpertise[i]),
              ),
          ]);
        }),
        const SizedBox(height: 40),
        // ── EMV data + certification journey ──────────────────────────────────
        LayoutBuilder(builder: (context, c) {
          final wide = c.maxWidth >= 1000;
          final emv = _ImageCard(
            t: t,
            asset: _emv,
            aspect: 900 / 680,
            onTap: () => _open(context, 1),
          );
          final cert = _Certification(t: t);
          if (!wide) {
            return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [Reveal(child: emv), const SizedBox(height: 24), Reveal(child: cert)]);
          }
          return Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Expanded(flex: 11, child: Reveal(child: emv)),
            const SizedBox(width: 24),
            Expanded(flex: 10, child: Reveal(delayMs: 100, child: cert)),
          ]);
        }),
      ]),
    );
  }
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
            gradient: const LinearGradient(colors: [_gold, Color(0xFF34E3A0)]),
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(width: 10),
        Text(text,
            style: t.font(13,
                weight: FontWeight.w800, color: t.textSoft, spacing: 1.6)),
      ]);
}

class _ImageCard extends StatefulWidget {
  final AppTheme t;
  final String asset;
  final double aspect;
  final VoidCallback onTap;
  const _ImageCard(
      {required this.t,
      required this.asset,
      required this.aspect,
      required this.onTap});

  @override
  State<_ImageCard> createState() => _ImageCardState();
}

class _ImageCardState extends State<_ImageCard> {
  bool _h = false;

  @override
  Widget build(BuildContext context) => MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _h = true),
        onExit: (_) => setState(() => _h = false),
        child: GestureDetector(
          onTap: widget.onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                  color: _h ? _gold : widget.t.border, width: 1.2),
              boxShadow: [
                BoxShadow(
                    color: _gold.withOpacity(_h ? 0.22 : 0.08),
                    blurRadius: 32,
                    offset: const Offset(0, 12))
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(17),
              child: AspectRatio(
                aspectRatio: widget.aspect,
                child: Image.asset(widget.asset,
                    fit: BoxFit.cover, filterQuality: FilterQuality.high),
              ),
            ),
          ),
        ),
      );
}

class _Stat extends StatelessWidget {
  final AppTheme t;
  final d.Stat s;
  const _Stat({required this.t, required this.s});

  @override
  Widget build(BuildContext context) {
    final gold = t.dark ? _gold : const Color(0xFF9A6A00);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      decoration: BoxDecoration(
        color: t.card,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: _gold.withOpacity(0.3)),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(s.value, style: t.font(26, weight: FontWeight.w800, color: gold)),
        const SizedBox(height: 2),
        Text(s.label, style: t.font(13, color: t.textSoft)),
      ]),
    );
  }
}

class _ExpertiseCard extends StatefulWidget {
  final AppTheme t;
  final d.Expertise e;
  const _ExpertiseCard({required this.t, required this.e});

  @override
  State<_ExpertiseCard> createState() => _ExpertiseCardState();
}

class _ExpertiseCardState extends State<_ExpertiseCard> {
  bool _h = false;

  @override
  Widget build(BuildContext context) {
    final t = widget.t;
    final gold = t.dark ? _gold : const Color(0xFF9A6A00);
    return MouseRegion(
      onEnter: (_) => setState(() => _h = true),
      onExit: (_) => setState(() => _h = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        transform: Matrix4.translationValues(0, _h ? -4 : 0, 0),
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
          color: _h ? t.cardHover : t.card,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: _h ? _gold : t.border),
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: [
                _gold.withOpacity(0.22),
                const Color(0xFF34E3A0).withOpacity(0.16)
              ]),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(widget.e.icon, size: 22, color: gold),
          ),
          const SizedBox(height: 16),
          Text(widget.e.title, style: t.font(17, weight: FontWeight.w800)),
          const SizedBox(height: 8),
          Text(widget.e.detail,
              style: t.font(13.5, color: t.textSoft, height: 1.6)),
        ]),
      ),
    );
  }
}

class _Certification extends StatelessWidget {
  final AppTheme t;
  const _Certification({required this.t});

  @override
  Widget build(BuildContext context) {
    final gold = t.dark ? _gold : const Color(0xFF9A6A00);
    return Container(
      padding: const EdgeInsets.all(26),
      decoration: BoxDecoration(
        color: t.card,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: _gold.withOpacity(0.35)),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('L3 CERTIFICATION',
            style: t.font(12,
                weight: FontWeight.w800, color: gold, spacing: 1.6)),
        const SizedBox(height: 8),
        Text('Mastercard & Visa, end to end',
            style: t.font(22, weight: FontWeight.w800, spacing: -0.3)),
        const SizedBox(height: 8),
        Text(
            'Taking validators and POS terminals through brand Level 3 '
            'certification, with FIME Savvi test tooling.',
            style: t.font(14, color: t.text, height: 1.6)),
        const SizedBox(height: 20),
        for (var i = 0; i < d.certificationSteps.length; i++)
          _Step(
            t: t,
            n: i + 1,
            e: d.certificationSteps[i],
            last: i == d.certificationSteps.length - 1,
          ),
        const SizedBox(height: 18),
        Text('TOOLS & STANDARDS',
            style: t.font(12,
                weight: FontWeight.w800, color: t.textSoft, spacing: 1.4)),
        const SizedBox(height: 10),
        Wrap(spacing: 8, runSpacing: 8, children: [
          for (final tool in d.paymentTools) Tag(t: t, label: tool),
        ]),
      ]),
    );
  }
}

class _Step extends StatelessWidget {
  final AppTheme t;
  final int n;
  final d.Expertise e;
  final bool last;
  const _Step(
      {required this.t, required this.n, required this.e, required this.last});

  @override
  Widget build(BuildContext context) => Stack(children: [
        if (!last)
          Positioned(
            left: 14,
            top: 34,
            bottom: 0,
            child: Container(width: 2, color: _gold.withOpacity(0.3)),
          ),
        Padding(
          padding: EdgeInsets.only(bottom: last ? 0 : 18),
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Container(
              width: 30,
              height: 30,
              alignment: Alignment.center,
              decoration: const BoxDecoration(
                gradient: LinearGradient(colors: [_gold, Color(0xFF34E3A0)]),
                shape: BoxShape.circle,
              ),
              child: Text('$n',
                  style: t.font(13,
                      weight: FontWeight.w800,
                      color: const Color(0xFF0D0C16))),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(e.title,
                          style: t.font(15, weight: FontWeight.w700)),
                      const SizedBox(height: 3),
                      Text(e.detail,
                          style: t.font(13, color: t.textSoft, height: 1.5)),
                    ]),
              ),
            ),
          ]),
        ),
      ]);
}
