import 'package:flutter/material.dart';

class FormScreen extends StatefulWidget {
  const FormScreen({super.key});

  @override
  State<FormScreen> createState() => _FormScreenState();
}

class _FormScreenState extends State<FormScreen> {
  // Autocomplete
  String _autocompleteValue = 'Alaska';
  final List<String> _states = [
    'Alabama', 'Alaska', 'Arizona', 'Arkansas', 'California',
    'Colorado', 'Connecticut', 'Delaware', 'Florida', 'Georgia',
    'Hawaii', 'Idaho', 'Illinois', 'Indiana', 'Iowa',
    'Kansas', 'Kentucky', 'Louisiana', 'Maine', 'Maryland',
  ];

  // Date Picker
  DateTime _selectedDate = DateTime(2022, 1, 3);

  // Date Range Picker
  DateTimeRange _selectedDateRange = DateTimeRange(
    start: DateTime(2022, 1, 3),
    end: DateTime(2022, 1, 7),
  );

  // Time Picker
  TimeOfDay _selectedTime = const TimeOfDay(hour: 12, minute: 0);

  // Input Chips
  final List<String> _inputChips = ['HTML', 'CSS', 'React', 'Dart', 'TypeScript', 'Angular'];

  // Choice Chips (left panel)
  String? _selectedChoiceChip;

  // Choice Chips (right panel)
  String _selectedPlatform = 'Flutter';
  final List<Map<String, dynamic>> _platforms = [
    {'label': 'Flutter', 'icon': Icons.flutter_dash},
    {'label': 'Android', 'icon': Icons.android},
    {'label': 'Chrome OS', 'icon': Icons.laptop_chromebook},
  ];

  // Switch
  bool _switchValue = true;

  // Text Field (month/year)
  final TextEditingController _textFieldController =
      TextEditingController(text: '08/2022');

  // Dropdown
  String _selectedDropdown = 'Finland';
  final List<String> _countries = [
    'Finland', 'Sweden', 'Norway', 'Denmark', 'Iceland',
    'Germany', 'France', 'Spain', 'Italy', 'Portugal',
  ];

  // Radio Group
  String _selectedRadio = 'Option 1';
  final List<String> _radioOptions = ['Option 1', 'Option 2', 'Option 3'];

  @override
  void dispose() {
    _textFieldController.dispose();
    super.dispose();
  }

  String _formatDate(DateTime date) {
    const months = [
      'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December'
    ];
    return '${months[date.month - 1]} ${date.day}, ${date.year}';
  }

  String _formatDateRange(DateTimeRange range) {
    return '${range.start.month}/${range.start.day}/${range.start.year} - '
        '${range.end.month}/${range.end.day}/${range.end.year}';
  }

  String _formatTime(TimeOfDay time) {
    final hour = time.hourOfPeriod == 0 ? 12 : time.hourOfPeriod;
    final minute = time.minute.toString().padLeft(2, '0');
    final period = time.period == DayPeriod.am ? 'AM' : 'PM';
    return '$hour:$minute $period';
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2030),
    );
    if (picked != null) setState(() => _selectedDate = picked);
  }

  Future<void> _pickDateRange() async {
    final picked = await showDateRangePicker(
      context: context,
      initialDateRange: _selectedDateRange,
      firstDate: DateTime(2000),
      lastDate: DateTime(2030),
    );
    if (picked != null) setState(() => _selectedDateRange = picked);
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: _selectedTime,
    );
    if (picked != null) setState(() => _selectedTime = picked);
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _buildFieldLabel(String label, Widget child) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        InputDecorator(
          decoration: InputDecoration(
            labelText: label,
            border: const OutlineInputBorder(),
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
          ),
          child: child,
        ),
        const SizedBox(height: 16),
      ],
    );
  }

  Widget _buildLeftPanel() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle('Form Example Section'),

        // Autocomplete
        Autocomplete<String>(
          initialValue: TextEditingValue(text: _autocompleteValue),
          optionsBuilder: (TextEditingValue textEditingValue) {
            if (textEditingValue.text.isEmpty) return _states;
            return _states.where((s) => s
                .toLowerCase()
                .contains(textEditingValue.text.toLowerCase()));
          },
          onSelected: (value) => setState(() => _autocompleteValue = value),
          fieldViewBuilder: (context, controller, focusNode, onFieldSubmitted) {
            return TextField(
              controller: controller,
              focusNode: focusNode,
              decoration: const InputDecoration(
                labelText: 'Autocomplete',
                border: OutlineInputBorder(),
              ),
            );
          },
        ),
        const SizedBox(height: 16),

        // Date Picker
        GestureDetector(
          onTap: _pickDate,
          child: AbsorbPointer(
            child: TextField(
              controller:
                  TextEditingController(text: _formatDate(_selectedDate)),
              decoration: InputDecoration(
                labelText: 'Date Picker',
                border: const OutlineInputBorder(),
                suffixIcon: const Icon(Icons.calendar_today_outlined),
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),

        // Date Range Picker
        GestureDetector(
          onTap: _pickDateRange,
          child: AbsorbPointer(
            child: TextField(
              controller: TextEditingController(
                  text: _formatDateRange(_selectedDateRange)),
              decoration: const InputDecoration(
                labelText: 'Date Range Picker',
                border: OutlineInputBorder(),
                suffixIcon: Icon(Icons.calendar_today_outlined),
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),

        // Time Picker
        GestureDetector(
          onTap: _pickTime,
          child: AbsorbPointer(
            child: TextField(
              controller:
                  TextEditingController(text: _formatTime(_selectedTime)),
              decoration: const InputDecoration(
                labelText: 'Time Picker',
                border: OutlineInputBorder(),
                suffixIcon: Icon(Icons.access_time_outlined),
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),

        // Input Chips
        InputDecorator(
          decoration: const InputDecoration(
            labelText: 'Input Chips',
            border: OutlineInputBorder(),
            contentPadding: EdgeInsets.all(8),
          ),
          child: Wrap(
            spacing: 6,
            runSpacing: 6,
            children: _inputChips
                .map(
                  (chip) => Chip(
                    label: Text(chip, style: const TextStyle(fontSize: 13)),
                    deleteIcon: const Icon(Icons.close, size: 16),
                    onDeleted: () =>
                        setState(() => _inputChips.remove(chip)),
                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                  ),
                )
                .toList(),
          ),
        ),
        const SizedBox(height: 16),

        // Choice Chips (left panel)
        InputDecorator(
          decoration: const InputDecoration(
            labelText: 'Choice Chips',
            border: OutlineInputBorder(),
            contentPadding: EdgeInsets.all(8),
          ),
          child: Wrap(
            spacing: 8,
            children: ['Option A', 'Option B', 'Option C']
                .map(
                  (chip) => ChoiceChip(
                    label: Text(chip),
                    selected: _selectedChoiceChip == chip,
                    onSelected: (selected) => setState(() =>
                        _selectedChoiceChip = selected ? chip : null),
                  ),
                )
                .toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildRightPanel() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 44), // align with left panel content

        // Choice Chips - Platforms
        InputDecorator(
          decoration: const InputDecoration(
            labelText: 'Choice Chips',
            border: OutlineInputBorder(),
            contentPadding: EdgeInsets.all(8),
          ),
          child: Wrap(
            spacing: 8,
            children: _platforms
                .map(
                  (p) => ChoiceChip(
                    avatar: Icon(p['icon'] as IconData, size: 18),
                    label: Text(p['label'] as String),
                    selected: _selectedPlatform == p['label'],
                    selectedColor:
                        Theme.of(context).colorScheme.primaryContainer,
                    onSelected: (_) => setState(
                        () => _selectedPlatform = p['label'] as String),
                  ),
                )
                .toList(),
          ),
        ),
        const SizedBox(height: 16),

        // Switch
        InputDecorator(
          decoration: const InputDecoration(
            labelText: 'Switch',
            border: OutlineInputBorder(),
            contentPadding:
                EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('This is a switch'),
              Switch(
                value: _switchValue,
                onChanged: (val) => setState(() => _switchValue = val),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),

        // Text Field (month/year)
        TextField(
          controller: _textFieldController,
          keyboardType: TextInputType.datetime,
          maxLength: 7,
          decoration: const InputDecoration(
            labelText: 'Text Field',
            border: OutlineInputBorder(),
            prefixIcon: Icon(Icons.calendar_today_outlined),
            counterText: '7 / 7',
          ),
        ),
        const SizedBox(height: 16),

        // Dropdown Field
        DropdownButtonFormField<String>(
          value: _selectedDropdown,
          decoration: const InputDecoration(
            labelText: 'Dropdown Field',
            border: OutlineInputBorder(),
          ),
          items: _countries
              .map((c) => DropdownMenuItem(value: c, child: Text(c)))
              .toList(),
          onChanged: (val) => setState(() => _selectedDropdown = val!),
        ),
        const SizedBox(height: 16),

        // Radio Group
        InputDecorator(
          decoration: const InputDecoration(
            labelText: 'Radio Group Model',
            border: OutlineInputBorder(),
            contentPadding:
                EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          ),
          child: Column(
            children: _radioOptions
                .map(
                  (option) => RadioListTile<String>(
                    title: Text(option),
                    value: option,
                    groupValue: _selectedRadio,
                    onChanged: (val) =>
                        setState(() => _selectedRadio = val!),
                    contentPadding: EdgeInsets.zero,
                    dense: true,
                  ),
                )
                .toList(),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Flutter Fast Forms Example',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w500),
        ),
        backgroundColor: const Color(0xFF2196F3),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 8, top: 8),
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
          ),
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth > 600;
          if (isWide) {
            return SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: _buildLeftPanel()),
                  const SizedBox(width: 24),
                  Expanded(child: _buildRightPanel()),
                ],
              ),
            );
          } else {
            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildLeftPanel(),
                  const SizedBox(height: 24),
                  _buildRightPanel(),
                ],
              ),
            );
          }
        },
      ),
    );
  }
}
