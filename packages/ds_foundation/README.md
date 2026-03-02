# ds_foundation

Reusable UI primitives that encode the design system's baseline interaction and layout patterns.

## What It Owns

- `DsText` for token-driven typography variants.
- `DsFocusRing` for accessible keyboard focus affordances.
- Motion constants and spacing/layout helpers.

## Usage

```dart
import 'package:ds_foundation/ds_foundation.dart';

Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: const [
    DsText('Section title', variant: DsTextVariant.title),
    DsGap.v(12),
    DsText('Supporting copy'),
  ],
);
```
