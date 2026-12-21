import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../widgets/app_components.dart';

class TorromowPage extends StatelessWidget {
  const TorromowPage({super.key});

  static void open() => Get.to<void>(
        () => const TorromowPage(),
        transition: Transition.rightToLeftWithFade,
      );

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: SafeArea(
        child: AppGridBackground(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 110),
            children: [
              AppPageHeader(
                title: 'CISA Torromow'.tr,
                subtitle: 'torromowSubtitle'.tr,
                trailing: Align(
                  alignment: Alignment.centerRight,
                  child: FilledButton.icon(
                    onPressed: Get.back,
                    icon: const Icon(Icons.arrow_back_rounded),
                    label: const Text('Retour'),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              _Section(
                title: 'torromowSection1'.tr,
                entries: const [
                  _Entry('PLEASE DON\'T CHOKE PANDAS', 'Incident response : Plan, Detect & Analyze, Contain & Recover, Post incident.'),
                  _Entry('SDLC : Feasibility → Disposal', 'Feasibility study, requirement definition, system design, development, implementation, post-implementation, disposal.'),
                  _Entry('BCP : Set goals → Maintain', 'Business continuity planning goes from discovery and planning to implementation and maintenance.'),
                ],
              ),
              const SizedBox(height: 16),
              _Section(
                title: 'torromowSection2'.tr,
                entries: const [
                  _Entry('RIOP', 'Types of standards: Regulatory, Industry, Organization, Personal.'),
                  _Entry('CMM', 'Initial, Repeatable, Defined, Managed, Optimized.'),
                  _Entry('CAESM', 'COBIT: cover end-to-end, apply a single framework, enable holistic approach, separate governance from management, meet stakeholder needs.'),
                ],
              ),
              const SizedBox(height: 16),
              _Section(
                title: 'torromowSection3'.tr,
                entries: const [
                  _Entry('AUDIT', 'Assert a claim, Unveil a plan, Determine evidence, Interrogate evidence, Tell the client.'),
                  _Entry('Evidence lifecycle', 'Identification, collection, storage, analysis, post-analysis storage, present, return.'),
                  _Entry('Grading evidence', 'Relevance, independence, competence of provider, objectivity.'),
                ],
              ),
              const SizedBox(height: 16),
              AppSurfaceCard(
                padding: const EdgeInsets.all(18),
                child: Text(
                  'Texte source : cisa-torromow.md',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.title, required this.entries});

  final String title;
  final List<_Entry> entries;

  @override
  Widget build(BuildContext context) {
    return AppSurfaceCard(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 12),
          for (final entry in entries) ...[
            Text(entry.mnemonic, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 4),
            Text(entry.explanation),
            if (entry != entries.last) const SizedBox(height: 12),
          ],
        ],
      ),
    );
  }
}

class _Entry {
  const _Entry(this.mnemonic, this.explanation);

  final String mnemonic;
  final String explanation;
}
