# Reference: Lightweight SVG & CustomPainter Card Ornaments

Semua pemanis wajib **geometris, ringan (< 1KB), ter-clip (`overflow-hidden` / `ClipRRect`), dan `pointer-events-none`**.

## 1. Web (React / JSX) — Topographic Corner Arc (Opacity 6%)

```tsx
<div className="relative overflow-hidden rounded-2xl border border-slate-200 bg-white p-5">
  <svg
    aria-hidden="true"
    viewBox="0 0 120 120"
    className="pointer-events-none absolute -right-4 -top-4 h-28 w-28 text-teal-600 opacity-[0.06]"
    fill="none"
  >
    <circle cx="88" cy="32" r="24" stroke="currentColor" strokeWidth="1.5" />
    <circle cx="88" cy="32" r="42" stroke="currentColor" strokeWidth="1.2" strokeDasharray="4 4" />
    <circle cx="88" cy="32" r="60" stroke="currentColor" strokeWidth="1" />
  </svg>
  <div className="relative z-10">{/* Card content */}</div>
</div>
```

## 2. Web (React / JSX) — Architectural Hairline Grid Corner

```tsx
<svg
  aria-hidden="true"
  viewBox="0 0 96 96"
  className="pointer-events-none absolute bottom-0 right-0 h-24 w-24 text-slate-900 opacity-[0.04]"
  fill="none"
>
  <path d="M16 0V96M40 0V96M64 0V96M88 0V96M0 16H96M0 40H96M0 64H96M0 88H96" stroke="currentColor" strokeWidth="1" />
</svg>
```

## 3. Flutter — Lightweight `CustomPainter` Card Corner Arc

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
