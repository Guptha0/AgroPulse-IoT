import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../app/theme.dart';
import '../../core/models/crop_guide.dart';
import '../../l10n/app_localizations.dart';
import '../../state/greenhouse_controller.dart';

/// Modal form sheet for manually adding or editing a farmer's Custom Crop
/// with hysteresis validation (`stop >= start + 5`) and local persistence.
class CustomCropFormSheet extends StatefulWidget {
  const CustomCropFormSheet({
    super.key,
    this.existing,
  });

  final CustomCropInput? existing;

  static Future<bool> show(
    BuildContext context,
    GreenhouseController controller, {
    CustomCropInput? existing,
  }) async {
    final tokens = AgroThemeTokens.of(context);
    final result = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      backgroundColor: tokens.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => ChangeNotifierProvider.value(
        value: controller,
        child: CustomCropFormSheet(existing: existing),
      ),
    );
    return result == true;
  }

  @override
  State<CustomCropFormSheet> createState() => _CustomCropFormSheetState();
}

class _CustomCropFormSheetState extends State<CustomCropFormSheet> {
  late final TextEditingController _nameController;
  late final TextEditingController _notesController;
  late CropCategory _category;
  late int _startPct;
  late int _stopPct;
  String? _formError;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final existing = widget.existing;
    _nameController = TextEditingController(text: existing?.name ?? '');
    _notesController = TextEditingController(text: existing?.notes ?? '');
    _category = existing?.category ?? CropCategory.vegetables;
    _startPct = existing?.startPct ?? 45;
    _stopPct = existing?.stopPct ?? 75;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  String _categoryLabel(CropCategory cat, AppLocalizations l10n) {
    return switch (cat) {
      CropCategory.vegetables => l10n.catVegetables,
      CropCategory.leafy => l10n.catLeafy,
      CropCategory.fruits => l10n.catFruits,
      CropCategory.fieldCrops => l10n.catFieldCrops,
    };
  }

  Future<void> _save(AppLocalizations l10n) async {
    final candidate = CustomCropInput(
      id: widget.existing?.id ?? '',
      name: _nameController.text.trim(),
      category: _category,
      startPct: _startPct,
      stopPct: _stopPct,
      notes: _notesController.text.trim(),
      createdAtMillis: widget.existing?.createdAtMillis ?? 0,
    );
    final validationErr = candidate.validate(l10n);
    if (validationErr != null) {
      setState(() => _formError = validationErr);
      return;
    }

    setState(() {
      _formError = null;
      _saving = true;
    });
    try {
      final controller = context.read<GreenhouseController>();
      final err = widget.existing != null
          ? await controller.updateCustomCrop(candidate, l10n: l10n)
          : await controller.addCustomCrop(candidate, l10n: l10n);
      if (!mounted) return;
      if (err != null) {
        setState(() => _formError = err);
      } else {
        Navigator.of(context).pop(true);
      }
    } finally {
      if (mounted) {
        setState(() => _saving = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = AgroThemeTokens.of(context);
    final isEdit = widget.existing != null;

    return Padding(
      padding: EdgeInsets.fromLTRB(
        20,
        14,
        20,
        MediaQuery.of(context).viewInsets.bottom + 24,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: tokens.border,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Icon(Icons.spa_outlined, color: tokens.emerald, size: 24),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    isEdit ? l10n.editCustomCropTitle : l10n.addCustomCropTitle,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      color: tokens.textPrimary,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            TextField(
              key: const Key('custom_crop_name_input'),
              controller: _nameController,
              decoration: InputDecoration(
                labelText: l10n.customCropNameLabel,
                hintText: l10n.customCropNameHint,
              ),
              textCapitalization: TextCapitalization.words,
            ),
            const SizedBox(height: 14),
            Text(
              l10n.customCropCategoryLabel,
              style: TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w700,
                color: tokens.textSecondary,
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final cat in CropCategory.values)
                  ChoiceChip(
                    key: Key('custom_crop_cat_${cat.name}'),
                    label: Text(_categoryLabel(cat, l10n)),
                    selected: _category == cat,
                    onSelected: (_) => setState(() => _category = cat),
                    selectedColor: tokens.emerald,
                    labelStyle: TextStyle(
                      color: _category == cat
                          ? tokens.onEmerald
                          : tokens.textPrimary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 14),
            _PctSliderBox(
              label: l10n.soilStartLabel,
              value: _startPct,
              min: 5,
              max: 90,
              color: tokens.amber,
              onChanged: (v) => setState(() {
                _startPct = v;
                if (_stopPct < v + 5) {
                  _stopPct = (v + 5).clamp(10, 98);
                }
              }),
            ),
            const SizedBox(height: 10),
            _PctSliderBox(
              label: l10n.soilStopLabel,
              value: _stopPct,
              min: 10,
              max: 98,
              color: tokens.emerald,
              onChanged: (v) => setState(() => _stopPct = v),
            ),
            const SizedBox(height: 14),
            TextField(
              key: const Key('custom_crop_notes_input'),
              controller: _notesController,
              maxLines: 3,
              decoration: InputDecoration(
                labelText: l10n.customCropNotesLabel,
                hintText: l10n.customCropNotesHint,
              ),
            ),
            if (_formError != null) ...[
              const SizedBox(height: 12),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: tokens.dangerDim,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: tokens.danger),
                ),
                child: Text(
                  _formError!,
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                    color: tokens.danger,
                  ),
                ),
              ),
            ],
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                key: const Key('save_custom_crop_btn'),
                onPressed: _saving ? null : () => _save(l10n),
                style: FilledButton.styleFrom(
                  backgroundColor: tokens.emerald,
                  foregroundColor: tokens.onEmerald,
                  minimumSize: const Size.fromHeight(50),
                ),
                icon: const Icon(Icons.check_rounded),
                label: Text(
                  l10n.saveCustomCropBtn,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PctSliderBox extends StatelessWidget {
  const _PctSliderBox({
    required this.label,
    required this.value,
    required this.min,
    required this.max,
    required this.color,
    required this.onChanged,
  });

  final String label;
  final int value;
  final int min;
  final int max;
  final Color color;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final tokens = AgroThemeTokens.of(context);
    final clamped = value.clamp(min, max);
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 4),
      decoration: BoxDecoration(
        color: tokens.surfaceRaised,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: tokens.border),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  label,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: tokens.textPrimary,
                  ),
                ),
              ),
              Text(
                '$clamped%',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w800,
                  color: color,
                ),
              ),
            ],
          ),
          Slider(
            value: clamped.toDouble(),
            min: min.toDouble(),
            max: max.toDouble(),
            divisions: max - min,
            activeColor: color,
            onChanged: (d) => onChanged(d.round()),
          ),
        ],
      ),
    );
  }
}
