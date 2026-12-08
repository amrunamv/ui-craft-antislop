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
  --exclude-dir=target
  --exclude-dir=vendor
  --exclude-dir=__pycache__
  --exclude-dir=.venv
  --exclude-dir=venv
  --exclude-dir=test
  --exclude-dir=tests
  --exclude-dir=__tests__
)

UI_INCLUDES=(
  --include="*.tsx" --include="*.jsx" --include="*.ts" --include="*.js"
  --include="*.vue" --include="*.svelte" --include="*.astro" --include="*.html"
  --include="*.css" --include="*.scss" --include="*.dart" --include="*.swift"
  --include="*.kt" --include="*.java" --include="*.xml" --include="*.php"
  --include="*.erb" --include="*.cshtml" --include="*.razor"
)

echo "=== UI-CRAFT-ANTISLOP POLYGLOT SWEEP: $ROOT ==="

# Detect UI stacks
UI_STACKS=()
find "$ROOT" -maxdepth 3 -name "package.json" ! -path "*/node_modules/*" | grep -q . && UI_STACKS+=("Web(JS/TS/React/Vue/Svelte/Astro)")
find "$ROOT" -maxdepth 3 -name "pubspec.yaml" | grep -q . && UI_STACKS+=("Flutter/Dart")
find "$ROOT" -maxdepth 3 \( -name "*.xcodeproj" -o -name "Package.swift" \) | grep -q . && UI_STACKS+=("SwiftUI/iOS")
find "$ROOT" -maxdepth 3 \( -name "build.gradle" -o -name "build.gradle.kts" \) | grep -q . && UI_STACKS+=("Android/Compose/XML")
find "$ROOT" -maxdepth 3 -name "*.csproj" | grep -q . && UI_STACKS+=("Blazor/Razor/.NET")
find "$ROOT" -maxdepth 3 -name "composer.json" | grep -q . && UI_STACKS+=("PHP/Blade")
find "$ROOT" -maxdepth 3 -name "Gemfile" | grep -q . && UI_STACKS+=("Ruby/ERB")
echo "Detected UI stacks: ${UI_STACKS[*]:-HTML/CSS/Generic}"

# 1. AI Slop Icons & Emoji UI
AI_ICONS=$( (grep -rn "${EXCLUDES[@]}" "${UI_INCLUDES[@]}" -E "auto_awesome|Sparkles|Wand2|smart_toy|MagicWand" "$ROOT" 2>/dev/null || true) | wc -l )
EMOJI_UI=$( (grep -rn "${EXCLUDES[@]}" "${UI_INCLUDES[@]}" -E "🚀|🔥|💡|📊|✨|⚡|✅" "$ROOT" 2>/dev/null || true) | wc -l )
echo "[ICONS] Generic AI icons: $AI_ICONS | UI Emoji hits: $EMOJI_UI"
if [ "$AI_ICONS" -gt 0 ]; then
  add_rec "HIGH" "Icons" "$AI_ICONS ikon AI generik ditemukan" "Ganti dengan ikon single-weight domain-spesifik"
fi
if [ "$EMOJI_UI" -gt 0 ]; then
  add_rec "HIGH" "Icons/Emoji" "$EMOJI_UI emoji ditemukan di source UI" "Ganti emoji fungsional dengan ikon vektor SVG/Material/SF Symbols"
fi

# 2. Colors, Gradient Text & Surface Clutter
AI_GRADIENTS=$( (grep -rn "${EXCLUDES[@]}" "${UI_INCLUDES[@]}" -E "purple|indigo|fuchsia|from-blue-.*to-purple|from-indigo-.*to-pink" "$ROOT" 2>/dev/null || true) | wc -l )
GRAD_TEXT=$( (grep -rn "${EXCLUDES[@]}" "${UI_INCLUDES[@]}" -E "bg-clip-text|ShaderMask" "$ROOT" 2>/dev/null || true) | wc -l )
LEFT_STRIPE=$( (grep -rn "${EXCLUDES[@]}" "${UI_INCLUDES[@]}" -E "border-l-4|Border\(left:" "$ROOT" 2>/dev/null || true) | wc -l )
echo "[COLORS/UX] Purple/Indigo tokens: $AI_GRADIENTS | Gradient text: $GRAD_TEXT | Left-stripe: $LEFT_STRIPE"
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
SMALL_FONTS=$( (grep -rn "${EXCLUDES[@]}" "${UI_INCLUDES[@]}" -E "fontSize:[[:space:]]*(8|9|10)(\.[0-9]+)?\b|font-size:[[:space:]]*(8|9|10)px|text-\[(8|9|10)px\]|\b(8|9|10)\.sp\b" "$ROOT" 2>/dev/null || true) | wc -l )
TABULAR_COUNT=$( (grep -rn "${EXCLUDES[@]}" "${UI_INCLUDES[@]}" -E "tabularFigures|tabular-nums|fontVariantNumeric" "$ROOT" 2>/dev/null || true) | wc -l )
echo "[FONTS] Sub-11px font sizes: $SMALL_FONTS | Tabular numeral usages: $TABULAR_COUNT"
if [ "$SMALL_FONTS" -gt 0 ]; then
  add_rec "HIGH" "Fonts" "$SMALL_FONTS teks berukuran <11px" "Naikkan ke minimal 11px-12px demi keterbacaan"
fi

# 4. Card SVG / Vector Ornaments
VECTOR_ORNAMENTS=$( (grep -rn "${EXCLUDES[@]}" "${UI_INCLUDES[@]}" -E "<svg|CustomPaint|Canvas\(" "$ROOT" 2>/dev/null || true) | wc -l )
echo "[CARDS/SVG] Vector/SVG/Canvas ornament usages: $VECTOR_ORNAMENTS"
if [ "$VECTOR_ORNAMENTS" -lt 2 ]; then
  add_rec "MEDIUM" "Cards/SVG" "Minim ornamen SVG/Vector ($VECTOR_ORNAMENTS ditemukan)" "Tambahkan pemanis SVG/Canvas corner contour ringan pada card utama"
fi

# 5. Copy (Em dash in UI)
EM_DASH=$( (grep -rn "${EXCLUDES[@]}" "${UI_INCLUDES[@]}" "—" "$ROOT" 2>/dev/null | grep -v "replaceAll('—'" | grep -v "\* P-GO SUPERAPP —" || true) | wc -l )
echo "[COPY] Em dash (—) in UI: $EM_DASH"
if [ "$EM_DASH" -gt 0 ]; then
  add_rec "HIGH" "Copy" "$EM_DASH em dash (—) ditemukan pada UI" "Ganti dengan koma, titik dua, atau tanda kurung"
fi

echo ""
echo "=== ACTIONABLE RECOMMENDATIONS (${#RECS[@]} found) ==="
if [ "${#RECS[@]}" -eq 0 ]; then
  echo "UI/UX surface passes polyglot ui-craft-antislop baseline checks."
else
  idx=1
  for rec in "${RECS[@]}"; do
    echo "$idx. $rec"
    idx=$((idx + 1))
  done
fi
echo "=== SWEEP COMPLETE ==="
