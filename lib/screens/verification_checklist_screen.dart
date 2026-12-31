import 'package:flutter/material.dart';

import 'package:sourceva/data/verification_checklist_data.dart';
import 'package:sourceva/models/checklist_item.dart';
import 'package:sourceva/services/checklist_service.dart';
import 'package:sourceva/utils/app_colors.dart';
import 'package:sourceva/widgets/responsive_layout.dart';

/// Interactive manual source verification checklist with local SQLite storage.
/// Explicitly clarifies that checks are self-reported and never automated.
class VerificationChecklistScreen extends StatefulWidget {
  const VerificationChecklistScreen({
    super.key,
    this.service,
  });

  final ChecklistService? service;

  @override
  State<VerificationChecklistScreen> createState() =>
      _VerificationChecklistScreenState();
}

class _VerificationChecklistScreenState
    extends State<VerificationChecklistScreen> {
  late final ChecklistService _service;
  final TextEditingController _noteController = TextEditingController();
  final Set<String> _checkedIds = {};

  bool _isLoading = true;
  bool _persistedToDisk = true;

  int get _totalCount => VerificationChecklistData.items.length;

  double get _progress => _totalCount == 0 ? 0 : _checkedIds.length / _totalCount;

  String get _reviewStatusLabel {
    if (_checkedIds.isEmpty) {
      return 'Not started';
    }
    if (_checkedIds.length < _totalCount) {
      return 'Manual review in progress';
    }
    return 'All manual checks completed';
  }

  @override
  void initState() {
    super.initState();
    _service = widget.service ?? ChecklistService();
    _loadProgress();
  }

  Future<void> _loadProgress() async {
    final progress = await _service.loadProgress();
    if (!mounted) {
      return;
    }

    _noteController.text = progress.sourceNote;
    setState(() {
      _checkedIds
        ..clear()
        ..addAll(progress.checkedIds);
      _persistedToDisk = progress.persistedToDisk;
      _isLoading = false;
    });
  }

  Future<void> _toggleItem(String itemId, bool? value) async {
    final nextChecked = value ?? false;
    setState(() {
      if (nextChecked) {
        _checkedIds.add(itemId);
      } else {
        _checkedIds.remove(itemId);
      }
    });

    final saved = await _service.setItemChecked(itemId, nextChecked);
    if (!mounted) {
      return;
    }
    if (_persistedToDisk != saved) {
      setState(() {
        _persistedToDisk = saved;
      });
    }
  }

  Future<void> _saveNote() async {
    final text = _noteController.text.trim();
    final saved = await _service.saveSourceNote(text);
    if (!mounted) {
      return;
    }
    setState(() {
      _persistedToDisk = saved;
    });

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            saved
                ? 'Source note saved locally on this device'
                : 'Source note kept for this session',
          ),
          duration: const Duration(seconds: 2),
        ),
      );
  }

  Future<void> _confirmReset() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Reset checklist?'),
        content: const Text(
          'This will clear all checked items and your saved source note from this device.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Reset'),
          ),
        ],
      ),
    );

    if (confirmed != true) {
      return;
    }

    await _service.resetAll();
    if (!mounted) {
      return;
    }

    _noteController.clear();
    setState(() {
      _checkedIds.clear();
    });

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(
          content: Text('Checklist reset'),
          duration: Duration(seconds: 2),
        ),
      );
  }

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final percentage = (_progress * 100).round();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Verification Checklist'),
        actions: [
          IconButton(
            onPressed: _checkedIds.isEmpty && _noteController.text.isEmpty
                ? null
                : _confirmReset,
            tooltip: 'Reset checklist',
            icon: const Icon(Icons.restart_alt_rounded),
          ),
        ],
      ),
      body: SafeArea(
        child: _isLoading
            ? const Center(child: CircularProgressIndicator())
            : SingleChildScrollView(
                child: ResponsiveContainer(
                  maxWidth: 780,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Clear non-automated disclaimer banner
                      Card(
                        color: AppColors.warning.withValues(
                          alpha: isDark ? 0.16 : 0.08,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                          side: BorderSide(
                            color: AppColors.warning.withValues(
                              alpha: isDark ? 0.45 : 0.35,
                            ),
                          ),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(14),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(
                                Icons.info_outline_rounded,
                                color: isDark
                                    ? const Color(0xFFFCD34D)
                                    : const Color(0xFF92400E),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  VerificationChecklistData.manualCheckNotice,
                                  style: textTheme.bodySmall?.copyWith(
                                    color: colorScheme.onSurface,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 14),

                      // Progress summary card
                      Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [
                              AppColors.darkGreen,
                              AppColors.emeraldGreen,
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(22),
                          boxShadow: const [
                            BoxShadow(
                              color: Color(0x1F14532D),
                              blurRadius: 16,
                              offset: Offset(0, 6),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    _reviewStatusLabel,
                                    style: textTheme.titleMedium?.copyWith(
                                      color: AppColors.white,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 5,
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppColors.lightGreen.withValues(
                                      alpha: 0.22,
                                    ),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Text(
                                    '$percentage%',
                                    style: textTheme.labelLarge?.copyWith(
                                      color: AppColors.lightGreen,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            Text(
                              '${_checkedIds.length} of $_totalCount checks ticked  •  ${_persistedToDisk ? 'Saved locally' : 'Session only'}',
                              style: textTheme.bodySmall?.copyWith(
                                color: AppColors.lightGreen.withValues(
                                  alpha: 0.9,
                                ),
                              ),
                            ),
                            const SizedBox(height: 12),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: LinearProgressIndicator(
                                value: _progress,
                                minHeight: 9,
                                backgroundColor: AppColors.white.withValues(
                                  alpha: 0.2,
                                ),
                                valueColor: const AlwaysStoppedAnimation<Color>(
                                  AppColors.lightGreen,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 14),

                      // Optional local source label / note
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Text(
                                'Source Being Reviewed (Optional)',
                                style: textTheme.titleSmall?.copyWith(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 8),
                              TextField(
                                controller: _noteController,
                                onChanged: (_) => setState(() {}),
                                textInputAction: TextInputAction.done,
                                onSubmitted: (_) => _saveNote(),
                                decoration: const InputDecoration(
                                  hintText:
                                      'e.g., City notice PDF or department portal name',
                                  prefixIcon: Icon(Icons.edit_note_rounded),
                                ),
                              ),
                              const SizedBox(height: 10),
                              Align(
                                alignment: Alignment.centerRight,
                                child: FilledButton.tonalIcon(
                                  onPressed: _saveNote,
                                  icon: const Icon(Icons.save_rounded, size: 18),
                                  label: const Text('Save Note'),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 18),

                      // Grouped interactive checklist items
                      for (final category
                          in VerificationChecklistData.categoryOrder) ...[
                        Padding(
                          padding: const EdgeInsets.only(bottom: 8, left: 4),
                          child: Text(
                            category,
                            style: textTheme.titleSmall?.copyWith(
                              color: colorScheme.primary,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        Card(
                          child: _ChecklistCategoryGroup(
                            items: VerificationChecklistData.itemsForCategory(
                              category,
                            ),
                            checkedIds: _checkedIds,
                            onToggle: _toggleItem,
                          ),
                        ),
                        const SizedBox(height: 16),
                      ],

                      OutlinedButton.icon(
                        onPressed: _checkedIds.isEmpty &&
                                _noteController.text.isEmpty
                            ? null
                            : _confirmReset,
                        icon: const Icon(Icons.restart_alt_rounded),
                        label: const Text('Reset Checklist Progress'),
                      ),
                    ],
                  ),
                ),
              ),
      ),
    );
  }
}

class _ChecklistCategoryGroup extends StatelessWidget {
  const _ChecklistCategoryGroup({
    required this.items,
    required this.checkedIds,
    required this.onToggle,
  });

  final List<ChecklistItem> items;
  final Set<String> checkedIds;
  final Future<void> Function(String itemId, bool? value) onToggle;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      children: [
        for (var i = 0; i < items.length; i++) ...[
          CheckboxListTile(
            value: checkedIds.contains(items[i].id),
            onChanged: (value) => onToggle(items[i].id, value),
            controlAffinity: ListTileControlAffinity.leading,
            activeColor: colorScheme.primary,
            title: Text(
              items[i].title,
              style: textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.w600,
                decoration: checkedIds.contains(items[i].id)
                    ? TextDecoration.lineThrough
                    : null,
                color: checkedIds.contains(items[i].id)
                    ? colorScheme.onSurfaceVariant
                    : colorScheme.onSurface,
              ),
            ),
            subtitle: Padding(
              padding: const EdgeInsets.only(top: 2),
              child: Text(
                items[i].hint,
                style: textTheme.bodySmall,
              ),
            ),
          ),
          if (i < items.length - 1) const Divider(),
        ],
      ],
    );
  }
}
