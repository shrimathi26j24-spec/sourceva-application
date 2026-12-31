import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:sourceva/data/reference_materials_data.dart';
import 'package:sourceva/services/external_link_service.dart';
import 'package:sourceva/utils/app_colors.dart';
import 'package:sourceva/utils/responsive.dart';
import 'package:sourceva/widgets/responsive_layout.dart';

/// Searchable library of definitions, government terminology, verification
/// guidelines, FAQs, and official government portal links with copy support.
class ReferenceMaterialsScreen extends StatefulWidget {
  const ReferenceMaterialsScreen({super.key});

  @override
  State<ReferenceMaterialsScreen> createState() =>
      _ReferenceMaterialsScreenState();
}

class _ReferenceMaterialsScreenState extends State<ReferenceMaterialsScreen> {
  final TextEditingController _searchController = TextEditingController();
  final ExternalLinkService _linkService = const ExternalLinkService();
  String _selectedSection = 'All';
  String _query = '';

  String get _normalizedQuery => _query.trim().toLowerCase();

  bool _showSection(String section) {
    return _selectedSection == 'All' || _selectedSection == section;
  }

  List<GlossaryEntry> _filterGlossary(List<GlossaryEntry> items) {
    if (_normalizedQuery.isEmpty) {
      return items;
    }
    return items.where((item) {
      return item.term.toLowerCase().contains(_normalizedQuery) ||
          item.definition.toLowerCase().contains(_normalizedQuery);
    }).toList();
  }

  List<String> get _filteredGuidelines {
    if (_normalizedQuery.isEmpty) {
      return ReferenceMaterialsData.verificationGuidelines;
    }
    return ReferenceMaterialsData.verificationGuidelines
        .where((g) => g.toLowerCase().contains(_normalizedQuery))
        .toList();
  }

  List<FaqEntry> get _filteredFaqs {
    if (_normalizedQuery.isEmpty) {
      return ReferenceMaterialsData.faqs;
    }
    return ReferenceMaterialsData.faqs.where((faq) {
      return faq.question.toLowerCase().contains(_normalizedQuery) ||
          faq.answer.toLowerCase().contains(_normalizedQuery);
    }).toList();
  }

  List<OfficialLinkEntry> get _filteredLinks {
    if (_normalizedQuery.isEmpty) {
      return ReferenceMaterialsData.officialLinks;
    }
    return ReferenceMaterialsData.officialLinks.where((link) {
      return link.title.toLowerCase().contains(_normalizedQuery) ||
          link.organization.toLowerCase().contains(_normalizedQuery) ||
          link.url.toLowerCase().contains(_normalizedQuery) ||
          link.region.toLowerCase().contains(_normalizedQuery) ||
          link.purpose.toLowerCase().contains(_normalizedQuery);
    }).toList();
  }

  Future<void> _copyUrl(String url) async {
    await Clipboard.setData(ClipboardData(text: url));
    if (!mounted) {
      return;
    }
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('Copied $url'),
          duration: const Duration(seconds: 2),
        ),
      );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final spacing = Responsive.cardSpacing(context);

    final definitions = _filterGlossary(ReferenceMaterialsData.definitions);
    final terminology = _filterGlossary(
      ReferenceMaterialsData.governmentTerminology,
    );
    final guidelines = _filteredGuidelines;
    final faqs = _filteredFaqs;
    final links = _filteredLinks;

    final hasAnyResult = (_showSection('Definitions') && definitions.isNotEmpty) ||
        (_showSection('Terminology') && terminology.isNotEmpty) ||
        (_showSection('Guidelines') && guidelines.isNotEmpty) ||
        (_showSection('FAQs') && faqs.isNotEmpty) ||
        (_showSection('Official Links') && links.isNotEmpty);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Reference Materials'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: ResponsiveContainer(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Search bar
                TextField(
                  controller: _searchController,
                  onChanged: (value) {
                    setState(() {
                      _query = value;
                    });
                  },
                  decoration: InputDecoration(
                    hintText: 'Search terms, guidelines, FAQs, or portals...',
                    prefixIcon: const Icon(Icons.search_rounded),
                    suffixIcon: _query.isEmpty
                        ? null
                        : IconButton(
                            onPressed: () {
                              _searchController.clear();
                              setState(() {
                                _query = '';
                              });
                            },
                            icon: const Icon(Icons.close_rounded),
                          ),
                  ),
                ),
                const SizedBox(height: 12),

                // Section filter chips
                SizedBox(
                  height: 44,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    physics: const BouncingScrollPhysics(),
                    itemCount: ReferenceMaterialsData.sections.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 8),
                    itemBuilder: (context, index) {
                      final section = ReferenceMaterialsData.sections[index];
                      return ChoiceChip(
                        label: Text(section),
                        selected: section == _selectedSection,
                        onSelected: (_) {
                          setState(() {
                            _selectedSection = section;
                          });
                        },
                      );
                    },
                  ),
                ),
                SizedBox(height: spacing + 6),

                if (!hasAnyResult)
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        children: [
                          Icon(
                            Icons.search_off_rounded,
                            size: 36,
                            color: colorScheme.onSurfaceVariant,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'No matching reference entries',
                            style: textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Try another keyword or switch back to All.',
                            style: textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                  ),

                // 1. Definitions
                if (_showSection('Definitions') && definitions.isNotEmpty) ...[
                  const _SectionHeader(
                    title: 'Key Definitions',
                    subtitle: 'Core concepts in public information literacy',
                    icon: Icons.menu_book_rounded,
                  ),
                  const SizedBox(height: 12),
                  ResponsiveCardGrid(
                    spacing: spacing,
                    children: [
                      for (final entry in definitions)
                        _GlossaryCard(entry: entry),
                    ],
                  ),
                  SizedBox(height: spacing + 10),
                ],

                // 2. Government Terminology
                if (_showSection('Terminology') && terminology.isNotEmpty) ...[
                  const _SectionHeader(
                    title: 'Government Terminology',
                    subtitle: 'Plain-language glossary of official civic terms',
                    icon: Icons.account_balance_rounded,
                  ),
                  const SizedBox(height: 12),
                  ResponsiveCardGrid(
                    spacing: spacing,
                    children: [
                      for (final entry in terminology)
                        _GlossaryCard(entry: entry),
                    ],
                  ),
                  SizedBox(height: spacing + 10),
                ],

                // 3. Verification Guidelines
                if (_showSection('Guidelines') && guidelines.isNotEmpty) ...[
                  const _SectionHeader(
                    title: 'Verification Guidelines',
                    subtitle: 'Practical habits for evaluating any public claim',
                    icon: Icons.verified_user_rounded,
                  ),
                  const SizedBox(height: 12),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(18),
                      child: Column(
                        children: [
                          for (var i = 0; i < guidelines.length; i++) ...[
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  width: 26,
                                  height: 26,
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                    color: colorScheme.primary,
                                    borderRadius: BorderRadius.circular(9),
                                  ),
                                  child: Text(
                                    '${i + 1}',
                                    style: textTheme.labelSmall?.copyWith(
                                      color: colorScheme.onPrimary,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Padding(
                                    padding: const EdgeInsets.only(top: 2),
                                    child: Text(
                                      guidelines[i],
                                      style: textTheme.bodyMedium?.copyWith(
                                        color: colorScheme.onSurface,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            if (i < guidelines.length - 1)
                              const SizedBox(height: 12),
                          ],
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: spacing + 10),
                ],

                // 4. FAQs
                if (_showSection('FAQs') && faqs.isNotEmpty) ...[
                  const _SectionHeader(
                    title: 'Frequently Asked Questions',
                    subtitle: 'Quick answers on verifying sources safely',
                    icon: Icons.help_outline_rounded,
                  ),
                  const SizedBox(height: 12),
                  Card(
                    child: Column(
                      children: [
                        for (var i = 0; i < faqs.length; i++) ...[
                          Theme(
                            data: Theme.of(context).copyWith(
                              dividerColor: Colors.transparent,
                            ),
                            child: ExpansionTile(
                              tilePadding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 4,
                              ),
                              childrenPadding: const EdgeInsets.fromLTRB(
                                16,
                                0,
                                16,
                                16,
                              ),
                              title: Text(
                                faqs[i].question,
                                style: textTheme.titleSmall?.copyWith(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              children: [
                                Text(
                                  faqs[i].answer,
                                  style: textTheme.bodyMedium,
                                ),
                              ],
                            ),
                          ),
                          if (i < faqs.length - 1) const Divider(),
                        ],
                      ],
                    ),
                  ),
                  SizedBox(height: spacing + 10),
                ],

                // 5. Useful Official Government Links
                if (_showSection('Official Links') && links.isNotEmpty) ...[
                  const _SectionHeader(
                    title: 'Official Government Links',
                    subtitle: 'Verified public portals and responsible agencies',
                    icon: Icons.link_rounded,
                  ),
                  const SizedBox(height: 10),
                  Card(
                    color: colorScheme.primaryContainer.withValues(alpha: 0.5),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                      side: BorderSide(
                        color: colorScheme.primary.withValues(alpha: 0.16),
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            Icons.info_outline_rounded,
                            size: 18,
                            color: colorScheme.primary,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              'Tap Open Link to launch an official portal when online. If offline, the URL is automatically copied so you can open it later. All definitions, guides, and FAQs work offline.',
                              style: textTheme.bodySmall?.copyWith(
                                color: colorScheme.onSurface,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  ResponsiveCardGrid(
                    spacing: spacing,
                    children: [
                      for (final link in links)
                        _OfficialLinkCard(
                          entry: link,
                          onCopy: () => _copyUrl(link.url),
                          onOpen: () =>
                              _linkService.openWithFeedback(context, link.url),
                        ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({
    required this.title,
    required this.subtitle,
    required this.icon,
  });

  final String title;
  final String subtitle;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Row(
      children: [
        Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            color: colorScheme.primaryContainer,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, size: 20, color: colorScheme.onPrimaryContainer),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(subtitle, style: textTheme.bodySmall),
            ],
          ),
        ),
      ],
    );
  }
}

class _GlossaryCard extends StatelessWidget {
  const _GlossaryCard({required this.entry});

  final GlossaryEntry entry;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              entry.term,
              style: textTheme.titleSmall?.copyWith(
                color: colorScheme.primary,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              entry.definition,
              style: textTheme.bodySmall?.copyWith(
                color: colorScheme.onSurface,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OfficialLinkCard extends StatelessWidget {
  const _OfficialLinkCard({
    required this.entry,
    required this.onCopy,
    required this.onOpen,
  });

  final OfficialLinkEntry entry;
  final VoidCallback onCopy;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: colorScheme.primaryContainer,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    entry.icon,
                    size: 20,
                    color: colorScheme.onPrimaryContainer,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        entry.title,
                        style: textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        entry.region,
                        style: textTheme.labelSmall?.copyWith(
                          color: isDark
                              ? AppColors.paleGreen
                              : AppColors.darkGreen,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: onCopy,
                  tooltip: 'Copy official URL',
                  icon: Icon(
                    Icons.copy_rounded,
                    size: 19,
                    color: colorScheme.primary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              entry.organization,
              style: textTheme.labelMedium?.copyWith(
                color: colorScheme.onSurface,
              ),
            ),
            const SizedBox(height: 4),
            Text(entry.purpose, style: textTheme.bodySmall),
            const SizedBox(height: 8),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
              decoration: BoxDecoration(
                color: colorScheme.surfaceContainerLow,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: colorScheme.outlineVariant),
              ),
              child: Text(
                entry.url,
                style: textTheme.labelSmall?.copyWith(
                  color: colorScheme.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: FilledButton.tonalIcon(
                    onPressed: onOpen,
                    icon: const Icon(Icons.open_in_new_rounded, size: 17),
                    label: const Text('Open Link'),
                  ),
                ),
                const SizedBox(width: 8),
                OutlinedButton.icon(
                  onPressed: onCopy,
                  icon: const Icon(Icons.copy_rounded, size: 16),
                  label: const Text('Copy'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
