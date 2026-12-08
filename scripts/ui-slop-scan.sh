#!/usr/bin/env bash
set -euo pipefail

ROOT="${1:-.}"
RECS=()

add_rec() {
  RECS+=("[$1] ($2) $3 -> FIX: $4")
}

EXCLUDES=(
  --exclude-dir=node_modules
  --exclude-dir=.git
  --exclude-dir=dist
  --exclude-dir=build
  --exclude-dir=.dart_tool
  --exclude-dir=test
)

echo "=== ANTISLOP + IMPECCABLE UI/UX SWEEP: $ROOT ==="

# 1. AI Slop Icons & Emoji UI
AI_ICONS=$( (grep -rn "${EXCLUDES[@]}" -E "auto_awesome|Sparkles|Wand2|smart_toy" "$ROOT/frontend/lib" "$ROOT/web/src" 2>/dev/null || true) | wc -l )
EMOJI_UI=$( (grep -rn "${EXCLUDES[@]}" -E "🚀|🔥|💡|📊|✨|⚡|✅" "$ROOT/frontend/lib" "$ROOT/web/src" 2>/dev/null || true) | wc -l )
echo "[ICONS] Generic AI icons: $AI_ICONS | UI Emoji hits: $EMOJI_UI"
if [ "$AI_ICONS" -gt 0 ]; then
  add_rec "HIGH" "Icons" "$AI_ICONS ikon AI generik ditemukan" "Ganti dengan ikon single-weight domain-spesifik"
fi
if [ "$EMOJI_UI" -gt 0 ]; then
  add_rec "HIGH" "Icons/Emoji" "$EMOJI_UI emoji ditemukan di source UI" "Ganti emoji fungsional dengan ikon vektor SVG/Material"
fi

# 2. Colors, Gradient Text & Surface Clutter (Impeccable Craft Floor)
AI_GRADIENTS=$( (grep -rn "${EXCLUDES[@]}" -E "purple|indigo|fuchsia|from-blue-.*to-purple|from-indigo-.*to-pink" "$ROOT/frontend/lib" "$ROOT/web/src" 2>/dev/null || true) | wc -l )
GRAD_TEXT=$( (grep -rn "${EXCLUDES[@]}" -E "bg-clip-text|ShaderMask" "$ROOT/frontend/lib" "$ROOT/web/src" 2>/dev/null || true) | wc -l )
BLUR_COUNT=$( (grep -rn "${EXCLUDES[@]}" -E "backdrop-blur|BackdropFilter" "$ROOT/frontend/lib" "$ROOT/web/src" 2>/dev/null || true) | wc -l )
LEFT_STRIPE=$( (grep -rn "${EXCLUDES[@]}" -E "border-l-4|Border\(left:" "$ROOT/frontend/lib" "$ROOT/web/src" 2>/dev/null || true) | wc -l )
echo "[COLORS/UX] Purple/Indigo tokens: $AI_GRADIENTS | Gradient text: $GRAD_TEXT | Glass/Blur: $BLUR_COUNT | Left-stripe: $LEFT_STRIPE"
if [ "$AI_GRADIENTS" -gt 0 ]; then
  add_rec "MEDIUM" "Colors" "$AI_GRADIENTS referensi warna purple/indigo/fuchsia" "Audit apakah sesuai DESIGN.md atau sisa default AI"
fi
if [ "$GRAD_TEXT" -gt 0 ]; then
  add_rec "MEDIUM" "UX/Type" "$GRAD_TEXT penggunaan gradient text (bg-clip-text/ShaderMask)" "Gunakan weight/size untuk penekanan, bukan gradient text"
fi
if [ "$LEFT_STRIPE" -gt 0 ]; then
  add_rec "LOW" "Cards/UX" "$LEFT_STRIPE colored left-stripe card terdeteksi" "Ganti dengan border 1px bersih + ornamen SVG ringan agar tidak tampak klise"
fi

# 3. Fonts (<11px & tabular numerals)
SMALL_FONTS=$( (grep -rn "${EXCLUDES[@]}" -E "fontSize:[[:space:]]*(8|9|10)(\.[0-9]+)?\b|text-\[(8|9|10)px\]" "$ROOT/frontend/lib" "$ROOT/web/src" 2>/dev/null || true) | wc -l )
TABULAR_COUNT=$( (grep -rn "${EXCLUDES[@]}" -E "tabularFigures|tabular-nums" "$ROOT/frontend/lib" "$ROOT/web/src" 2>/dev/null || true) | wc -l )
echo "[FONTS] Sub-11px font sizes: $SMALL_FONTS | Tabular numeral usages: $TABULAR_COUNT"
if [ "$SMALL_FONTS" -gt 0 ]; then
  add_rec "HIGH" "Fonts" "$SMALL_FONTS teks berukuran <11px" "Naikkan ke minimal 11px-12px demi keterbacaan"
fi

# 4. Card SVG / CustomPainter Ornaments
SVG_COUNT=$( (grep -rn "${EXCLUDES[@]}" "<svg" "$ROOT/web/src" 2>/dev/null || true) | wc -l )
PAINTER_COUNT=$( (grep -rn "${EXCLUDES[@]}" "CustomPaint" "$ROOT/frontend/lib" 2>/dev/null || true) | wc -l )
echo "[CARDS/SVG] Web <svg> count: $SVG_COUNT | Flutter CustomPaint count: $PAINTER_COUNT"
if [ -d "$ROOT/web/src" ] && [ "$SVG_COUNT" -lt 3 ]; then
  add_rec "MEDIUM" "Cards/SVG" "Minim ornamen <svg> di web/src ($SVG_COUNT ditemukan)" "Tambahkan pemanis <svg> corner contour / hairline grid ringan di card utama"
fi

# 5. Copy (Em dash)
EM_DASH=$( (grep -rn "${EXCLUDES[@]}" "—" "$ROOT/frontend/lib" "$ROOT/web/src" 2>/dev/null | grep -v "replaceAll('—'" || true) | wc -l )
echo "[COPY] Em dash (—) in UI: $EM_DASH"
if [ "$EM_DASH" -gt 0 ]; then
  add_rec "HIGH" "Copy" "$EM_DASH em dash (—) ditemukan pada UI" "Ganti dengan koma, titik dua, atau tanda kurung"
fi

echo ""
echo "=== ACTIONABLE RECOMMENDATIONS (${#RECS[@]} found) ==="
if [ "${#RECS[@]}" -eq 0 ]; then
  echo "UI/UX surface passes antislop + impeccable baseline checks."
else
  idx=1
  for rec in "${RECS[@]}"; do
    echo "$idx. $rec"
    idx=$((idx + 1))
  done
fi
echo "=== SWEEP COMPLETE ==="
