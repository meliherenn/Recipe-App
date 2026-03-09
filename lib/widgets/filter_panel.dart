import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_text_styles.dart';
import '../data/dummy_recipes.dart';

class FilterPanel extends StatelessWidget {
  final String? selectedCategory;
  final String? selectedDifficulty;
  final double maxCookingTime;
  final ValueChanged<String?> onCategoryChanged;
  final ValueChanged<String?> onDifficultyChanged;
  final ValueChanged<double> onMaxTimeChanged;
  final VoidCallback onReset;

  const FilterPanel({
    super.key,
    required this.selectedCategory,
    required this.selectedDifficulty,
    required this.maxCookingTime,
    required this.onCategoryChanged,
    required this.onDifficultyChanged,
    required this.onMaxTimeChanged,
    required this.onReset,
  });

  static const List<String> difficulties = ['Easy', 'Medium', 'Hard'];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Filters', style: AppTextStyles.h2),
              TextButton(onPressed: onReset, child: Text('Reset', style: AppTextStyles.label)),
            ],
          ),
          const SizedBox(height: 16),
          Text('Category', style: AppTextStyles.h3.copyWith(fontSize: 16)),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _buildFilterChip('All', selectedCategory == null, () => onCategoryChanged(null)),
              ...dummyCategories.map((c) => _buildFilterChip(
                    c['name'] as String,
                    selectedCategory == c['name'],
                    () => onCategoryChanged(c['name'] as String),
                  )),
            ],
          ),
          const SizedBox(height: 20),
          Text('Difficulty', style: AppTextStyles.h3.copyWith(fontSize: 16)),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _buildFilterChip('All', selectedDifficulty == null, () => onDifficultyChanged(null)),
              ...difficulties.map((d) => _buildFilterChip(
                    d,
                    selectedDifficulty == d,
                    () => onDifficultyChanged(d),
                  )),
            ],
          ),
          const SizedBox(height: 20),
          Text('Max Cooking Time: ${maxCookingTime.toInt()} min',
              style: AppTextStyles.h3.copyWith(fontSize: 16)),
          Slider(
            value: maxCookingTime,
            min: 5,
            max: 120,
            divisions: 23,
            activeColor: AppColors.primary,
            onChanged: onMaxTimeChanged,
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              onPressed: () => Navigator.pop(context, {
                'category': selectedCategory,
                'difficulty': selectedDifficulty,
                'maxTime': maxCookingTime,
              }),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
              ),
              child: Text('Apply Filters',
                  style: AppTextStyles.bodyLarge.copyWith(color: Colors.white, fontWeight: FontWeight.w600)),
            ),
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label, bool selected, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? AppColors.primary : AppColors.background,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: selected ? AppColors.primary : AppColors.divider),
        ),
        child: Text(
          label,
          style: AppTextStyles.bodySmall.copyWith(
            color: selected ? Colors.white : AppColors.textSecondary,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
