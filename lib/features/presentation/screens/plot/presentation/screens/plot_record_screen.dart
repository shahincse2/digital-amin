import 'package:digital_amin/features/presentation/screens/plot/presentation/screens/plot_details_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../../app/app_colors.dart';
import '../../../../../../app/app_scaffold.dart';
import '../../domain/entities/plot.dart';
import '../providers/plot_provider.dart';
import '../widgets/plot_record_card.dart';
import 'new_plot_screen.dart';

class PlotRecordScreen extends StatelessWidget {
  const PlotRecordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      body: Column(
        children: [
          // =====================================
          // App Bar
          // =====================================
          Container(
            padding: const EdgeInsets.fromLTRB(16, 14, 12, 14),
            decoration: const BoxDecoration(
              color: AppColors.primaryColor,
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(0)),
            ),
            child: Row(
              children: [
                const Expanded(
                  child: Text(
                    'প্লট রেকর্ড',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                IconButton(
                  onPressed: () {
                    _openNewPlot(context);
                  },
                  icon: const Icon(Icons.add, color: Colors.white),
                ),
              ],
            ),
          ),

          // =====================================
          // Search + Content
          // =====================================
          Expanded(
            child: Consumer<PlotProvider>(
              builder: (context, provider, child) {
                if (provider.isLoading) {
                  return const Center(child: CircularProgressIndicator());
                }

                return Column(
                  children: [
                    const SizedBox(height: 16),

                    // Search
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: _SearchField(
                        value: provider.searchQuery,
                        onChanged: provider.search,
                        onClear: provider.clearSearch,
                      ),
                    ),

                    const SizedBox(height: 12),

                    // Filter
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: _FilterRow(
                        selectedFilter: provider.selectedFilter,
                        onChanged: provider.changeFilter,
                      ),
                    ),

                    const SizedBox(height: 14),

                    Expanded(child: _PlotList(plots: provider.filteredPlots)),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // =========================================
  // New Plot
  // =========================================

  Future<void> _openNewPlot(BuildContext context) async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const NewPlotScreen()),
    );

    if (!context.mounted) {
      return;
    }

    await context.read<PlotProvider>().loadPlots();
  }
}

// =====================================================
// Search Field
// =====================================================

class _SearchField extends StatelessWidget {
  const _SearchField({
    required this.value,
    required this.onChanged,
    required this.onClear,
  });

  final String value;
  final ValueChanged<String> onChanged;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    return TextField(
      onChanged: onChanged,
      decoration: InputDecoration(
        hintText: '🔍 দাগ, মৌজা বা মালিকের নাম',
        hintStyle: const TextStyle(color: Colors.blueGrey, fontSize: 14),
        prefixIcon: const Icon(Icons.search, color: Colors.blueGrey),
        suffixIcon: value.isEmpty
            ? null
            : IconButton(
                onPressed: onClear,
                icon: const Icon(Icons.close, size: 19),
              ),
        filled: true,
        fillColor: Colors.transparent,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 12,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.primaryColor),
        ),
      ),
    );
  }
}

// =====================================================
// Filter Row
// =====================================================

class _FilterRow extends StatelessWidget {
  const _FilterRow({required this.selectedFilter, required this.onChanged});

  final PlotFilter selectedFilter;
  final ValueChanged<PlotFilter> onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _FilterButton(
            label: 'সব (${_count(PlotFilter.all)})',
            selected: selectedFilter == PlotFilter.all,
            onTap: () {
              onChanged(PlotFilter.all);
            },
          ),
        ),

        const SizedBox(width: 8),

        Expanded(
          child: _FilterButton(
            label: 'যাচাইকৃত',
            selected: selectedFilter == PlotFilter.verified,
            onTap: () {
              onChanged(PlotFilter.verified);
            },
          ),
        ),

        const SizedBox(width: 8),

        Expanded(
          child: _FilterButton(
            label: 'অসম্পূর্ণ',
            selected: selectedFilter == PlotFilter.incomplete,
            onTap: () {
              onChanged(PlotFilter.incomplete);
            },
          ),
        ),
      ],
    );
  }

  String _count(PlotFilter filter) {
    return '';
  }
}

// =====================================================
// Filter Button
// =====================================================

class _FilterButton extends StatelessWidget {
  const _FilterButton({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: OutlinedButton(
        onPressed: onTap,
        style: OutlinedButton.styleFrom(
          backgroundColor: selected
              ? AppColors.primaryColor
              : Colors.transparent,
          foregroundColor: selected ? Colors.white : Colors.blueGrey,
          side: BorderSide(
            color: selected ? AppColors.primaryColor : Colors.grey.shade300,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(22),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 8),
        ),
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            label,
            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
          ),
        ),
      ),
    );
  }
}

// =====================================================
// Plot List
// =====================================================

class _PlotList extends StatelessWidget {
  const _PlotList({required this.plots});

  final List<Plot> plots;

  @override
  Widget build(BuildContext context) {
    if (plots.isEmpty) {
      return const _EmptyPlotRecord();
    }

    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
      itemCount: plots.length,
      itemBuilder: (context, index) {
        final plot = plots[index];

        return Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: PlotRecordCard(
            plot: plot,
            onTap: () {
              _openPlotDetails(context, plot);
            },
          ),
        );
      },
    );
  }

  void _openPlotDetails(BuildContext context,
      Plot plot,) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) =>
            PlotDetailsScreen(
              plot: plot,
            ),
      ),
    );
  }
}

// =====================================================
// Empty
// =====================================================

class _EmptyPlotRecord extends StatelessWidget {
  const _EmptyPlotRecord();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.landscape_outlined,
              size: 58,
              color: Colors.blueGrey.shade200,
            ),

            const SizedBox(height: 12),

            const Text(
              'কোনো প্লট রেকর্ড নেই',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.blueGrey,
              ),
            ),

            const SizedBox(height: 6),

            const Text(
              'নতুন প্লট যুক্ত করতে উপরের + বাটনে চাপুন।',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 13, color: Colors.blueGrey),
            ),

            const SizedBox(height: 18),

            ElevatedButton.icon(
              onPressed: () {
                _openNewPlot(context);
              },
              icon: const Icon(Icons.add),
              label: const Text('নতুন প্লট যুক্ত করুন'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryColor,
                foregroundColor: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _openNewPlot(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const NewPlotScreen()),
    );
  }
}
