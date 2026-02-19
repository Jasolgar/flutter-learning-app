import 'package:flutter/material.dart';

/// A catalogue of the most common Flutter / Material 3 widgets.
///
/// Demonstrates: Typography, Buttons, Images, Icons, Cards,
/// Chips, Controls, Progress indicators, Dialogs, BottomSheets and Lists.
class WidgetsScreen extends StatefulWidget {
  const WidgetsScreen({super.key});

  @override
  State<WidgetsScreen> createState() => _WidgetsScreenState();
}

class _WidgetsScreenState extends State<WidgetsScreen> {
  bool _switchValue = false;
  double _sliderValue = 0.5;
  int _selectedChip = 0;
  bool _checkboxValue = true;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Common Widgets')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // ── Typography ──────────────────────────────────────────────────
          _Section(
            title: 'Typography',
            children: [
              Text('Display Small',
                  style: theme.textTheme.displaySmall),
              Text('Headline Medium',
                  style: theme.textTheme.headlineMedium),
              Text('Title Large', style: theme.textTheme.titleLarge),
              Text('Body Large', style: theme.textTheme.bodyLarge),
              Text('Body Medium', style: theme.textTheme.bodyMedium),
              Text('Label Small', style: theme.textTheme.labelSmall),
            ],
          ),

          // ── Buttons ─────────────────────────────────────────────────────
          _Section(
            title: 'Buttons',
            children: [
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  ElevatedButton(
                    onPressed: () {},
                    child: const Text('Elevated'),
                  ),
                  OutlinedButton(
                    onPressed: () {},
                    child: const Text('Outlined'),
                  ),
                  TextButton(
                    onPressed: () {},
                    child: const Text('Text'),
                  ),
                  FilledButton(
                    onPressed: () {},
                    child: const Text('Filled'),
                  ),
                  FilledButton.tonal(
                    onPressed: () {},
                    child: const Text('Tonal'),
                  ),
                  ElevatedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.add),
                    label: const Text('With Icon'),
                  ),
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.favorite),
                    tooltip: 'IconButton',
                  ),
                ],
              ),
            ],
          ),

          // ── Images & Icons ───────────────────────────────────────────────
          _Section(
            title: 'Images & Icons',
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.network(
                      'https://picsum.photos/id/10/120/90',
                      width: 120,
                      height: 90,
                      fit: BoxFit.cover,
                      errorBuilder: (_, _, _) => ColoredBox(
                        color:
                            theme.colorScheme.surfaceContainerHighest,
                        child: const SizedBox(
                          width: 120,
                          height: 90,
                          child: Icon(Icons.broken_image),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  const Column(
                    children: [
                      Icon(Icons.star, color: Colors.amber, size: 32),
                      Icon(Icons.favorite, color: Colors.red, size: 32),
                      Icon(Icons.flutter_dash,
                          color: Colors.blue, size: 32),
                    ],
                  ),
                  const SizedBox(width: 16),
                  Column(
                    children: [
                      CircleAvatar(
                        radius: 28,
                        backgroundImage: const NetworkImage(
                          'https://picsum.photos/id/20/100/100',
                        ),
                        onBackgroundImageError: (_, _) {},
                      ),
                      const SizedBox(height: 8),
                      const CircleAvatar(
                        radius: 28,
                        child: Text('FL'),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),

          // ── Cards & Containers ───────────────────────────────────────────
          _Section(
            title: 'Cards & Containers',
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    children: [
                      const Icon(Icons.info_outline, color: Colors.blue),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Card Title',
                                style: theme.textTheme.titleSmall),
                            Text(
                              'Elevation 2, rounded corners, InkWell ripple',
                              style: theme.textTheme.bodySmall,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: theme.colorScheme.tertiaryContainer,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: theme.colorScheme.tertiary),
                ),
                child: Text(
                  'Decorated Container — custom border & fill',
                  style: TextStyle(
                    color: theme.colorScheme.onTertiaryContainer,
                  ),
                ),
              ),
            ],
          ),

          // ── Chips ────────────────────────────────────────────────────────
          _Section(
            title: 'Chips',
            children: [
              Wrap(
                spacing: 8,
                runSpacing: 4,
                children: [
                  ...List<Widget>.generate(4, (i) {
                    const labels = ['All', 'Electronics', 'Sports', 'Home'];
                    return ChoiceChip(
                      label: Text(labels[i]),
                      selected: _selectedChip == i,
                      onSelected: (_) =>
                          setState(() => _selectedChip = i),
                    );
                  }),
                  const Chip(
                    label: Text('Default'),
                    avatar: Icon(Icons.tag, size: 16),
                  ),
                  ActionChip(
                    label: const Text('Action'),
                    avatar: const Icon(Icons.bolt, size: 16),
                    onPressed: () {},
                  ),
                ],
              ),
            ],
          ),

          // ── Controls ─────────────────────────────────────────────────────
          _Section(
            title: 'Controls',
            children: [
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                secondary: const Icon(Icons.toggle_on),
                title: const Text('Switch'),
                subtitle: Text(_switchValue ? 'On' : 'Off'),
                value: _switchValue,
                onChanged: (v) => setState(() => _switchValue = v),
              ),
              CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                secondary: const Icon(Icons.check_box_outlined),
                title: const Text('Checkbox'),
                value: _checkboxValue,
                onChanged: (v) =>
                    setState(() => _checkboxValue = v ?? false),
              ),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.linear_scale),
                title: Text(
                  'Slider — ${(_sliderValue * 100).round()}%',
                ),
                subtitle: Slider(
                  value: _sliderValue,
                  onChanged: (v) => setState(() => _sliderValue = v),
                ),
              ),
            ],
          ),

          // ── Progress Indicators ──────────────────────────────────────────
          _Section(
            title: 'Progress Indicators',
            children: [
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  const CircularProgressIndicator(),
                  Column(
                    children: [
                      const Text('Indeterminate'),
                      const SizedBox(height: 4),
                      const SizedBox(
                        width: 160,
                        child: LinearProgressIndicator(),
                      ),
                      const SizedBox(height: 12),
                      const Text('Determinate'),
                      const SizedBox(height: 4),
                      SizedBox(
                        width: 160,
                        child: LinearProgressIndicator(
                          value: _sliderValue,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 8),
            ],
          ),

          // ── Feedback ─────────────────────────────────────────────────────
          _Section(
            title: 'Feedback Widgets',
            children: [
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  ElevatedButton(
                    onPressed: () =>
                        ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: const Text('Hello from SnackBar!'),
                        action: SnackBarAction(
                          label: 'Dismiss',
                          onPressed: () {},
                        ),
                      ),
                    ),
                    child: const Text('SnackBar'),
                  ),
                  ElevatedButton(
                    onPressed: () => showDialog<void>(
                      context: context,
                      builder: (_) => AlertDialog(
                        title: const Text('Alert Dialog'),
                        content:
                            const Text('Confirm or cancel this action.'),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: const Text('Cancel'),
                          ),
                          FilledButton(
                            onPressed: () => Navigator.pop(context),
                            child: const Text('OK'),
                          ),
                        ],
                      ),
                    ),
                    child: const Text('AlertDialog'),
                  ),
                  ElevatedButton(
                    onPressed: () => showModalBottomSheet<void>(
                      context: context,
                      showDragHandle: true,
                      builder: (_) => Padding(
                        padding: const EdgeInsets.fromLTRB(24, 0, 24, 32),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'Modal Bottom Sheet',
                              style: theme.textTheme.titleLarge,
                            ),
                            const SizedBox(height: 8),
                            const Text(
                              'Swipe down or tap the button to dismiss.',
                            ),
                            const SizedBox(height: 16),
                            SizedBox(
                              width: double.infinity,
                              child: FilledButton(
                                onPressed: () => Navigator.pop(context),
                                child: const Text('Close'),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    child: const Text('BottomSheet'),
                  ),
                ],
              ),
            ],
          ),

          // ── List Items ───────────────────────────────────────────────────
          _Section(
            title: 'List Items',
            children: List<Widget>.generate(
              3,
              (i) => ListTile(
                leading: CircleAvatar(child: Text('${i + 1}')),
                title: Text('List Item ${i + 1}'),
                subtitle: const Text('Supporting text'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {},
              ),
            ),
          ),

          const SizedBox(height: 80),
        ],
      ),
    );
  }
}

// ─── _Section helper ──────────────────────────────────────────────────────────

class _Section extends StatelessWidget {
  const _Section({required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Row(
            children: [
              Text(
                title,
                style: Theme.of(context)
                    .textTheme
                    .titleMedium
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(width: 8),
              const Expanded(child: Divider()),
            ],
          ),
        ),
        ...children,
        const SizedBox(height: 24),
      ],
    );
  }
}
