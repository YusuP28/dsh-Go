// SPDX-FileCopyrightText: 2026 CikeSeven
// SPDX-License-Identifier: MIT
// See THIRD_PARTY_NOTICES.md.
// Combo widgets: list rows, form fields, and detail page.

import 'package:dsh_client/dsh_client.dart' show AgentPresetInfo;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../l10n/l10n.dart';
import '../../state/combo_state.dart';
import '../../state/features_state.dart';
import '../common/app_dialog.dart';
import '../common/list_page_row.dart';
import '../common/status_chip.dart';
import '../theme/app_icons.dart';
import '../theme/theme.dart';

/// Dot colour + label for a combo member's health.
class ComboMemberHealthView {
  const ComboMemberHealthView(this.tone, this.label);

  factory ComboMemberHealthView.of(ComboMemberState state) {
    if (!state.enabled) {
      return ComboMemberHealthView(StatusTone.idle, appL10n.engineComboMemberDisabled);
    }
    if (state.isInCooldown) {
      final seconds = state.cooldownUntil!.difference(DateTime.now()).inSeconds;
      return ComboMemberHealthView(
        StatusTone.warn,
        appL10n.engineComboMemberCooldown(seconds.toString()),
      );
    }
    if (state.lastError != null) {
      return ComboMemberHealthView(
        StatusTone.error,
        appL10n.engineComboMemberError(state.lastError!),
      );
    }
    return ComboMemberHealthView(StatusTone.ok, appL10n.engineComboMemberHealthy);
  }

  final StatusTone tone;
  final String label;
}

/// Summary line for a combo in list view.
String comboSummary(CachedCombo combo) {
  return '${combo.enabledMemberCount} / ${combo.memberCount} ${appL10n.engineProviderModels(combo.enabledMemberCount)}';
}

/// A combo row in the list.
class ComboRow extends ConsumerWidget {
  const ComboRow({
    super.key,
    required this.combo,
    required this.onTap,
    this.onDelete,
  });

  final CachedCombo combo;
  final VoidCallback onTap;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final colors = DshColors.of(context);
    return ListPageRow(
      leading: _ComboMonogram(combo.displayName),
      title: combo.displayName,
      subtitle: comboSummary(combo),
      trailing: onDelete != null
          ? IconButton(
              icon: Icon(AppIcons.delete, color: colors.danger),
              onPressed: onDelete,
              tooltip: l10n.engineComboDelete,
            )
          : null,
      chevron: onTap != null,
      onTap: onTap,
    );
  }
}

/// Monogram for combo with a special icon.
class _ComboMonogram extends StatelessWidget {
  const _ComboMonogram(this.name, {super.key, this.size = 32});

  final String name;
  final double size;

  static String letterOf(String name) {
    final trimmed = name.trim();
    return trimmed.isEmpty ? '?' : trimmed.characters.first.toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final dark = theme.brightness == Brightness.dark;
    return ExcludeSemantics(
      child: DecoratedBox(
        decoration: ShapeDecoration(
          color: dark ? Colors.white.withValues(alpha: 0.1) : theme.colorScheme.onSurface.withValues(alpha: 0.07),
          shape: const CircleBorder(),
        ),
        child: SizedBox.square(
          dimension: size,
          child: Center(
            child: Text(
              '🔀',
              textScaler: TextScaler.noScaling,
              style: theme.textTheme.titleMedium?.copyWith(
                fontSize: size * 0.55,
                height: 1,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Detail page for a combo.
class ComboDetailPage extends ConsumerWidget {
  const ComboDetailPage({super.key, required this.comboId});

  final String comboId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final snapshot = ref.watch(combosProvider).value;
    final combo = snapshot?.get(comboId);

    if (combo == null) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.engineComboTitle)),
        body: Center(child: Text(l10n.engineComboNotFound)),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(combo.displayName),
        actions: [
          IconButton(
            icon: const Icon(AppIcons.edit),
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => ComboFormPage(combo: combo)),
            ),
            tooltip: l10n.engineComboEdit,
          ),
          IconButton(
            icon: Icon(AppIcons.delete, color: Theme.of(context).colorScheme.error),
            onPressed: () => _confirmDelete(context, ref, combo),
            tooltip: l10n.engineComboDelete,
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 24),
        children: [
          _ComboHeader(combo: combo),
          _MembersList(combo: combo),
          Padding(
            padding: const EdgeInsets.all(16),
            child: FilledButton.tonal(
              onPressed: () => _showAddMemberSheet(context, ref, combo),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(AppIcons.add, size: 18),
                  const SizedBox(width: 8),
                  Text(l10n.engineComboAddMember),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _confirmDelete(BuildContext context, WidgetRef ref, ComboConfig combo) async {
    final l10n = context.l10n;
    final confirmed = await showAppDialog<bool>(
      context: context,
      builder: (dialog) => AlertDialog(
        title: Text(l10n.engineComboDelete),
        content: Text(l10n.engineComboDeleteConfirm),
        actions: [
          TextButton(onPressed: () => Navigator.pop(dialog, false), child: Text(l10n.commonCancel)),
          FilledButton(
            onPressed: () => Navigator.pop(dialog, true),
            style: FilledButton.styleFrom(backgroundColor: Theme.of(context).colorScheme.error),
            child: Text(l10n.commonDelete),
          ),
        ],
      ),
    );
    if (confirmed == true && context.mounted) {
      await deleteCombo(ref, comboId);
      if (context.mounted) Navigator.of(context).pop();
    }
  }

  void _showAddMemberSheet(BuildContext context, WidgetRef ref, ComboConfig combo) {
    // Implementation for adding a member
  }
}

class _ComboHeader extends StatelessWidget {
  const _ComboHeader({required this.combo});

  final ComboConfig combo;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(l10n.engineComboDescription, style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant)),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              Chip(label: Text('${combo.enabledMembers.length} / ${combo.members.length} ${l10n.engineProviderModels(combo.enabledMembers.length)}')),
              Chip(label: Text('${l10n.engineComboCooldown} ${combo.cooldownSeconds}s')),
            ],
          ),
        ],
      ),
    );
  }
}

class _MembersList extends ConsumerWidget {
  const _MembersList({required this.combo});

  final ComboConfig combo;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final snapshot = ref.watch(combosProvider).value;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(l10n.engineComboMembers, style: Theme.of(context).textTheme.titleSmall),
          const SizedBox(height: 8),
          if (combo.members.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 32),
              child: Center(
                child: Text(l10n.engineComboNoMembers, style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant)),
              ),
            )
          else
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: combo.members.length,
              separatorBuilder: (_, __) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
                final member = combo.members[index];
                final memberState = ComboMemberState(presetId: member.presetId, enabled: member.enabled);
                final health = ComboMemberHealthView.of(memberState);
                return _MemberTile(
                  index: index,
                  member: member,
                  presetName: member.presetId,
                  health: health,
                  onReorder: combo.members.length > 1 ? (newIndex) => _reorder(ref, combo, index, newIndex) : null,
                  onToggle: () => _toggle(ref, combo, index),
                  onDelete: () => _deleteMember(ref, combo, index),
                );
              },
            ),
        ],
      ),
    );
  }

  void _reorder(WidgetRef ref, ComboConfig combo, int oldIndex, int newIndex) {
    if (newIndex > oldIndex) newIndex--;
    final newMembers = [...combo.members];
    final item = newMembers.removeAt(oldIndex);
    newMembers.insert(newIndex, item);
    final updated = combo.copyWith(members: newMembers);
    upsertCombo(ref, updated);
  }

  void _toggle(WidgetRef ref, ComboConfig combo, int index) {
    final newMembers = [...combo.members];
    newMembers[index] = newMembers[index].copyWith(enabled: !newMembers[index].enabled);
    final updated = combo.copyWith(members: newMembers);
    upsertCombo(ref, updated);
  }

  void _deleteMember(WidgetRef ref, ComboConfig combo, int index) {
    final newMembers = [...combo.members];
    newMembers.removeAt(index);
    final updated = combo.copyWith(members: newMembers);
    upsertCombo(ref, updated);
  }
}

class _MemberTile extends StatelessWidget {
  const _MemberTile({
    required this.index,
    required this.member,
    required this.presetName,
    required this.health,
    this.onReorder,
    this.onToggle,
    this.onDelete,
  });

  final int index;
  final ComboMember member;
  final String presetName;
  final ComboMemberHealthView health;
  final ValueChanged<int>? onReorder;
  final VoidCallback? onToggle;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            if (onReorder != null)
              ReorderableDragStartListener(
                index: index,
                child: Icon(Icons.drag_indicator, color: colors.onSurfaceVariant),
              ),
            const SizedBox(width: 12),
            CircleAvatar(
              radius: 16,
              backgroundColor: colors.primaryContainer,
              child: Text('${index + 1}', style: theme.textTheme.labelMedium?.copyWith(color: colors.onPrimaryContainer)),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(presetName, style: theme.textTheme.bodyMedium),
                  const SizedBox(height: 2),
                  Row(
                    children: [
                      AnimatedStatusDot(tone: health.tone, size: 8),
                      const SizedBox(width: 6),
                      Text(health.label, style: theme.textTheme.bodySmall?.copyWith(color: _toneColor(theme, health.tone))),
                    ],
                  ),
                ],
              ),
            ),
            if (onToggle != null)
              SelectionTick(checked: member.enabled, onTap: onToggle),
            if (onDelete != null)
              IconButton(
                icon: Icon(AppIcons.delete, color: colors.error, size: 20),
                onPressed: onDelete,
                tooltip: appL10n.engineComboDelete,
              ),
          ],
        ),
      ),
    );
  }

  Color _toneColor(ThemeData theme, StatusTone tone) {
    switch (tone) {
      case StatusTone.ok:
        return theme.colorScheme.tertiary;
      case StatusTone.warn:
        return theme.colorScheme.secondary;
      case StatusTone.error:
        return theme.colorScheme.error;
      case StatusTone.idle:
      case StatusTone.busy:
      default:
        return theme.colorScheme.onSurfaceVariant;
    }
  }
}

/// Selection tick with tap callback.
class SelectionTick extends StatelessWidget {
  const SelectionTick({super.key, required this.checked, this.onTap, this.dimmed = false});

  final bool checked;
  final VoidCallback? onTap;
  final bool dimmed;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final ring = theme.brightness == Brightness.dark
        ? Colors.white.withValues(alpha: 0.22)
        : scheme.onSurface.withValues(alpha: 0.18);
    final fill = dimmed ? scheme.onSurface.withValues(alpha: 0.28) : scheme.primary;
    final quick = AppMotion.of(context, AppMotion.quick);
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: SizedBox.square(
        dimension: 20,
        child: AnimatedContainer(
          duration: quick,
          curve: AppMotion.std,
          decoration: ShapeDecoration(
            color: checked ? fill : Colors.transparent,
            shape: CircleBorder(side: checked ? BorderSide.none : BorderSide(color: ring, width: 1.5)),
          ),
          child: AnimatedOpacity(
            duration: quick,
            opacity: checked ? 1 : 0,
            child: Icon(AppIcons.selected, size: 14, color: scheme.onPrimary),
          ),
        ),
      ),
    );
  }
}

/// Form page for creating/editing a combo.
class ComboFormPage extends ConsumerStatefulWidget {
  const ComboFormPage({super.key, this.combo});

  final ComboConfig? combo;

  @override
  ConsumerState<ComboFormPage> createState() => _ComboFormPageState();
}

class _ComboFormPageState extends ConsumerState<ComboFormPage> {
  final _nameController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  late List<ComboMember> _members;
  int _cooldownSeconds = 60;

  @override
  void initState() {
    super.initState();
    if (widget.combo != null) {
      _nameController.text = widget.combo!.displayName;
      _members = List.from(widget.combo!.members);
      _cooldownSeconds = widget.combo!.cooldownSeconds;
    } else {
      _members = [];
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final isEditing = widget.combo != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? l10n.engineComboEdit : l10n.engineComboCreate),
        actions: [
          TextButton(
            onPressed: _save,
            child: Text(l10n.commonSave),
          ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.only(bottom: 24),
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: TextFormField(
                controller: _nameController,
                keyboardType: TextInputType.text,
                decoration: InputDecoration(
                  labelText: l10n.engineComboName,
                  hintText: l10n.engineComboNameHint,
                ),
                validator: (v) => v?.trim().isEmpty == true ? l10n.engineFieldRequired : null,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(l10n.engineComboMembers, style: Theme.of(context).textTheme.titleSmall),
                      TextButton.icon(
                        icon: const Icon(Icons.add, size: 18),
                        label: Text(l10n.engineComboAddMember),
                        onPressed: _addMember,
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  if (_members.isEmpty)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      child: Center(
                        child: Text(l10n.engineComboNoMembers, style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant)),
                      ),
                    )
                  else
                    ReorderableListView(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      onReorder: (oldIndex, newIndex) {
                        setState(() {
                          if (newIndex > oldIndex) newIndex--;
                          final item = _members.removeAt(oldIndex);
                          _members.insert(newIndex, item);
                        });
                      },
                      children: _members.asMap().entries.map((entry) {
                        final index = entry.key;
                        final member = entry.value;
                        return _MemberFormTile(
                          key: ValueKey(member.presetId),
                          index: index,
                          member: member,
                          onChanged: (newMember) => setState(() => _members[index] = newMember),
                          onDelete: () => setState(() => _members.removeAt(index)),
                        );
                      }).toList(),
                    ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l10n.engineComboCooldown, style: Theme.of(context).textTheme.titleSmall),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: Slider(
                          value: _cooldownSeconds.toDouble(),
                          min: 10,
                          max: 300,
                          divisions: 29,
                          label: '${_cooldownSeconds}s',
                          onChanged: (v) => setState(() => _cooldownSeconds = v.round()),
                        ),
                      ),
                      Text('${_cooldownSeconds}s', style: Theme.of(context).textTheme.bodyMedium),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(l10n.engineComboCooldownHint, style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _addMember() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => _PresetPickerSheet(onSelected: (presetId) {
        setState(() {
          _members.add(ComboMember(presetId: presetId));
        });
        Navigator.pop(ctx);
      }),
    );
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    if (_members.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(appL10n.engineComboNoMembers)),
      );
      return;
    }

    final now = DateTime.now();
    final combo = ComboConfig(
      id: widget.combo?.id ?? _nameController.text.trim().toLowerCase().replaceAll(RegExp(r'[^a-z0-9-]'), '-'),
      displayName: _nameController.text.trim(),
      members: _members,
      cooldownSeconds: _cooldownSeconds,
      createdAt: widget.combo?.createdAt ?? now,
      updatedAt: now,
    );
    upsertCombo(ref, combo);
    Navigator.of(context).pop();
  }
}

class _MemberFormTile extends StatelessWidget {
  const _MemberFormTile({
    super.key,
    required this.index,
    required this.member,
    required this.onChanged,
    required this.onDelete,
  });

  final int index;
  final ComboMember member;
  final ValueChanged<ComboMember> onChanged;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Card(
      key: ValueKey(member.presetId),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            ReorderableDragStartListener(
              index: index,
              child: Icon(Icons.drag_indicator, color: Theme.of(context).colorScheme.onSurfaceVariant),
            ),
            const SizedBox(width: 12),
            CircleAvatar(
              radius: 16,
              backgroundColor: Theme.of(context).colorScheme.primaryContainer,
              child: Text('${index + 1}', style: Theme.of(context).textTheme.labelMedium?.copyWith(color: Theme.of(context).colorScheme.onPrimaryContainer)),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: TextFormField(
                initialValue: member.presetId,
                keyboardType: TextInputType.text,
                decoration: InputDecoration(labelText: l10n.engineComboMemberPreset, isDense: true),
                onChanged: (v) => onChanged(member.copyWith(presetId: v)),
              ),
            ),
            const SizedBox(width: 12),
            SelectionTick(checked: member.enabled, onTap: () => onChanged(member.copyWith(enabled: !member.enabled))),
            const SizedBox(width: 8),
            IconButton(
              icon: Icon(AppIcons.delete, color: Theme.of(context).colorScheme.error, size: 20),
              onPressed: onDelete,
              tooltip: l10n.engineComboDelete,
            ),
          ],
        ),
      ),
    );
  }
}

/// Bottom sheet for picking an agent preset to add as combo member.
class _PresetPickerSheet extends ConsumerWidget {
  const _PresetPickerSheet({required this.onSelected});

  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final presetsAsync = ref.watch(agentPresetsProvider);

    return SafeArea(
      child: SizedBox(
        height: MediaQuery.of(context).size.height * 0.5,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(l10n.engineComboMemberPreset, style: Theme.of(context).textTheme.titleMedium),
            ),
            const Divider(height: 1),
            Expanded(
              child: presetsAsync.when(
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (e, _) => Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text('$e', style: TextStyle(color: Theme.of(context).colorScheme.error)),
                ),
                data: (presets) {
                  final list = presets ?? const <AgentPresetInfo>[];
                  if (list.isEmpty) {
                    return Center(child: Text(l10n.engineComboNoMembers));
                  }
                  return ListView.separated(
                    itemCount: list.length,
                    separatorBuilder: (_, __) => const Divider(height: 1),
                    itemBuilder: (context, index) {
                      final p = list[index];
                      return ListTile(
                        title: Text(p.name ?? p.id),
                        subtitle: p.broken != null
                            ? Text('⚠ ${p.broken}', style: TextStyle(color: Theme.of(context).colorScheme.error))
                            : Text(p.description ?? p.id),
                        // A preset that failed to load cannot be selected.
                        onTap: p.broken == null ? () => onSelected(p.id) : null,
                        enabled: p.broken == null,
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}