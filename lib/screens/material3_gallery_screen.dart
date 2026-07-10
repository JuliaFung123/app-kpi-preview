import 'package:flutter/material.dart';

/// Living catalog of default Material 3 components for UI design work.
class Material3GalleryScreen extends StatefulWidget {
  const Material3GalleryScreen({super.key});

  @override
  State<Material3GalleryScreen> createState() => _Material3GalleryScreenState();
}

class _Material3GalleryScreenState extends State<Material3GalleryScreen> {
  bool _switchValue = true;
  bool _checkboxValue = true;
  int _navIndex = 0;
  int _railIndex = 0;
  double _sliderValue = 0.5;
  _ComponentButtonSize _buttonSize = _ComponentButtonSize.s;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isWide = MediaQuery.sizeOf(context).width >= 840;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Material 3 Gallery'),
        actions: [
          IconButton(
            tooltip: 'Info',
            onPressed: () {
              showAboutDialog(
                context: context,
                applicationName: 'app_remake',
                applicationVersion: 'M3 component library',
                children: const [
                  Text(
                    'Built-in Flutter Material widgets. '
                    'Use this screen to preview tokens and components '
                    'before applying them to product screens.',
                  ),
                ],
              );
            },
            icon: const Icon(Icons.info_outline),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          _Section(
            title: 'Buttons',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SegmentedButton<_ComponentButtonSize>(
                  segments: const [
                    ButtonSegment(
                      value: _ComponentButtonSize.s,
                      label: Text('S 40'),
                    ),
                    ButtonSegment(
                      value: _ComponentButtonSize.xs,
                      label: Text('XS 32'),
                    ),
                  ],
                  selected: {_buttonSize},
                  onSelectionChanged: (value) {
                    setState(() => _buttonSize = value.first);
                  },
                ),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    FilledButton(
                      style: _buttonSize.filledStyle,
                      onPressed: () {},
                      child: const Text('Filled'),
                    ),
                    FilledButton.tonal(
                      style: _buttonSize.filledStyle,
                      onPressed: () {},
                      child: const Text('Tonal'),
                    ),
                    OutlinedButton(
                      style: _buttonSize.outlinedStyle,
                      onPressed: () {},
                      child: const Text('Outlined'),
                    ),
                    TextButton(
                      style: _buttonSize.textStyle,
                      onPressed: () {},
                      child: const Text('Text'),
                    ),
                    FilledButton.icon(
                      style: _buttonSize.filledStyle,
                      onPressed: () {},
                      icon: const Icon(Icons.add),
                      label: const Text('Icon'),
                    ),
                    IconButton.filled(
                      style: _buttonSize.iconStyle,
                      onPressed: () {},
                      icon: const Icon(Icons.add),
                    ),
                    IconButton.outlined(
                      style: _buttonSize.iconStyle,
                      onPressed: () {},
                      icon: const Icon(Icons.add),
                    ),
                  ],
                ),
              ],
            ),
          ),
          _Section(
            title: 'Inputs',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const _SeparatedLabelInput(label: 'Label'),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Checkbox(
                      value: _checkboxValue,
                      onChanged: (v) => setState(() => _checkboxValue = v!),
                    ),
                    const Text('Checkbox'),
                    const SizedBox(width: 24),
                    Switch(
                      value: _switchValue,
                      onChanged: (v) => setState(() => _switchValue = v),
                    ),
                    const Text('Switch'),
                  ],
                ),
                Slider(
                  value: _sliderValue,
                  onChanged: (v) => setState(() => _sliderValue = v),
                ),
              ],
            ),
          ),
          _Section(
            title: 'Chips',
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                FilterChip(
                  label: const Text('Filter'),
                  selected: true,
                  onSelected: (_) {},
                ),
                InputChip(label: const Text('Input'), onDeleted: () {}),
                ActionChip(label: const Text('Action'), onPressed: () {}),
              ],
            ),
          ),
          _Section(
            title: 'Cards & FAB',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(
                      'Elevated card using theme surface colors.',
                      style: theme.textTheme.bodyLarge,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                FloatingActionButton.extended(
                  onPressed: () {},
                  icon: const Icon(Icons.edit),
                  label: const Text('Extended FAB'),
                ),
              ],
            ),
          ),
          _Section(
            title: isWide
                ? 'Navigation rail (desktop)'
                : 'Navigation bar (mobile)',
            child: isWide
                ? NavigationRail(
                    selectedIndex: _railIndex,
                    onDestinationSelected: (i) =>
                        setState(() => _railIndex = i),
                    labelType: NavigationRailLabelType.all,
                    destinations: const [
                      NavigationRailDestination(
                        icon: Icon(Icons.home_outlined),
                        selectedIcon: Icon(Icons.home),
                        label: Text('Home'),
                      ),
                      NavigationRailDestination(
                        icon: Icon(Icons.search_outlined),
                        selectedIcon: Icon(Icons.search),
                        label: Text('Search'),
                      ),
                      NavigationRailDestination(
                        icon: Icon(Icons.settings_outlined),
                        selectedIcon: Icon(Icons.settings),
                        label: Text('Settings'),
                      ),
                    ],
                  )
                : NavigationBar(
                    selectedIndex: _navIndex,
                    onDestinationSelected: (i) => setState(() => _navIndex = i),
                    destinations: const [
                      NavigationDestination(
                        icon: Icon(Icons.home_outlined),
                        selectedIcon: Icon(Icons.home),
                        label: 'Home',
                      ),
                      NavigationDestination(
                        icon: Icon(Icons.search_outlined),
                        selectedIcon: Icon(Icons.search),
                        label: 'Search',
                      ),
                      NavigationDestination(
                        icon: Icon(Icons.settings_outlined),
                        selectedIcon: Icon(Icons.settings),
                        label: 'Settings',
                      ),
                    ],
                  ),
          ),
          _Section(
            title: 'Feedback',
            child: Wrap(
              spacing: 12,
              children: [
                FilledButton(
                  onPressed: () {
                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(const SnackBar(content: Text('SnackBar')));
                  },
                  child: const Text('Show SnackBar'),
                ),
                OutlinedButton(
                  onPressed: () {
                    showDialog<void>(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: const Text('Dialog'),
                        content: const Text('Material 3 alert dialog.'),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: const Text('Close'),
                          ),
                        ],
                      ),
                    );
                  },
                  child: const Text('Show dialog'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

enum _ComponentButtonSize {
  s(label: 'S', height: 40, horizontalPadding: 16),
  xs(label: 'XS', height: 32, horizontalPadding: 12);

  const _ComponentButtonSize({
    required this.label,
    required this.height,
    required this.horizontalPadding,
  });

  final String label;
  final double height;
  final double horizontalPadding;

  ButtonStyle get filledStyle => FilledButton.styleFrom(
    minimumSize: Size(0, height),
    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
    padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
  );

  ButtonStyle get outlinedStyle => OutlinedButton.styleFrom(
    minimumSize: Size(0, height),
    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
    padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
  );

  ButtonStyle get textStyle => TextButton.styleFrom(
    minimumSize: Size(0, height),
    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
    padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
  );

  ButtonStyle get iconStyle => IconButton.styleFrom(
    fixedSize: Size.square(height),
    minimumSize: Size.square(height),
    maximumSize: Size.square(height),
    padding: EdgeInsets.zero,
    iconSize: 20,
    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
  );
}

class _SeparatedLabelInput extends StatelessWidget {
  const _SeparatedLabelInput({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: theme.textTheme.labelLarge?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 10),
        const SizedBox(
          height: 56,
          child: TextField(
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              contentPadding: EdgeInsets.symmetric(horizontal: 16),
            ),
          ),
        ),
      ],
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }
}
