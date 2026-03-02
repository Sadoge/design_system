import 'package:ds_tokens/ds_tokens.dart';
import 'package:flutter/material.dart';

import 'pages/button_page.dart';
import 'pages/dialog_page.dart';
import 'pages/feedback_page.dart';
import 'pages/input_page.dart';
import 'pages/list_item_page.dart';
import 'pages/surfaces_page.dart';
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
    const _CatalogEntry(title: 'Surfaces', child: SurfacesPage()),
    const _CatalogEntry(title: 'Feedback', child: FeedbackPage()),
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
              final content = isCompact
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
                        Padding(
                          padding: EdgeInsets.fromLTRB(
                            context.dsSpacing.lg,
                            context.dsSpacing.lg,
                            context.dsSpacing.md,
                            context.dsSpacing.lg,
                          ),
                          child: SizedBox(
                            width: 248,
                            child: _NavigationPane(
                              entries: _pages,
                              selectedIndex: _selectedIndex,
                              onSelected: (index) {
                                setState(() => _selectedIndex = index);
                              },
                            ),
                          ),
                        ),
                        Expanded(
                          child: SingleChildScrollView(
                            padding: EdgeInsets.symmetric(
                              vertical: context.dsSpacing.lg,
                            ),
                            child: Padding(
                              padding: EdgeInsets.only(
                                right: context.dsSpacing.md,
                              ),
                              child: selectedPage.child,
                            ),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.fromLTRB(
                            context.dsSpacing.md,
                            context.dsSpacing.lg,
                            context.dsSpacing.lg,
                            context.dsSpacing.lg,
                          ),
                          child: SizedBox(
                            width: 312,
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
                        ),
                      ],
                    );

              return Scaffold(
                backgroundColor: Colors.transparent,
                appBar: AppBar(
                  title: Text(selectedPage.title),
                  backgroundColor: Colors.transparent,
                  foregroundColor: context.dsColors.onSurface,
                  elevation: 0,
                ),
                drawer: isCompact
                    ? Drawer(
                        backgroundColor: Colors.transparent,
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
                body: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        context.dsColors.surface,
                        Color.lerp(
                              context.dsColors.surface,
                              context.dsColors.primary,
                              0.06,
                            ) ??
                            context.dsColors.surface,
                      ],
                    ),
                  ),
                  child: Stack(
                    children: [
                      Positioned(
                        top: -80,
                        right: -60,
                        child: _AmbientOrb(
                          size: 220,
                          color: context.dsColors.primary.withOpacity(0.11),
                        ),
                      ),
                      Positioned(
                        left: -40,
                        bottom: 48,
                        child: _AmbientOrb(
                          size: 180,
                          color: context.dsColors.success.withOpacity(0.08),
                        ),
                      ),
                      SafeArea(child: content),
                    ],
                  ),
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
    return SafeArea(
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              context.dsColors.surfaceContainer.withOpacity(0.94),
              context.dsColors.surface.withOpacity(0.9),
            ],
          ),
          borderRadius: BorderRadius.circular(context.dsRadii.lg),
          border: Border.all(color: context.dsColors.border.withOpacity(0.9)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 28,
              offset: const Offset(0, 18),
            ),
          ],
        ),
        child: Padding(
          padding: EdgeInsets.all(context.dsSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: EdgeInsets.all(context.dsSpacing.sm),
                decoration: BoxDecoration(
                  color: context.dsColors.primary.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(context.dsRadii.md),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Design System Catalog',
                      style: context.dsTypography.title.copyWith(
                        color: context.dsColors.onSurface,
                      ),
                    ),
                    SizedBox(height: context.dsSpacing.xxs),
                    Text(
                      'Scalable primitives, polished surfaces.',
                      style: context.dsTypography.label.copyWith(
                        color: context.dsColors.onSurface.withOpacity(0.7),
                      ),
                    ),
                  ],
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
                      trailing: Icon(
                        Icons.arrow_outward_rounded,
                        size: 18,
                        color: selected
                            ? context.dsColors.onPrimaryContainer
                            : context.dsColors.onSurface.withOpacity(0.5),
                      ),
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

    return SafeArea(
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              context.dsColors.surfaceContainer.withOpacity(0.94),
              context.dsColors.surface.withOpacity(0.9),
            ],
          ),
          borderRadius: BorderRadius.circular(context.dsRadii.lg),
          border: Border.all(color: context.dsColors.border.withOpacity(0.9)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 28,
              offset: const Offset(0, 18),
            ),
          ],
        ),
        child: Padding(
          padding: EdgeInsets.all(spacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: EdgeInsets.all(spacing.sm),
                decoration: BoxDecoration(
                  color: context.dsColors.primary.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(context.dsRadii.md),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: context.dsColors.primary.withOpacity(0.12),
                        borderRadius: BorderRadius.circular(context.dsRadii.sm),
                      ),
                      child: Icon(
                        Icons.tune_rounded,
                        size: 18,
                        color: context.dsColors.primary,
                      ),
                    ),
                    SizedBox(width: spacing.sm),
                    Text(
                      'Controls',
                      style: context.dsTypography.title.copyWith(
                        color: context.dsColors.onSurface,
                      ),
                    ),
                  ],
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

class _AmbientOrb extends StatelessWidget {
  const _AmbientOrb({
    required this.size,
    required this.color,
  });

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(
            colors: [
              color,
              color.withOpacity(0),
            ],
          ),
        ),
      ),
    );
  }
}
