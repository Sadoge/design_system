import 'package:ds_tokens/ds_tokens.dart';
import 'package:flutter/material.dart';

import 'pages/button_page.dart';
import 'pages/dialog_page.dart';
import 'pages/input_page.dart';
import 'pages/list_item_page.dart';
import 'pages/typography_page.dart';

class CatalogShell extends StatefulWidget {
  const CatalogShell({super.key});

  @override
  State<CatalogShell> createState() => _CatalogShellState();
}

class _CatalogShellState extends State<CatalogShell> {
  int _selectedIndex = 0;
  DsThemeVariant _themeVariant = DsThemeVariant.light;
  double _textScale = 1;
  bool _highContrast = false;

  late final List<_CatalogEntry> _pages = [
    const _CatalogEntry(title: 'Buttons', child: ButtonPage()),
    const _CatalogEntry(title: 'Inputs', child: InputPage()),
    const _CatalogEntry(title: 'Dialogs', child: DialogPage()),
    const _CatalogEntry(title: 'List Items', child: ListItemPage()),
    const _CatalogEntry(title: 'Typography', child: TypographyPage()),
  ];

  @override
  Widget build(BuildContext context) {
    final themedChild = Builder(
      builder: (context) {
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(
            textScaler: TextScaler.linear(_textScale),
            highContrast: _highContrast,
          ),
          child: Builder(
            builder: (context) {
              final isCompact = MediaQuery.of(context).size.width < 1000;
              final selectedPage = _pages[_selectedIndex];

              return Scaffold(
                backgroundColor: context.dsColors.surface,
                appBar: AppBar(
                  title: Text(selectedPage.title),
                  backgroundColor: context.dsColors.surface,
                  foregroundColor: context.dsColors.onSurface,
                ),
                drawer: isCompact
                    ? Drawer(
                        child: _NavigationPane(
                          entries: _pages,
                          selectedIndex: _selectedIndex,
                          onSelected: (index) {
                            setState(() => _selectedIndex = index);
                            Navigator.of(context).pop();
                          },
                        ),
                      )
                    : null,
                body: isCompact
                    ? ListView(
                        padding: EdgeInsets.all(context.dsSpacing.md),
                        children: [
                          _ControlsPane(
                            themeVariant: _themeVariant,
                            textScale: _textScale,
                            highContrast: _highContrast,
                            onThemeChanged: (value) {
                              setState(() => _themeVariant = value);
                            },
                            onTextScaleChanged: (value) {
                              setState(() => _textScale = value);
                            },
                            onHighContrastChanged: (value) {
                              setState(() => _highContrast = value);
                            },
                          ),
                          SizedBox(height: context.dsSpacing.md),
                          selectedPage.child,
                        ],
                      )
                    : Row(
                        children: [
                          SizedBox(
                            width: 240,
                            child: _NavigationPane(
                              entries: _pages,
                              selectedIndex: _selectedIndex,
                              onSelected: (index) {
                                setState(() => _selectedIndex = index);
                              },
                            ),
                          ),
                          VerticalDivider(
                            width: 1,
                            thickness: 1,
                            color: context.dsColors.border,
                          ),
                          Expanded(
                            child: SingleChildScrollView(
                              padding: EdgeInsets.all(context.dsSpacing.lg),
                              child: selectedPage.child,
                            ),
                          ),
                          VerticalDivider(
                            width: 1,
                            thickness: 1,
                            color: context.dsColors.border,
                          ),
                          SizedBox(
                            width: 300,
                            child: _ControlsPane(
                              themeVariant: _themeVariant,
                              textScale: _textScale,
                              highContrast: _highContrast,
                              onThemeChanged: (value) {
                                setState(() => _themeVariant = value);
                              },
                              onTextScaleChanged: (value) {
                                setState(() => _textScale = value);
                              },
                              onHighContrastChanged: (value) {
                                setState(() => _highContrast = value);
                              },
                            ),
                          ),
                        ],
                      ),
              );
            },
          ),
        );
      },
    );

    return Theme(
      data: DsTheme.themeData(
        variant: _themeVariant,
        highContrast: _highContrast,
      ),
      child: themedChild,
    );
  }
}

class _CatalogEntry {
  const _CatalogEntry({
    required this.title,
    required this.child,
  });

  final String title;
  final Widget child;
}

class _NavigationPane extends StatelessWidget {
  const _NavigationPane({
    required this.entries,
    required this.selectedIndex,
    required this.onSelected,
  });

  final List<_CatalogEntry> entries;
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: context.dsColors.surfaceContainer,
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(context.dsSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Design System Catalog',
                style: context.dsTypography.title.copyWith(
                  color: context.dsColors.onSurface,
                ),
              ),
              SizedBox(height: context.dsSpacing.md),
              Expanded(
                child: ListView.separated(
                  itemCount: entries.length,
                  separatorBuilder: (_, __) =>
                      SizedBox(height: context.dsSpacing.xs),
                  itemBuilder: (context, index) {
                    final selected = selectedIndex == index;
                    return ListTile(
                      selected: selected,
                      selectedTileColor: context.dsColors.primaryContainer,
                      textColor: context.dsColors.onSurface,
                      selectedColor: context.dsColors.onPrimaryContainer,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(context.dsRadii.md),
                      ),
                      title: Text(entries[index].title),
                      onTap: () => onSelected(index),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ControlsPane extends StatelessWidget {
  const _ControlsPane({
    required this.themeVariant,
    required this.textScale,
    required this.highContrast,
    required this.onThemeChanged,
    required this.onTextScaleChanged,
    required this.onHighContrastChanged,
  });

  final DsThemeVariant themeVariant;
  final double textScale;
  final bool highContrast;
  final ValueChanged<DsThemeVariant> onThemeChanged;
  final ValueChanged<double> onTextScaleChanged;
  final ValueChanged<bool> onHighContrastChanged;

  @override
  Widget build(BuildContext context) {
    final spacing = context.dsSpacing;

    return ColoredBox(
      color: context.dsColors.surfaceContainer,
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(spacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Controls',
                style: context.dsTypography.title.copyWith(
                  color: context.dsColors.onSurface,
                ),
              ),
              SizedBox(height: spacing.md),
              Text(
                'Theme',
                style: context.dsTypography.label.copyWith(
                  color: context.dsColors.onSurface,
                ),
              ),
              SizedBox(height: spacing.xs),
              SegmentedButton<DsThemeVariant>(
                segments: const [
                  ButtonSegment(
                    value: DsThemeVariant.light,
                    label: Text('Light'),
                  ),
                  ButtonSegment(
                    value: DsThemeVariant.dark,
                    label: Text('Dark'),
                  ),
                  ButtonSegment(
                    value: DsThemeVariant.brand,
                    label: Text('Brand'),
                  ),
                ],
                selected: {themeVariant},
                onSelectionChanged: (selection) {
                  onThemeChanged(selection.first);
                },
              ),
              SizedBox(height: spacing.md),
              Text(
                'Text scale: ${textScale.toStringAsFixed(1)}x',
                style: context.dsTypography.label.copyWith(
                  color: context.dsColors.onSurface,
                ),
              ),
              Slider(
                min: 1,
                max: 2,
                divisions: 10,
                value: textScale,
                onChanged: onTextScaleChanged,
              ),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(
                  'High contrast',
                  style: context.dsTypography.body.copyWith(
                    color: context.dsColors.onSurface,
                  ),
                ),
                value: highContrast,
                onChanged: onHighContrastChanged,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
