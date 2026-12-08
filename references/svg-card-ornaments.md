# Reference: Lightweight Polyglot SVG & Vector Card Ornaments

Semua pemanis wajib **geometris, ringan (< 1KB), ter-clip (`overflow-hidden` / `ClipRRect` / `.clipped()`), dan non-interaktif (`pointer-events-none` / `IgnorePointer`)**.

## 1. HTML / React / Vue / Svelte / Blade / ERB / Razor — Topographic Corner SVG

```html
<div class="relative overflow-hidden rounded-2xl border border-slate-200 bg-white p-5">
  <svg
    aria-hidden="true"
    viewBox="0 0 120 120"
    class="pointer-events-none absolute -right-4 -top-4 h-28 w-28 text-teal-600 opacity-[0.06]"
    fill="none"
  >
    <circle cx="88" cy="32" r="24" stroke="currentColor" stroke-width="1.5" />
    <circle cx="88" cy="32" r="42" stroke="currentColor" stroke-width="1.2" stroke-dasharray="4 4" />
    <circle cx="88" cy="32" r="60" stroke="currentColor" stroke-width="1" />
  </svg>
  <div class="relative z-10"><!-- Card content --></div>
</div>
```

## 2. Flutter (Dart) — Lightweight `CustomPainter`

```dart
class CardCornerAccentPainter extends CustomPainter {
  final Color color;
  const CardCornerAccentPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color.withValues(alpha: 0.06)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.25;
    final center = Offset(size.width - 12, 12);
    canvas.drawCircle(center, 22, paint);
    canvas.drawCircle(center, 38, paint);
    canvas.drawCircle(center, 54, paint);
  }

  @override
  bool shouldRepaint(covariant CardCornerAccentPainter oldDelegate) =>
      oldDelegate.color != color;
}
```

## 3. Jetpack Compose (Kotlin) — `Canvas` Corner Arc

```kotlin
Canvas(modifier = Modifier.matchParentSize()) {
    val center = Offset(size.width - 12.dp.toPx(), 12.dp.toPx())
    listOf(22.dp, 38.dp, 54.dp).forEach { r ->
        drawCircle(
            color = accentColor.copy(alpha = 0.06f),
            radius = r.toPx(),
            center = center,
            style = Stroke(width = 1.25.dp.toPx())
        )
    }
}
```

## 4. SwiftUI (Swift) — `ZStack` Geometric Corner Rings

```swift
ZStack(alignment: .topTrailing) {
    ForEach([44.0, 76.0, 108.0], id: \.self) { diameter in
        Circle()
            .stroke(accentColor.opacity(0.06), lineWidth: 1.25)
            .frame(width: diameter, height: diameter)
            .offset(x: 16, y: -16)
    }
}
.allowsHitTesting(false)
```
