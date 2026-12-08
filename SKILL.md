---
name: ui-craft-antislop
description: >-
  Unified Polyglot Clean UI/UX & Anti-Slop Craftsmanship skill (merging Impeccable
  UX architecture, 7-axis Anti-Slop filter, and SVG/Vector card craft) across all
  languages & UI frameworks (HTML/CSS, React/Next/Vue/Svelte/Astro, Flutter/Dart,
  SwiftUI, Jetpack Compose, PHP Blade, Django/Jinja, Rails ERB, Blazor/Razor).
  Triggers on: ui-craft-antislop, anti slop ai, audit card warna font icon,
  pemanis svg, percantik card anti slop, clean ui ux, audit ui ux.
---

# Anti-Slop + Impeccable UI/UX Craft — Unified Audit & Refinement Playbook

Skill ini menggabungkan **7-Axis Anti-Slop Filter**, **SVG/CustomPainter Card Craft**, dan **Impeccable Craft Floor** (*Visual Hierarchy, Information Architecture, Cognitive Load, Spacing Rhythm, & State Resilience*) untuk menghasilkan UI/UX yang bersih, terstruktur, dan berkarakter di Web maupun Flutter.

Katalog pemanis SVG (Web) dan `CustomPainter` (Flutter) tersedia di [svg-card-ornaments.md](./references/svg-card-ornaments.md).

---

## Alur Eksekusi (5 Fase)

```text
1. Full UI/UX & 7-Axis Sweep      ──► Jalankan ./scripts/ui-slop-scan.sh <TARGET_PATH>
2. Surface Mode & Confirm Gate    ──► Tentukan mode (Operate/Persuade/Read/Experience) & KONFIRMASI user
3. Clean UX & Hierarchy Pass      ──► Distill nested cards, perbaiki spacing rhythm, states, & UX copy
4. Color, Font, Icon & SVG Craft  ──► Rapikan palet, skala 1:3, tabular angka, single-weight icon, & SVG
5. Verification & Comparison Gate ──► Uji build/analyze & sajikan tabel Before vs After
```

---

## Aturan Konfirmasi Perbaikan (Wajib)

1. **Mode Default (Audit / Cek / Uji):** Apabila pengguna belum secara eksplisit memerintahkan untuk langsung mengedit kode:
   - Jalankan **Fase 1** (`bash ./scripts/ui-slop-scan.sh <TARGET_PATH>`) saja (read-only).
   - Sajikan daftar temuan & rekomendasi UI/UX bernomor (`[HIGH]` / `[MEDIUM]` / `[LOW]`) lengkap dengan lokasi dan langkah perbaikannya.
   - **Wajib berhenti dan berikan pilihan kepada pengguna sebelum mengedit file apa pun**, dengan format pilihan berikut:
     > **Apakah perbaikan ingin dijalankan?**
     > 1. Terapkan **semua** rekomendasi (`1–N`)
     > 2. Terapkan **nomor tertentu** saja (sebutkan nomornya)
     > 3. **Tidak perlu perbaikan** (cukup laporan audit)
   - Dilarang keras mengubah file sebelum pengguna memilih opsi `1` atau `2`.
2. **Mode Eksekusi Langsung:** Hanya jalankan Fase 3–4 (pengeditan kode) jika pengguna sudah memilih opsi `1`/`2` atau sejak awal meminta perbaikan langsung (mis. *"fix semua"*, *"perbaiki sekarang"*).

---

## 1. Surface Mode & Clean UX Architecture (Impeccable)

Sebelum memberi rekomendasi, kenali mode permukaan:
- **`Operate`** (App UI, Dashboard, Admin, Settings): Prioritaskan *scanability*, konsistensi, kepadatan informasi yang bersih, dan alur tugas cepat.
- **`Persuade`** (Landing Page, Promo, Pricing): Prioritaskan fokus CTA dan visual produk nyata.
- **`Read`** (Docs, FAQ, Help Center): Prioritaskan keterbacaan (`65–75ch` measure) dan struktur teks.
- **`Experience`** (Showcase, Galeri): Biarkan artefak visual memimpin.

### Aturan Clean UX Wajib:
1. **Anti-Nested Cards (`Distill`):** Jangan menumpuk card di dalam card. Ubah nested card menjadi pemisah spacing atau garis tipis `1px` agar hierarki bersih dan bebas clutter.
2. **Spacing & Visual Rhythm:** Kelompokkan elemen terkait secara rapat, beri jarak antar-grup lebih lega, dan pastikan **jarak di atas heading lebih besar daripada di bawahnya**.
3. **Interactive States Lengkap (`Harden`):** Setiap layar/komponen data wajib memiliki state **loading**, **empty** (informatif + CTA), **error** (menjelaskan masalah + tombol pemulihan), **disabled**, dan **focus**.
4. **Modal Hanya Jika Perlu:** Jangan memaksa user masuk modal untuk tugas sederhana yang tidak butuh interupsi.
5. **UX Copy Jelas (`Clarify`):** Label tombol menyebutkan aksinya (bukan *"Klik di sini"* / *"Lanjut"* yang ambigu); pesan error menyebutkan penyebab dan cara mengatasinya.

---

## 2. Card Craft & Pemanis SVG / `CustomPainter`

- **Anti-Empty Card:** Card ringkasan/KPI/Wallet/Layanan tidak boleh hanya berisi kotak putih polos + teks. Berikan minimal satu **aksen vektor geometris ringan** (`<svg>` inline di Web atau `CustomPainter` di Flutter, opacity `4–8%`, `pointer-events-none` / `IgnorePointer`, dan ter-clip `overflow-hidden` / `ClipRRect`).
- **Anti-Cookie-Cutter:** Hindari grid KPI 3–4 kartu identik dengan angka fiktif; gunakan tabel padat atau komposisi asimetris bila lebih sesuai.
- **Banned Surface Clichés:** Blokir *colored `border-left`/`border-right`* > 1px, blokir *gradient text*, blokir `backdrop-blur` dekoratif di semua kartu, dan blokir *zero-offset colored halo*.

---

## 3. Warna, Font & Ikon Hygiene

- **Warna & Kontras:** Kontras teks & placeholder minimal `4.5:1` (`3:1` teks besar). Di atas permukaan berwarna, **tint teks sekunder dari hue latar tersebut — jangan pakai abu-abu redup**. Blokir slop generasi 1 (dark `#09090b` + `purple-indigo`) & generasi 2 (cream `#F4F1EA` + terracotta klise).
- **Font & Tipografi:** Skala 1:3 yang tegas antara heading dan body, floor minimum `11px–12px`, tanpa *eyebrow kicker ALL-CAPS* di atas heading, tanpa *orphan word*, dan wajib `tabular-nums` / `FontFeature.tabularFigures()` untuk semua angka/mata uang.
- **Ikon & Vektor:** Blokir emoji (`🚀`, `🔥`, `📊`, `💡`, `✅`, `⚡`) dan ikon AI generik (`auto_awesome`, `Sparkles`, `Wand2`, `smart_toy`). Gunakan ikon vektor *single-weight* konsisten.

---

## Fase 1: Diagnostic Scan

```bash
bash ./scripts/ui-slop-scan.sh <TARGET_PATH>
```

---

## Fase 5: Verification & Before-vs-After Gate

1. Jalankan `npm run build` (Web) dan `flutter analyze --no-pub` (Flutter).
2. Sajikan **Rekomendasi UI/UX & Anti-Slop Bernomor**, lalu setelah perbaikan diterapkan, sajikan tabel **Before vs After** (card SVG, nested card/clutter, warna/kontras, font `<11px` & tabular, ikon/emoji, dan hasil build).
