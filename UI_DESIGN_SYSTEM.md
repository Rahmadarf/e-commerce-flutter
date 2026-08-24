# UI Upgrade Design System — EcoGlobal E-Commerce

## 1. Ringkasan Masalah Saat Ini

Proyek menggunakan `Colors.blue` Material default di seluruh layar. Beberapa masalah:

- **Tidak ada design token**: setiap file hardcode warna sendiri-sendiri, tidak konsisten.
- **Gradient hardcoded** (`Colors.blue` → `Colors.blueAccent`) tidak punya nilai hex eksplisit.
- **Border radius** campur: 10, 15, 20, 30, 35 — tidak ada sistem.
- **Typography** tidak konsisten: ukuran font 14, 16, 17, 18, 23, 25, 32 tanpa scale.
- **Spacing** acak: 8, 10, 15, 16, 19, 20, 24, 25.
- **Tidak ada dark mode** support.
- **Tidak ada elevation system** — shadow hanya di `CartItemSamples.dart`.
- **`CartPage`** menggunakan `height: 700` fix (bukan flexible layout).
- **`HomePage`** bottom nav dan body section pakai warna blue berbeda-beda.

---

## 2. Palet Warna

### Primary Blue (Brand)

| Token | Hex | Usage |
|-------|-----|-------|
| `primary` | `#1565C0` | Buttons utama, CTA, active states |
| `primaryLight` | `#42A5F5` | Hover, secondary accents, badge bg |
| `primaryDark` | `#0D47A1` | Gradient end, text on light blue bg |
| `primaryContainer` | `#E3F2FD` | Light bg behind primary elements |

### Neutrals

| Token | Hex | Usage |
|-------|-----|-------|
| `surface` | `#FAFAFA` | App background (bukan putih pure) |
| `surfaceWhite` | `#FFFFFF` | Card bg, input bg |
| `onSurface` | `#1C1C1E` | Primary text |
| `onSurfaceMuted` | `#6E6E73` | Secondary text, hints |
| `divider` | `#E5E5EA` | Borders, separators |
| `overlay` | `#000000` dengan opacity 0.5 | Dialog, modal backdrops |

### Semantic Colors

| Token | Hex | Usage |
|-------|-----|-------|
| `success` | `#34C759` | Confirmed, available stock |
| `warning` | `#FF9500` | Low stock, pending |
| `error` | `#FF3B30` | Delete, errors, validation |
| `inverse` | `#FFFFFF` | Text on dark/colored bg |

### Dark Mode Tokens (opsional, future)

| Token | Hex | Usage |
|-------|-----|-------|
| `bgDark` | `#0D0D0D` | Dark screen bg |
| `surfaceDark` | `#1C1C1E` | Dark card bg |
| `borderDark` | `#38383A` | Dark dividers |
| `textDark` | `#F5F5F7` | Dark primary text |

---

## 3. Typography Scale

Gunakan **font family `Google Fonts`** — rekomendasi: **Inter** (clean, modern, sangat readable di mobile).

| Style | Size | Weight | Token | Usage |
|-------|------|--------|-------|-------|
| `display` | 32sp | 700 | `h1` | Page title (Login "Welcome Back") |
| `headline` | 25sp | 700 | `h2` | Section title ("Categories", "Best Item") |
| `title` | 18sp | 600 | `h3` | Card title, price |
| `subtitle` | 16sp | 500 | `bodyLg` | Body text, nav labels |
| `body` | 14sp | 400 | `bodyMd` | Descriptions, hints |
| `caption` | 12sp | 400 | `caption` | Timestamps, small labels |
| `overline` | 11sp | 500 | `overline` | Tags, badges |

---

## 4. Border Radius Scale

| Token | Value | Usage |
|-------|-------|-------|
| `radiusSm` | `8` | Icon buttons, small chips |
| `radiusMd` | `12` | Input fields, avatar |
| `radiusLg` | `16` | Cards, chat bubbles |
| `radiusXl` | `24` | Large containers, profile section |
| `radiusFull` | `999` | Pill buttons, badges, avatars |

---

## 5. Spacing Scale (4px base)

| Token | Value |
|-------|-------|
| `space1` | `4` |
| `space2` | `8` |
| `space3` | `12` |
| `space4` | `16` |
| `space5` | `20` |
| `space6` | `24` |
| `space8` | `32` |
| `space10` | `40` |

---

## 6. Elevation / Shadow Scale

| Level | Blur | Spread | Offset Y | Opacity | Usage |
|-------|------|--------|----------|---------|-------|
| `e1` | `4` | `0` | `2` | `8%` | Floating chip, FAB |
| `e2` | `8` | `0` | `4` | `8%` | Cards, list tiles |
| `e3` | `16` | `0` | `8` | `12%` | Dialog, modal sheet |
| `e4` | `24` | `0` | `12` | `16%` | Bottom nav, tooltip |

---

## 7. Rekomendasi Per Screen

### 7.1 Login Page & Register Page

**Perubahan:**
- Ganti `Colors.blue` → `Color(0xFF1565C0)` (primary)
- Ganti `Colors.blueAccent` → `Color(0xFF42A5F5)` (primaryLight)
- Background: gunakan **gradient vertical** dari `primaryContainer` (#E3F2FD) ke `surface` (#FAFAFA), bukan putih polos.
- Input field: tambahkan **left accent border** (4px) berwarna primary, radius `radiusMd`.
- Button: gunakan **gradient horizontal** primary → primaryLight, shadow `e2`, radius `radiusFull`.
- Logo avatar: tambahkan **ring border** 3px berwarna primary, shadow `e1`.

### 7.2 Home Page (`home_page.dart`)

**Perubahan:**
- `HomeAppBar`: ganti background putih → `surfaceWhite`, tambahkan **bottom shadow** `e1`.
- Search bar: background `surface`, border `divider`, radius `radiusFull`.
- Section header ("Categories", "Best Item"): ukuran `headline` (25sp) → turun ke `title` (18sp) untuk konsistensi. Warna: `onSurface` bukan blue.
- `ItemWidget` card: background `surfaceWhite`, shadow `e2`, radius `radiusLg`. Discount badge: gradient primary → primaryLight.
- Bottom curved nav: ganti `Colors.blue` → `primary`, tambahkan shadow `e4`.
- Body container (biru dengan rounded top): ubah ke **gradient primaryDark → primary**, radius `radiusXl` di top corners.

### 7.3 Cart Page (`cart_page.dart`)

**Perubahan:**
- Hapus `height: 700` — ganti `Expanded` atau `Flexible` agar responsif.
- `CartAppBar`: background `surfaceWhite`, shadow `e1`.
- Body container biru: ganti ke gradient `primaryDark → primary`.
- Coupon row: icon circle → gradient primary, radius `radiusFull`.
- `CartBottomNavbar`: background `surfaceWhite`, shadow `e3`, border-top `divider`.

### 7.4 Cart Item (`CartItemSamples.dart`)

**Perubahan:**
- Card: radius `radiusLg`, shadow `e2`.
- Radio button: ganti ke **custom toggle** dengan warna primary.
- Quantity controls: gunakan pill container dengan border `divider`, bukan shadow putih (terlihat aneh).
- Delete icon: gunakan `error` color, tambahkan `Radius.circular(radiusSm)` bg.

### 7.5 Categories Widget (`CategoriesWidget.dart`)

**Perubahan:**
- Category chip: background `primaryContainer` (bukan putih), border `primary` dengan opacity 20%.
- Active state (jika nanti ditambah): background `primary`, text `inverse`.

### 7.6 Account Page (`account_page.dart`)

**Perubahan:**
- Profile card gradient: ganti ke `primary` → `primaryDark` (saat ini `blue` → `blueAccent`).
- Setting items: gunakan `surfaceWhite` dengan shadow `e1`, radius `radiusLg`.
- Icon container: tambahkan bg `primaryContainer` (bukan langsung icon berwarna).
- Logout dialog: gunakan `error` color untuk tombol delete action.

### 7.7 Chat Pages (`list_chat.dart` & `detail_chat.dart`)

**Perubahan:**
- List page: active tab indicator → underline tebal warna `primary` (bukan TextButton).
- Chat bubble (my message): gradient `primary` → `primaryLight`.
- Chat bubble (their message): background `divider` (bukan grey.shade300).
- Input field: background `surface`, border `divider`, radius `radiusLg`.
- Send button: circular, gradient primary, shadow `e1`.

### 7.8 Change Password Page

**Perubahan:**
- App bar: background `surfaceWhite`, shadow `e1`.
- Input fields: sama seperti Login page (left accent border).
- Button: gradient primary → primaryLight.

---

## 8. Gradients Reference

| Name | Colors | Direction | Usage |
|------|--------|-----------|-------|
| `primaryGrad` | `#1565C0` → `#0D47A1` | `topLeft` → `bottomRight` | Profile card, section headers |
| `buttonGrad` | `#1565C0` → `#42A5F5` | `left` → `right` | Primary buttons, CTA |
| `bodyGrad` | `#E3F2FD` → `#FFFFFF` | `top` → `bottom` | Home body container, auth pages |
| `badgeGrad` | `#FF3B30` → `#FF6961` | `topLeft` → `bottomRight` | Discount badges |

---

## 9. Widget Reusable (Saran Implementasi)

Buat satu file `lib/ui/theme/app_theme.dart` yang menyimpan semua token:

```dart
class AppTheme {
  // Colors
  static const Color primary      = Color(0xFF1565C0);
  static const Color primaryLight = Color(0xFF42A5F5);
  static const Color primaryDark  = Color(0xFF0D47A1);
  static const Color surface      = Color(0xFFFAFAFA);
  static const Color surfaceWhite = Color(0xFFFFFFFF);
  static const Color onSurface    = Color(0xFF1C1C1E);
  static const Color onSurfaceMuted = Color(0xFF6E6E73);
  static const Color divider      = Color(0xFFE5E5EA);
  static const Color success      = Color(0xFF34C759);
  static const Color warning      = Color(0xFFFF9500);
  static const Color error        = Color(0xFFFF3B30);

  // Radii
  static const double radiusSm   = 8.0;
  static const double radiusMd   = 12.0;
  static const double radiusLg   = 16.0;
  static const double radiusXl   = 24.0;
  static const double radiusFull = 999.0;

  // Shadows
  static final List<BoxShadow> shadow1 = [
    BoxShadow(color: const Color(0x14000000), blurRadius: 4, offset: Offset(0, 2)),
  ];
  static final List<BoxShadow> shadow2 = [
    BoxShadow(color: const Color(0x14000000), blurRadius: 8, offset: Offset(0, 4)),
  ];
  static final List<BoxShadow> shadow3 = [
    BoxShadow(color: const Color(0x1F000000), blurRadius: 16, offset: Offset(0, 8)),
  ];

  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF1565C0), Color(0xFF0D47A1)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  static const LinearGradient buttonGradient = LinearGradient(
    colors: [Color(0xFF1565C0), Color(0xFF42A5F5)],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );
}
```

Buat juga widget reusable:

- `lib/ui/widget/AppButton.dart` — primary button dengan gradient
- `lib/ui/widget/AppInput.dart` — input field dengan left accent border
- `lib/ui/widget/ProductCard.dart` — card item dengan shadow & radius standar
- `lib/ui/widget/ChipCategory.dart` — category pill dengan active state

---

## 10. Font Recommendation

Tambahkan di `pubspec.yaml`:

```yaml
fonts:
  - family: Inter
    fonts:
      - asset: assets/fonts/Inter-Regular.ttf
        weight: 400
      - asset: assets/fonts/Inter-Medium.ttf
        weight: 500
      - asset: assets/fonts/Inter-SemiBold.ttf
        weight: 600
      - asset: assets/fonts/Inter-Bold.ttf
        weight: 700
```

Update `MaterialApp` theme:

```dart
theme: ThemeData(
  fontFamily: 'Inter',
  colorScheme: ColorScheme.fromSeed(seedColor: AppTheme.primary),
  useMaterial3: true,
),
```

---

## 11. Prioritas Implementasi

| Prioritas | Screen/Component | Alasan |
|-----------|-----------------|--------|
| **P1** | `app_theme.dart` + token extraction | Fondasi semua perubahan lainnya |
| **P1** | Login / Register page | First impression user |
| **P2** | Home page (app bar, search, item cards) | Most-used screen |
| **P2** | Cart page & cart items | Core flow e-commerce |
| **P3** | Account page | Secondary screen |
| **P3** | Chat pages | Secondary feature |
| **P3** | Change password | Low frequency |
| **Future** | Dark mode | Butuh token warna dark + theme switcher |
