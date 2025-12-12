import 'package:flutter/material.dart';
import 'package:rick_and_morty_app/l10n/app_localizations.dart';

class FilterBottomSheet extends StatefulWidget {
  final String? currentStatus;
  final String? currentGender;
  final Function(String? status, String? gender) onApply;

  const FilterBottomSheet({
    super.key,
    this.currentStatus,
    this.currentGender,
    required this.onApply,
  });

  @override
  State<FilterBottomSheet> createState() => _FilterBottomSheetState();
}

class _FilterBottomSheetState extends State<FilterBottomSheet> {
  String? _status;
  String? _gender;

  @override
  void initState() {
    super.initState();
    _status = widget.currentStatus;
    _gender = widget.currentGender;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Container(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.filters,
            style: Theme.of(context).textTheme.titleLarge,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          Text(l10n.status, style: Theme.of(context).textTheme.titleMedium),
          Wrap(
            spacing: 8.0,
            children: [
              _buildFilterChip(l10n.alive, 'Alive', 'status'),
              _buildFilterChip(l10n.dead, 'Dead', 'status'),
              _buildFilterChip(l10n.unknown, 'unknown', 'status'),
            ],
          ),
          const SizedBox(height: 16),
          Text(l10n.gender, style: Theme.of(context).textTheme.titleMedium),
          Wrap(
            spacing: 8.0,
            children: [
              _buildFilterChip(l10n.female, 'Female', 'gender'),
              _buildFilterChip(l10n.male, 'Male', 'gender'),
              _buildFilterChip(l10n.genderless, 'Genderless', 'gender'),
              _buildFilterChip(l10n.unknown, 'unknown', 'gender'),
            ],
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () {
                    setState(() {
                      _status = null;
                      _gender = null;
                    });
                  },
                  child: Text(l10n.reset),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    widget.onApply(_status, _gender);
                    Navigator.pop(context);
                  },
                  child: Text(l10n.apply),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label, String value, String type) {
    final isSelected = type == 'status' ? _status == value : _gender == value;
    return FilterChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (selected) {
        setState(() {
          if (type == 'status') {
            _status = selected ? value : null;
          } else {
            _gender = selected ? value : null;
          }
        });
      },
    );
  }
}
