# ds_tokens

Semantic design tokens and the shared theme contract for the design system.

## What It Owns

- Semantic color roles for light, dark, and brand themes.
- Spacing, radii, and typography scales.
- `DsTheme`, which applies the token set as `ThemeExtension`s to a Flutter subtree.

## Usage

```dart
import 'package:ds_tokens/ds_tokens.dart';

DsTheme(
  variant: DsThemeVariant.brand,
  child: Builder(
    builder: (context) {
      final colors = context.dsColors;
      return Container(color: colors.surface);
    },
  ),
);
```
