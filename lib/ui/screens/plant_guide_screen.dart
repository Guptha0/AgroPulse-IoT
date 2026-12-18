import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../app/theme.dart';
import '../../core/models/crop_guide.dart';
import '../../l10n/app_localizations.dart';
import '../../state/greenhouse_controller.dart';
import '../widgets/custom_crop_form_sheet.dart';
import 'crop_detail_screen.dart';

/// 100% offline searchable & filterable directory of irrigated agricultural
/// crops. Tapping any crop opens [CropDetailScreen] for full irrigation, soil,
/// and disease guidance without cluttering the list view.
class PlantGuideScreen extends StatefulWidget {
  const PlantGuideScreen({super.key});

  @override
  State<PlantGuideScreen> createState() => _PlantGuideScreenState();
}

class _PlantGuideScreenState extends State<PlantGuideScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';
  CropCategory? _selectedCategory;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _openCropDetail(BuildContext context, CropGuideEntry crop) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => CropDetailScreen(crop: crop),
      ),
    );
  }

  Future<void> _confirmDeleteCustomCrop(
    BuildContext context,
    GreenhouseController controller,
    CropGuideEntry crop,
    AppLocalizations l10n,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogCtx) => AlertDialog(
        title: Text(l10n.deleteCustomCropTitle),
        content: Text(l10n.deleteCustomCropMsg(crop.name(l10n))),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogCtx).pop(false),
            child: Text(l10n.closeBtn),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogCtx).pop(true),
            child: Text(l10n.deleteBtn),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      await controller.deleteCustomCrop(crop.id);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = AgroThemeTokens.of(context);
    final controller = context.read<GreenhouseController>();
    final allCrops = context
        .select<GreenhouseController, List<CropGuideEntry>>((c) => c.allCrops);
    final customInputs = context
        .select<GreenhouseController, List<CustomCropInput>>((c) => c.customCrops);
    final normalizedQuery = _query.trim().toLowerCase();

    final filtered = allCrops.where((crop) {
      if (_selectedCategory != null && crop.category != _selectedCategory) {
        return false;
      }
      if (normalizedQuery.isEmpty) return true;
      final searchable = [
        crop.id,
        crop.name(l10n),
        crop.scientificName,
        crop.botanicalFamily,
        crop.categoryLabel(l10n),
        crop.waterNeedLabel(l10n),
        crop.customNotes,
        ...crop.diseases(l10n).map((d) => d.name),
      ].join(' ').toLowerCase();
      return searchable.contains(normalizedQuery);
    }).toList();

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Text(
                l10n.guideTitle,
                style: TextStyle(
                  color: tokens.textPrimary,
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  height: 1.3,
                ),
              ),
            ),
            const SizedBox(width: 8),
            FilledButton.icon(
              key: const Key('add_custom_crop_btn'),
              onPressed: () => CustomCropFormSheet.show(context, controller),
              style: FilledButton.styleFrom(
                backgroundColor: tokens.emerald,
                foregroundColor: tokens.onEmerald,
                minimumSize: const Size(0, 40),
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
              ),
              icon: const Icon(Icons.add_rounded, size: 18),
              label: Text(
                l10n.addCustomCropBtn,
                style: const TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          l10n.guideSubtitle,
          style: TextStyle(
            color: tokens.textSecondary,
            fontSize: 13.5,
            height: 1.4,
          ),
        ),
        const SizedBox(height: 14),

        // Search box
        TextField(
          key: const Key('crop_search_input'),
          controller: _searchController,
          onChanged: (value) => setState(() => _query = value),
          style: TextStyle(color: tokens.textPrimary, fontSize: 15),
          decoration: InputDecoration(
            hintText: l10n.searchCropHint,
            hintStyle: TextStyle(color: tokens.textMuted),
            prefixIcon: Icon(Icons.search_rounded, color: tokens.emerald),
            suffixIcon: _query.isNotEmpty
                ? IconButton(
                    icon: Icon(
                      Icons.close_rounded,
                      color: tokens.textSecondary,
                    ),
                    onPressed: () {
                      _searchController.clear();
                      setState(() => _query = '');
                    },
                  )
                : null,
            filled: true,
            fillColor: tokens.surface,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 14,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide(color: tokens.border),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide(color: tokens.border),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide(
                color: tokens.emerald,
                width: 1.5,
              ),
            ),
          ),
        ),

        const SizedBox(height: 12),

        // Category filter chips
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              _CategoryFilterChip(
                key: const Key('cat_chip_all'),
                label: l10n.catAll,
                selected: _selectedCategory == null,
                onSelected: () => setState(() => _selectedCategory = null),
              ),
              const SizedBox(width: 8),
              _CategoryFilterChip(
                key: const Key('cat_chip_vegetables'),
                label: l10n.catVegetables,
                selected: _selectedCategory == CropCategory.vegetables,
                onSelected: () =>
                    setState(() => _selectedCategory = CropCategory.vegetables),
              ),
              const SizedBox(width: 8),
              _CategoryFilterChip(
                key: const Key('cat_chip_leafy'),
                label: l10n.catLeafy,
                selected: _selectedCategory == CropCategory.leafy,
                onSelected: () =>
                    setState(() => _selectedCategory = CropCategory.leafy),
              ),
              const SizedBox(width: 8),
              _CategoryFilterChip(
                key: const Key('cat_chip_fruits'),
                label: l10n.catFruits,
                selected: _selectedCategory == CropCategory.fruits,
                onSelected: () =>
                    setState(() => _selectedCategory = CropCategory.fruits),
              ),
              const SizedBox(width: 8),
              _CategoryFilterChip(
                key: const Key('cat_chip_field'),
                label: l10n.catFieldCrops,
                selected: _selectedCategory == CropCategory.fieldCrops,
                onSelected: () =>
                    setState(() => _selectedCategory = CropCategory.fieldCrops),
              ),
            ],
          ),
        ),

        const SizedBox(height: 16),

        if (filtered.isEmpty)
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: tokens.surface,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: tokens.border),
            ),
            child: Column(
              children: [
                Icon(
                  Icons.eco_outlined,
                  color: tokens.textMuted,
                  size: 36,
                ),
                const SizedBox(height: 10),
                Text(
                  l10n.noCropsMatched,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: tokens.textSecondary,
                    fontSize: 14,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          )
        else
          for (var i = 0; i < filtered.length; i++) ...[
            if (i > 0) const SizedBox(height: 10),
            _CropDirectoryCard(
              crop: filtered[i],
              l10n: l10n,
              onTap: () => _openCropDetail(context, filtered[i]),
              onEdit: filtered[i].isCustom
                  ? () {
                      final match = customInputs
                          .where((c) => c.id == filtered[i].id)
                          .firstOrNull;
                      if (match != null) {
                        CustomCropFormSheet.show(
                          context,
                          controller,
                          existing: match,
                        );
                      }
                    }
                  : null,
              onDelete: filtered[i].isCustom
                  ? () => _confirmDeleteCustomCrop(
                        context,
                        controller,
                        filtered[i],
                        l10n,
                      )
                  : null,
            ),
          ],
      ],
    );
  }
}

class _CategoryFilterChip extends StatelessWidget {
  const _CategoryFilterChip({
    super.key,
    required this.label,
    required this.selected,
    required this.onSelected,
  });

  final String label;
  final bool selected;
  final VoidCallback onSelected;

  @override
  Widget build(BuildContext context) {
    final tokens = AgroThemeTokens.of(context);
    return ChoiceChip(
      label: Text(label),
      selected: selected,
      onSelected: (_) => onSelected(),
      showCheckmark: false,
      labelStyle: TextStyle(
        color: selected ? tokens.onEmerald : tokens.textPrimary,
        fontWeight: FontWeight.w700,
        fontSize: 13,
      ),
      selectedColor: tokens.emerald,
      backgroundColor: tokens.surface,
      side: BorderSide(
        color: selected ? tokens.emerald : tokens.border,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
    );
  }
}

class _CropDirectoryCard extends StatelessWidget {
  const _CropDirectoryCard({
    required this.crop,
    required this.l10n,
    required this.onTap,
    this.onEdit,
    this.onDelete,
  });

  final CropGuideEntry crop;
  final AppLocalizations l10n;
  final VoidCallback onTap;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    final tokens = AgroThemeTokens.of(context);
    final isHighWater = crop.waterNeed == WaterNeed.high;
    final waterColor = isHighWater ? tokens.waterBlue : tokens.emerald;

    return Material(
      color: tokens.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: tokens.border),
      ),
      child: InkWell(
        key: Key('crop_card_${crop.id}'),
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Row(
            children: [
              // Compressed real crop WebP thumbnail (64x64) with clean icon fallback for Custom Crops
              ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    color: crop.accentColor.withValues(alpha: 0.16),
                    border: Border.all(
                      color: crop.accentColor.withValues(alpha: 0.4),
                    ),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: crop.cropPhotoAsset.isEmpty
                      ? Icon(
                          crop.icon,
                          color: crop.accentColor,
                          size: 30,
                        )
                      : Image.asset(
                          crop.cropPhotoAsset,
                          width: 64,
                          height: 64,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) => Icon(
                            crop.icon,
                            color: crop.accentColor,
                            size: 30,
                          ),
                        ),
                ),
              ),
              const SizedBox(width: 14),

              // Crop name + moisture range pill + water need badge
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      crop.name(l10n),
                      style: TextStyle(
                        color: tokens.textPrimary,
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        height: 1.28,
                      ),
                    ),
                    if (crop.scientificName.isNotEmpty) ...[
                      const SizedBox(height: 2),
                      Text(
                        crop.scientificName,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: tokens.textMuted,
                          fontSize: 11.5,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    ],
                    const SizedBox(height: 7),
                    Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      children: [
                        if (crop.isCustom)
                          _BadgePill(
                            icon: Icons.edit_note_rounded,
                            text: l10n.customCropBadge,
                            color: tokens.purple,
                          ),
                        _BadgePill(
                          icon: Icons.water_drop_rounded,
                          text: '${crop.startPct}% – ${crop.stopPct}%',
                          color: tokens.emerald,
                        ),
                        _BadgePill(
                          icon: Icons.opacity_rounded,
                          text: crop.waterNeedLabel(l10n),
                          color: waterColor,
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              if (onEdit != null) ...[
                IconButton(
                  key: Key('edit_custom_${crop.id}'),
                  onPressed: onEdit,
                  icon: Icon(
                    Icons.edit_outlined,
                    size: 20,
                    color: tokens.textSecondary,
                  ),
                ),
              ],
              if (onDelete != null) ...[
                IconButton(
                  key: Key('delete_custom_${crop.id}'),
                  onPressed: onDelete,
                  icon: Icon(
                    Icons.delete_outline_rounded,
                    size: 20,
                    color: tokens.danger,
                  ),
                ),
              ],
              const SizedBox(width: 4),
              Icon(
                Icons.chevron_right_rounded,
                color: tokens.textSecondary,
                size: 26,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BadgePill extends StatelessWidget {
  const _BadgePill({
    required this.icon,
    required this.text,
    required this.color,
  });

  final IconData icon;
  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.13),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withValues(alpha: 0.35)),
      ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 13, color: color),
            const SizedBox(width: 4),
            Flexible(
              child: Text(
                text,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: color,
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
    );
  }
}
