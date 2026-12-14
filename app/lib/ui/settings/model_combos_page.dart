// Model combos: one engine-side virtual model per combo. The engine adapter
// owns the fallback order and cooldown; this page only edits the document
// through GET/POST /dsh-go/v1/combos and refreshes the model catalog after a
// write.
import 'dart:async';

import 'package:dsh_client/dsh_client.dart' hide SettingsSection;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../l10n/l10n.dart';
import '../../state/connection_state.dart';
import '../../state/models_state.dart';
import '../common/app_dialog.dart';
import '../common/app_sheet.dart';
import '../common/brief_notice.dart';
import '../common/sheet_title_bar.dart';
import '../features/feature_kit.dart' show QuietSpinner;
import '../features/feature_widgets.dart' show FeatureMessage, FeatureOffline;
import '../shell/page_frame.dart';
import '../theme/app_icons.dart';
import 'settings_widgets.dart';

class ModelCombosPage extends ConsumerStatefulWidget {
  const ModelCombosPage({super.key});

  @override
  ConsumerState<ModelCombosPage> createState() => _ModelCombosPageState();
}

class _ModelCombosPageState extends ConsumerState<ModelCombosPage> {
  ComboStore? _store;
  Object? _error;
  bool _loading = true;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    unawaited(_load());
  }

  DshClient? get _client => ref.read(activeConnectionProvider).value?.client;

  Future<void> _load() async {
    final client = _client;
    if (client == null) {
      if (!mounted) return;
      setState(() {
        _store = null;
        _error = null;
        _loading = false;
      });
      return;
    }
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final store = await client.readCombos();
      if (!mounted) return;
      setState(() {
        _store = store;
        _loading = false;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _error = error;
        _loading = false;
      });
    }
  }

  /// Returns null on success, or the line the editor should show.
  Future<String?> _save(List<ModelCombo> combos) async {
    final client = _client;
    final store = _store;
    final l10n = context.l10n;
    if (client == null || store == null) return l10n.engineComboUnsupported;
    setState(() => _saving = true);
    try {
      final next = await client.writeCombos(ComboStore(revision: store.revision, combos: combos));
      if (!mounted) return null;
      setState(() {
        _store = next;
        _saving = false;
      });
      ref.invalidate(modelCatalogProvider);
      return null;
    } on DshRemoteException catch (error) {
      if (!mounted) return null;
      setState(() => _saving = false);
      if (error.code == 'conflict') {
        await _load();
        return l10n.engineComboConflict;
      }
      return l10n.engineComboWriteFailed(error.message);
    } catch (error) {
      if (!mounted) return null;
      setState(() => _saving = false);
      return l10n.engineComboWriteFailed('$error');
    }
  }

  Future<void> _testCombo(ModelCombo combo) async {
    final client = _client;
    final l10n = context.l10n;
    if (client == null) return;
    if (!mounted) return;
    // Show a loading dialog while testing
    showAppDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (dialog) => AlertDialog(
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const QuietSpinner(),
            const SizedBox(height: 16),
            Text(l10n.engineComboTesting),
          ],
        ),
      ),
    );
    try {
      final result = await client.testCombo(combo.name);
      if (!mounted) return;
      Navigator.pop(context); // dismiss loading dialog
      await _showTestResults(result);
    } on DshRemoteException catch (error) {
      if (!mounted) return;
      Navigator.pop(context); // dismiss loading dialog
      showBriefNotice(context, '${l10n.engineComboTest}: ${error.message}');
    } catch (error) {
      if (!mounted) return;
      Navigator.pop(context); // dismiss loading dialog
      showBriefNotice(context, '${l10n.engineComboTest}: $error');
    }
  }

  Future<void> _showTestResults(ComboTestResult result) async {
    final l10n = context.l10n;
    var currentResults = [...result.results];
    var deleting = false;

    Future<void> deleteMember(ComboProbeResult probe, void Function(VoidCallback) setSheetState) async {
      if (deleting || !mounted) return;
      final confirmed = await showAppDialog<bool>(
        context: context,
        builder: (dialog) => AlertDialog(
          title: Text(l10n.engineComboTestDelete),
          content: Text(l10n.engineComboTestDeleteConfirm(probe.label)),
          actions: [
            TextButton(onPressed: () => Navigator.pop(dialog, false), child: Text(l10n.commonCancel)),
            FilledButton(onPressed: () => Navigator.pop(dialog, true), child: Text(l10n.commonDelete)),
          ],
        ),
      );
      if (confirmed != true || !mounted) return;

      final store = _store;
      final comboIndex = store?.combos.indexWhere((combo) => combo.name == result.name) ?? -1;
      if (store == null || comboIndex < 0) {
        showBriefNotice(context, l10n.engineComboTestDeleteFailed);
        return;
      }
      final combo = store.combos[comboIndex];
      if (combo.models.length <= 1) {
        showBriefNotice(context, l10n.engineComboTestDeleteLast);
        return;
      }
      final models = combo.models.where((model) => model.provider != probe.provider || model.model != probe.model).toList();
      if (models.length == combo.models.length) {
        showBriefNotice(context, l10n.engineComboTestDeleteFailed);
        return;
      }

      setSheetState(() => deleting = true);
      final updated = ModelCombo(
        name: combo.name,
        strategy: combo.strategy,
        models: models,
        cooldownSeconds: combo.cooldownSeconds,
        mode: combo.mode,
      );
      final combos = [...store.combos]..[comboIndex] = updated;
      final error = await _save(combos);
      if (!mounted) return;
      if (error != null) {
        setSheetState(() => deleting = false);
        showBriefNotice(context, error);
        return;
      }
      setSheetState(() {
        deleting = false;
        currentResults = currentResults.where((item) => item.provider != probe.provider || item.model != probe.model).toList();
      });
    }

    await showAppSheet<void>(
      context,
      isScrollControlled: true,
      builder: (_) => StatefulBuilder(
        builder: (sheetContext, setSheetState) => SafeArea(
          top: false,
          child: ConstrainedBox(
            constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(sheetContext).height * 0.8),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SheetTitleBar(l10n.engineComboTestResults(result.name)),
                Flexible(
                  child: currentResults.isEmpty
                      ? Center(child: Text(l10n.engineComboTestNoResults))
                      : ListView.builder(
                          shrinkWrap: true,
                          padding: const EdgeInsets.only(bottom: 12),
                          itemCount: currentResults.length,
                          itemBuilder: (_, i) {
                            final r = currentResults[i];
                            final theme = Theme.of(sheetContext);
                            final colors = theme.colorScheme;
                            return ListTile(
                              leading: CircleAvatar(
                                radius: 14,
                                backgroundColor: r.ok ? colors.primaryContainer : colors.errorContainer,
                                child: Icon(
                                  r.ok ? AppIcons.done : AppIcons.close,
                                  size: 18,
                                  color: r.ok ? colors.onPrimaryContainer : colors.onErrorContainer,
                                ),
                              ),
                              title: Text(r.label),
                              subtitle: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('${l10n.engineComboTestLatency(r.latencyMs)}  ${r.ok ? l10n.engineComboTestOk : l10n.engineComboTestFailed}'),
                                  if (r.code != null) Text(l10n.engineComboTestErrorCode(r.code!), style: theme.textTheme.bodySmall),
                                  if (r.message != null && r.message != (r.ok ? 'ok' : 'no response'))
                                    Text(l10n.engineComboTestErrorMessage(r.message!), style: theme.textTheme.bodySmall),
                                  if (r.text != null && r.text!.isNotEmpty)
                                    Text(r.text!, style: theme.textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant), maxLines: 2),
                                ],
                              ),
                              trailing: IconButton(
                                icon: const Icon(AppIcons.delete),
                                tooltip: l10n.commonDelete,
                                onPressed: deleting ? null : () => unawaited(deleteMember(r, setSheetState)),
                              ),
                            );
                          },
                        ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(kSheetGutter, 4, kSheetGutter, 12),
                  child: FilledButton(
                    onPressed: deleting ? null : () => Navigator.pop(sheetContext),
                    child: Text(l10n.commonCancel),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _create() async {
    final existing = _store?.combos ?? const <ModelCombo>[];
    await showAppSheet<void>(
      context,
      isScrollControlled: true,
      builder: (_) => _ComboEditorSheet(
        existingNames: {for (final combo in existing) combo.name},
        onSave: (combo) => _save([...existing, combo]),
        pickModels: _pickModels,
      ),
    );
  }

  Future<void> _edit(ModelCombo combo) async {
    final existing = _store?.combos ?? const <ModelCombo>[];
    final index = existing.indexWhere((entry) => entry.name == combo.name);
    if (index < 0) return;
    await showAppSheet<void>(
      context,
      isScrollControlled: true,
      builder: (_) => _ComboEditorSheet(
        initial: combo,
        existingNames: {
          for (final entry in existing)
            if (entry.name != combo.name) entry.name,
        },
        onSave: (next) {
          final list = [...existing];
          list[index] = next;
          return _save(list);
        },
        pickModels: _pickModels,
      ),
    );
  }

  Future<void> _delete(ModelCombo combo) async {
    final l10n = context.l10n;
    final confirmed = await showAppDialog<bool>(
      context: context,
      builder: (dialog) => AlertDialog(
        title: Text(l10n.engineComboDelete),
        content: Text(l10n.engineComboDeleteConfirm),
        actions: [
          TextButton(onPressed: () => Navigator.pop(dialog, false), child: Text(l10n.commonCancel)),
          FilledButton(onPressed: () => Navigator.pop(dialog, true), child: Text(l10n.commonDelete)),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    final existing = _store?.combos ?? const <ModelCombo>[];
    final error = await _save(existing.where((entry) => entry.name != combo.name).toList());
    if (error != null && mounted) showBriefNotice(context, error);
  }

  Future<List<ModelRef>> _pickModels(BuildContext context, Set<ModelRef> taken) async {
    final l10n = context.l10n;
    ModelCatalog? catalog;
    try {
      catalog = await ref.read(modelCatalogProvider.future);
    } catch (_) {
      if (context.mounted) showBriefNotice(context, l10n.engineComboReadFailed);
      return [];
    }
    if (catalog == null) {
      if (context.mounted) showBriefNotice(context, l10n.engineProviderNoModelsForCombo);
      return [];
    }
    final groups = <(ProviderGroup, List<ModelInfo>)>[];
    for (final group in catalog.groups) {
      if (group.id == 'combo') continue;
      final models = [
        for (final model in group.models)
          if (!taken.contains(ModelRef(provider: group.id, model: model.id))) model,
      ];
      if (models.isNotEmpty) groups.add((group, models));
    }
    if (groups.isEmpty) {
      if (context.mounted) showBriefNotice(context, l10n.engineComboMultiSelectEmpty);
      return [];
    }
    if (!context.mounted) return [];
    final result = await showAppSheet<List<ModelRef>>(
      context,
      isScrollControlled: true,
      builder: (sheet) => SafeArea(
        top: false,
        child: ConstrainedBox(
          constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(sheet).height * 0.8),
          child: _ModelMultiPicker(
            groups: groups,
            l10n: l10n,
          ),
        ),
      ),
    );
    return result ?? [];
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    ref.listen(activeConnectionProvider.select((value) => value.value?.client), (previous, next) {
      if (previous != next) unawaited(_load());
    });
    final store = _store;
    final client = ref.watch(activeConnectionProvider).value?.client;
    return AppPage.list(
      title: l10n.hubSettingsModelCombos,
      actions: [
        if (store != null)
          GlassIconButton(
            icon: AppIcons.add,
            tooltip: l10n.engineComboCreate,
            onPressed: _saving ? null : () => unawaited(_create()),
          ),
      ],
      children: [
        if (client == null)
          const FeatureOffline()
        else if (_loading && store == null)
          const QuietSpinner()
        else if (_error != null && store == null)
          FeatureMessage.error(title: l10n.engineComboReadFailed, error: _error!, onRetry: _load)
        else if (store == null)
          FeatureMessage(icon: AppIcons.combo, title: l10n.engineComboUnsupported)
        else if (store.combos.isEmpty)
          FeatureMessage(
            icon: AppIcons.combo,
            title: l10n.engineComboEmpty,
            body: l10n.engineComboDescription,
            action: (l10n.engineComboCreate, () => unawaited(_create())),
          )
        else ...[
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 8, 24, 4),
            child: Text(
              l10n.engineComboDescription,
              style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant),
            ),
          ),
          SettingsSection(
            children: [
              for (final combo in store.combos)
                SettingsTile(
                  icon: AppIcons.combo,
                  tinted: false,
                  title: combo.name,
                  subtitle:
                      '${l10n.engineProviderModels(combo.models.length)} · '
                      '${l10n.engineComboCooldownValue(combo.cooldownSeconds)}',
                  trailing: PopupMenuButton<String>(
                    tooltip: l10n.engineComboManage,
                    onSelected: (value) {
                      if (value == 'edit') unawaited(_edit(combo));
                      if (value == 'test') unawaited(_testCombo(combo));
                      if (value == 'delete') unawaited(_delete(combo));
                    },
                    itemBuilder: (_) => [
                      PopupMenuItem(value: 'edit', child: Text(l10n.engineComboEdit)),
                      PopupMenuItem(value: 'test', child: Text(l10n.engineComboTest)),
                      PopupMenuItem(value: 'delete', child: Text(l10n.engineComboDelete)),
                    ],
                  ),
                  onTap: _saving ? null : () => unawaited(_edit(combo)),
                ),
            ],
          ),
          if (_error != null)
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 8, 24, 0),
              child: Text(
                l10n.engineComboReadFailed,
                style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.error),
              ),
            ),
        ],
      ],
    );
  }
}

class _ComboEditorSheet extends StatefulWidget {
  const _ComboEditorSheet({
    required this.existingNames,
    required this.onSave,
    required this.pickModels,
    this.initial,
  });

  final ModelCombo? initial;

  /// Other combos' names; the edited combo's own name is excluded.
  final Set<String> existingNames;
  final Future<String?> Function(ModelCombo combo) onSave;
  final Future<List<ModelRef>> Function(BuildContext context, Set<ModelRef> taken) pickModels;

  @override
  State<_ComboEditorSheet> createState() => _ComboEditorSheetState();
}

class _ComboEditorSheetState extends State<_ComboEditorSheet> {
  late final TextEditingController _name;
  late int _cooldownSeconds;
  late final List<ModelRef> _members;
  late ComboStrategy _strategy;
  String? _error;
  bool _saving = false;
  bool _picking = false;

  @override
  void initState() {
    super.initState();
    final initial = widget.initial;
    _name = TextEditingController(text: initial?.name ?? '');
    _cooldownSeconds = initial?.cooldownSeconds ?? ModelCombo.maxCooldownSeconds;
    _members = [...?initial?.models];
    _strategy = initial?.strategy ?? ComboStrategy.fallback;
  }

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  Future<void> _addMembers() async {
    if (_picking || _saving) return;
    setState(() => _picking = true);
    final picked = await widget.pickModels(context, _members.toSet());
    if (!mounted) return;
    setState(() {
      _picking = false;
      if (picked.isNotEmpty) _members.addAll(picked);
    });
  }

  void _reorder(int oldIndex, int newIndex) {
    setState(() {
      final item = _members.removeAt(oldIndex);
      _members.insert(newIndex, item);
    });
  }

  Future<void> _submit() async {
    final l10n = context.l10n;
    final name = _name.text.trim();
    if (name.isEmpty) {
      setState(() => _error = l10n.engineComboNameRequired);
      return;
    }
    if (widget.existingNames.contains(name)) {
      setState(() => _error = l10n.engineComboNameTaken);
      return;
    }
    if (_members.isEmpty) {
      setState(() => _error = l10n.engineComboNoMembers);
      return;
    }
    final seconds = _cooldownSeconds;
    setState(() {
      _saving = true;
      _error = null;
    });
    final error = await widget.onSave(
      ModelCombo(
        name: name,
        strategy: _strategy,
        models: [..._members],
        cooldownSeconds: seconds,
      ),
    );
    if (!mounted) return;
    if (error == null) {
      Navigator.pop(context);
      return;
    }
    setState(() {
      _saving = false;
      _error = error;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return SafeArea(
      top: false,
      child: Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
        child: ConstrainedBox(
          constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(context).height * 0.9),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SheetTitleBar(widget.initial == null ? l10n.engineComboCreate : l10n.engineComboEdit),
              Flexible(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(kSheetGutter, 8, kSheetGutter, 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      TextField(
                        controller: _name,
                        enabled: !_saving,
                        autocorrect: false,
                        textInputAction: TextInputAction.next,
                        decoration: InputDecoration(
                          labelText: l10n.engineComboName,
                          hintText: l10n.engineComboNameHint,
                        ),
                      ),
                      const SizedBox(height: 12),
                      DropdownButtonFormField<ComboStrategy>(
                        initialValue: _strategy,
                        onChanged: _saving ? null : (value) {
                          if (value != null) setState(() => _strategy = value);
                        },
                        decoration: InputDecoration(
                          labelText: l10n.engineComboStrategy,
                          helperText: l10n.engineComboStrategyHint,
                        ),
                        items: const [
                          DropdownMenuItem(value: ComboStrategy.fallback, child: Text('Fallback (sequential)')),
                          DropdownMenuItem(value: ComboStrategy.roundRobin, child: Text('Round-robin')),
                          DropdownMenuItem(value: ComboStrategy.random, child: Text('Random')),
                          DropdownMenuItem(value: ComboStrategy.fastest, child: Text('Fastest first')),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(l10n.engineComboCooldown, style: theme.textTheme.labelLarge),
                          Text(
                            l10n.engineComboCooldownValue(_cooldownSeconds),
                            style: theme.textTheme.labelLarge?.copyWith(color: colors.primary),
                          ),
                        ],
                      ),
                      Slider(
                        value: _cooldownSeconds.toDouble(),
                        min: ModelCombo.minCooldownSeconds.toDouble(),
                        max: ModelCombo.maxCooldownSeconds.toDouble(),
                        divisions: ModelCombo.maxCooldownSeconds - ModelCombo.minCooldownSeconds,
                        label: l10n.engineComboCooldownValue(_cooldownSeconds),
                        onChanged: _saving
                            ? null
                            : (value) => setState(() => _cooldownSeconds = value.round()),
                      ),
                      Text(
                        l10n.engineComboCooldownHint,
                        style: theme.textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
                      ),
                      const SizedBox(height: 16),
                      Text(l10n.engineComboMembers, style: theme.textTheme.labelLarge),
                      const SizedBox(height: 4),
                      if (_members.isEmpty)
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          child: Text(
                            l10n.engineComboNoMembers,
                            style: theme.textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
                          ),
                        )
                      else
                        ReorderableListView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          buildDefaultDragHandles: false,
                          itemCount: _members.length,
                          onReorderItem: _reorder,
                          itemBuilder: (_, i) => _MemberTile(
                            key: ValueKey(_members[i]),
                            member: _members[i],
                            index: i,
                            last: i == _members.length - 1,
                            onRemove: () => setState(() => _members.removeAt(i)),
                          ),
                        ),
                      const SizedBox(height: 8),
                      OutlinedButton.icon(
                        onPressed: _saving || _picking ? null : _addMembers,
                        icon: _picking
                            ? const SizedBox.square(
                                dimension: 16,
                                child: CircularProgressIndicator(strokeWidth: 2),
                              )
                            : const Icon(AppIcons.add),
                        label: Text(_picking ? l10n.commonAdd : l10n.engineComboAddMember),
                      ),
                      if (_error case final error?) ...[
                        const SizedBox(height: 12),
                        Text(error, style: theme.textTheme.bodySmall?.copyWith(color: colors.error)),
                      ],
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(kSheetGutter, 4, kSheetGutter, 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: _saving ? null : () => Navigator.pop(context),
                      child: Text(l10n.commonCancel),
                    ),
                    const SizedBox(width: 8),
                    FilledButton(
                      onPressed: _saving ? null : _submit,
                      child: _saving
                          ? const SizedBox.square(
                              dimension: 18,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : Text(l10n.commonSave),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MemberTile extends StatelessWidget {
  const _MemberTile({
    super.key,
    required this.member,
    required this.index,
    required this.last,
    required this.onRemove,
  });

  final ModelRef member;
  final int index;
  final bool last;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return ListTile(
      key: ValueKey(member),
      contentPadding: EdgeInsets.zero,
      leading: ReorderableDragStartListener(
        index: index,
        child: Icon(
          AppIcons.dragHandle,
          size: 20,
          color: Theme.of(context).colorScheme.onSurfaceVariant,
        ),
      ),
      title: Text(member.model, maxLines: 1, overflow: TextOverflow.ellipsis),
      subtitle: Text(member.provider, maxLines: 1, overflow: TextOverflow.ellipsis),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _TinyIcon(icon: AppIcons.delete, tooltip: l10n.commonDelete, onPressed: onRemove),
        ],
      ),
    );
  }
}

class _TinyIcon extends StatelessWidget {
  const _TinyIcon({required this.icon, required this.tooltip, required this.onPressed});

  final IconData icon;
  final String tooltip;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) => IconButton(
    icon: Icon(icon, size: 18),
    tooltip: tooltip,
    onPressed: onPressed,
    visualDensity: VisualDensity.compact,
    padding: EdgeInsets.zero,
    constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
  );
}

class _ModelMultiPicker extends ConsumerStatefulWidget {
  const _ModelMultiPicker({required this.groups, required this.l10n});

  final List<(ProviderGroup, List<ModelInfo>)> groups;
  final L10n l10n;

  @override
  ConsumerState<_ModelMultiPicker> createState() => _ModelMultiPickerState();
}

class _ModelMultiPickerState extends ConsumerState<_ModelMultiPicker> {
  final List<ModelRef> _selected = [];
  final Set<ModelRef> _selectedSet = {};

  void _toggle(ModelRef ref) {
    setState(() {
      if (_selectedSet.contains(ref)) {
        _selected.remove(ref);
        _selectedSet.remove(ref);
      } else {
        _selected.add(ref);
        _selectedSet.add(ref);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = widget.l10n;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SheetTitleBar(l10n.engineComboSelectModel),
        Padding(
          padding: const EdgeInsets.fromLTRB(kSheetGutter, 0, kSheetGutter, 8),
          child: Text(
            l10n.engineComboMultiSelectHint,
            style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant),
          ),
        ),
        Flexible(
          child: ListView(
            shrinkWrap: true,
            padding: const EdgeInsets.only(bottom: 12),
            children: [
              for (final (group, models) in widget.groups) ...[
                Padding(
                  padding: const EdgeInsets.fromLTRB(kSheetGutter, 12, kSheetGutter, 4),
                  child: Text(
                    group.name,
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
                for (final model in models) ...[
                  CheckboxListTile(
                    key: ValueKey(ModelRef(provider: group.id, model: model.id)),
                    contentPadding: const EdgeInsets.symmetric(horizontal: kSheetGutter),
                    value: _selectedSet.contains(ModelRef(provider: group.id, model: model.id)),
                    onChanged: (_) => _toggle(ModelRef(provider: group.id, model: model.id)),
                    title: Text(model.name),
                    subtitle: model.name == model.id ? null : Text(model.id),
                    controlAffinity: ListTileControlAffinity.leading,
                    dense: true,
                  ),
                ],
              ],
            ],
          ),
        ),
        SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(kSheetGutter, 4, kSheetGutter, 12),
            child: FilledButton(
              onPressed: _selected.isEmpty ? null : () => Navigator.pop(context, _selected),
              child: Text(l10n.engineComboAddSelected(_selected.length)),
            ),
          ),
        ),
      ],
    );
  }
}
