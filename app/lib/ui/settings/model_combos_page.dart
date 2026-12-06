// Model combos: one engine-side virtual model per combo. The engine adapter
// owns the fallback order and cooldown; this page only edits the document
// through GET/POST /dsh-go/v1/combos and refreshes the model catalog after a
// write.
import 'dart:async';

import 'package:dsh_client/dsh_client.dart' hide SettingsSection;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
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

  Future<void> _create() async {
    final existing = _store?.combos ?? const <ModelCombo>[];
    await showAppSheet<void>(
      context,
      isScrollControlled: true,
      builder: (_) => _ComboEditorSheet(
        existingNames: {for (final combo in existing) combo.name},
        onSave: (combo) => _save([...existing, combo]),
        pickModel: _pickModel,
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
        pickModel: _pickModel,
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

  Future<ModelRef?> _pickModel(BuildContext context, Set<ModelRef> taken) async {
    final l10n = context.l10n;
    ModelCatalog? catalog;
    try {
      catalog = await ref.read(modelCatalogProvider.future);
    } catch (_) {
      if (context.mounted) showBriefNotice(context, l10n.engineComboReadFailed);
      return null;
    }
    if (catalog == null) {
      if (context.mounted) showBriefNotice(context, l10n.engineProviderNoModelsForCombo);
      return null;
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
      if (context.mounted) showBriefNotice(context, l10n.engineProviderNoModelsForCombo);
      return null;
    }
    if (!context.mounted) return null;
    return showAppSheet<ModelRef>(
      context,
      isScrollControlled: true,
      builder: (sheet) => SafeArea(
        top: false,
        child: ConstrainedBox(
          constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(sheet).height * 0.8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SheetTitleBar(l10n.engineComboSelectModel),
              Flexible(
                child: ListView(
                  shrinkWrap: true,
                  padding: const EdgeInsets.only(bottom: 12),
                  children: [
                    for (final (group, models) in groups) ...[
                      Padding(
                        padding: const EdgeInsets.fromLTRB(kSheetGutter, 12, kSheetGutter, 4),
                        child: Text(
                          group.name,
                          style: Theme.of(sheet).textTheme.labelMedium?.copyWith(
                            color: Theme.of(sheet).colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ),
                      for (final model in models)
                        ListTile(
                          contentPadding: const EdgeInsets.symmetric(horizontal: kSheetGutter),
                          title: Text(model.name),
                          subtitle: model.name == model.id ? null : Text(model.id),
                          onTap: () => Navigator.pop(sheet, ModelRef(provider: group.id, model: model.id)),
                        ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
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
                      '${l10n.engineComboCooldownValue(combo.cooldownSeconds)}\n'
                      '${combo.models.map((member) => '${member.provider}/${member.model}').join('  →  ')}',
                  trailing: PopupMenuButton<String>(
                    tooltip: l10n.engineComboManage,
                    onSelected: (value) {
                      if (value == 'edit') unawaited(_edit(combo));
                      if (value == 'delete') unawaited(_delete(combo));
                    },
                    itemBuilder: (_) => [
                      PopupMenuItem(value: 'edit', child: Text(l10n.engineComboEdit)),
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
    required this.pickModel,
    this.initial,
  });

  final ModelCombo? initial;

  /// Other combos' names; the edited combo's own name is excluded.
  final Set<String> existingNames;
  final Future<String?> Function(ModelCombo combo) onSave;
  final Future<ModelRef?> Function(BuildContext context, Set<ModelRef> taken) pickModel;

  @override
  State<_ComboEditorSheet> createState() => _ComboEditorSheetState();
}

class _ComboEditorSheetState extends State<_ComboEditorSheet> {
  late final TextEditingController _name;
  late final TextEditingController _cooldown;
  late final List<ModelRef> _members;
  String? _error;
  bool _saving = false;
  bool _picking = false;

  @override
  void initState() {
    super.initState();
    final initial = widget.initial;
    _name = TextEditingController(text: initial?.name ?? '');
    _cooldown = TextEditingController(text: '${initial?.cooldownSeconds ?? 60}');
    _members = [...?initial?.models];
  }

  @override
  void dispose() {
    _name.dispose();
    _cooldown.dispose();
    super.dispose();
  }

  Future<void> _addMember() async {
    if (_picking || _saving) return;
    setState(() => _picking = true);
    final picked = await widget.pickModel(context, _members.toSet());
    if (!mounted) return;
    setState(() {
      _picking = false;
      if (picked != null) _members.add(picked);
    });
  }

  void _move(int index, int delta) {
    final target = index + delta;
    if (target < 0 || target >= _members.length) return;
    setState(() => _members.insert(target, _members.removeAt(index)));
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
    final seconds = (int.tryParse(_cooldown.text.trim()) ?? 60).clamp(0, 3600);
    setState(() {
      _saving = true;
      _error = null;
    });
    final error = await widget.onSave(
      ModelCombo(
        name: name,
        mode: ComboMode.fallback,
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
                      TextField(
                        controller: _cooldown,
                        enabled: !_saving,
                        keyboardType: TextInputType.number,
                        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                        decoration: InputDecoration(
                          labelText: l10n.engineComboCooldown,
                          helperText: l10n.engineComboCooldownHint,
                        ),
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
                        for (var i = 0; i < _members.length; i++)
                          _MemberTile(
                            member: _members[i],
                            index: i,
                            last: i == _members.length - 1,
                            onMove: (delta) => _move(i, delta),
                            onRemove: () => setState(() => _members.removeAt(i)),
                          ),
                      const SizedBox(height: 8),
                      OutlinedButton.icon(
                        onPressed: _saving || _picking ? null : _addMember,
                        icon: _picking
                            ? const SizedBox.square(
                                dimension: 16,
                                child: CircularProgressIndicator(strokeWidth: 2),
                              )
                            : const Icon(AppIcons.add),
                        label: Text(l10n.engineComboAddMember),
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
    required this.member,
    required this.index,
    required this.last,
    required this.onMove,
    required this.onRemove,
  });

  final ModelRef member;
  final int index;
  final bool last;
  final void Function(int delta) onMove;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: CircleAvatar(
        radius: 12,
        child: Text('${index + 1}', style: Theme.of(context).textTheme.labelSmall),
      ),
      title: Text(member.model, maxLines: 1, overflow: TextOverflow.ellipsis),
      subtitle: Text(member.provider, maxLines: 1, overflow: TextOverflow.ellipsis),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _TinyIcon(
            icon: AppIcons.keyUp,
            tooltip: l10n.engineComboMoveUp,
            onPressed: index == 0 ? null : () => onMove(-1),
          ),
          _TinyIcon(
            icon: AppIcons.keyDown,
            tooltip: l10n.engineComboMoveDown,
            onPressed: last ? null : () => onMove(1),
          ),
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
