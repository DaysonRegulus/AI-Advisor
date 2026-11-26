# Clarity AI — Design System & UI/UX Specification (DESIGN.md)

This document establishes the official visual identity, component specifications, interaction models, and architectural layout for **Clarity AI** Flutter client.

---

## 1. Design Philosophy: Playful Neobrutalism

Clarity AI combines functional multi-agent AI advisory with a **playful, high-contrast Neobrutalist design system**. Rather than sterile corporate minimalism, the interface uses bold outlines, hard drop shadows, tactile press states, warm paper textures, and vibrant pastel accents to create an approachable, gamified companion.

### Core Principles
1. **High Contrast & Defined Geometry:** Heavy dark outlines (`2.5px solid #18181b`) anchor all visual containers.
2. **Hard Offset Shadows:** Sharp, unblurred drop shadows (`4px 4px 0px #18181b` with zero blur) provide physical depth and tactile feedback.
3. **Warm Dotted Canvas:** A subtle retro-dotted pattern over warm off-white creates paper-like warmth (`#faf8f5` canvas with `#d6d3cb` radial dots).
4. **Vibrant Pastel Color-Coding:** Distinct pastel hues identify functional domains (Hydration, Nutrition, Reflection, Mentorship).
5. **Tactile Micro-Interactions:** Buttons visibly depress (`translate(2px, 2px)` with shadow collapse) upon click.

---

## 2. Color Palette & Visual Tokens

### 2.1 Color Tokens
| Token Name | Hex Code | Usage |
| :--- | :--- | :--- |
| `NeoColors.canvas` | `#FAF8F5` | Main viewport canvas with radial dot grid (`#D6D3CB`) |
| `NeoColors.cardWhite` | `#FFFFFF` | Pure white card surfaces, AI response bubbles |
| `NeoColors.dark` | `#18181B` | Primary borders, text, floating nav capsule, heavy pills |
| `NeoColors.mutedText` | `#52525B` | Secondary labels, descriptions, timestamps |
| `NeoColors.lemon` | `#FEF08A` | Level mastery hero, user chat bubbles, active nav tab, star badges |
| `NeoColors.lemonLight`| `#FEF9C3` | Lemon hover states and highlighted badges |
| `NeoColors.mint` | `#DCFCE7` | Hydration tracker card, health indicators, streak badges |
| `NeoColors.peach` | `#FED7AA` | Nutrition & meals tracker card, food action buttons |
| `NeoColors.lavender` | `#F3E8FF` | Body weight card, reflective journal composer, entry tags |
| `NeoColors.sky` | `#E0F2FE` | Analytics cards, gamification rules banner |
| `NeoColors.rose` | `#FFE4E6` | Personal style accents, urgent highlights |

### 2.2 Geometry & Shadow Tokens (Flutter)
```dart
// Border tokens
static final Border neoBorder = Border.all(color: NeoColors.dark, width: 2.5);
static final Border neoBorderSm = Border.all(color: NeoColors.dark, width: 2.0);
static final Border neoBorderThick = Border.all(color: NeoColors.dark, width: 3.0);

// Shadow tokens (Zero blur radius for signature Neobrutalist hard drop)
static const List<BoxShadow> neoShadow = [
  BoxShadow(color: NeoColors.dark, offset: Offset(4, 4), blurRadius: 0),
];
static const List<BoxShadow> neoShadowSm = [
  BoxShadow(color: NeoColors.dark, offset: Offset(2.5, 2.5), blurRadius: 0),
];
static const List<BoxShadow> neoShadowLg = [
  BoxShadow(color: NeoColors.dark, offset: Offset(6, 6), blurRadius: 0),
];
static const List<BoxShadow> neoShadowPressed = [
  BoxShadow(color: NeoColors.dark, offset: Offset(1.5, 1.5), blurRadius: 0),
];

// Corner Radii
static const BorderRadius neoRadius = BorderRadius.all(Radius.circular(20));
static const BorderRadius neoRadiusSm = BorderRadius.all(Radius.circular(12));
static const BorderRadius neoRadiusPill = BorderRadius.all(Radius.circular(9999));
```

---

## 3. Typography & Badges

### 3.1 Typeface
- **Primary Font:** `Plus Jakarta Sans` (via `google_fonts`)
- **Weights:**
  - **800 (ExtraBold):** App title, card headings, big metric numbers, button labels, active tab text.
  - **700 (Bold):** Sub-headings, pill badges, coach names, XP values.
  - **600 (SemiBold):** Taglines, labels, timestamps.
  - **400 / 500 (Regular / Medium):** Body prose, journal quotes, chat message text.

### 3.2 Badges & Gamification Chips
- **Star XP Chip:** Deep black pill with lemon text and vector star icon:
  `[Star Icon] 350 XP` (`background: #18181b; color: #fef08a; border-radius: 9999px;`)
- **Pill Badges:** Rounded pills (`border: 2px solid #18181b; font-weight: 800;`) in dark, white, lemon, mint, or lavender.

---

## 4. Navigation Architecture

The app uses a **Floating Bottom Navigation Bar** docked at the bottom center of the viewport, eliminating top-heavy tabs and optimizing thumb reachability.

```
+-----------------------------------------------------------+
| [Logo] Clarity AI                   Explorer  [* 350 XP]  |  <- Top Header
+-----------------------------------------------------------+
|                                                           |
|                                                           |
|                     ACTIVE SCREEN                         |
|                                                           |
|               [ Home | Chats | Journal ]                  |  <- Scrollable Content
|                                                           |
|                                                           |
+-----------------------------------------------------------+
|          [  (Home)         (Chats)         (Journal)  ]   |  <- Floating Bottom Nav
+-----------------------------------------------------------+
```

### 4.1 Bottom Navigation Bar Specification
- **Positioning:** Floating capsule pinned at bottom center with safe area bottom padding.
- **Container:** Dark capsule (`background: #18181b; border: 2.5px solid #18181b; border-radius: 9999px; box-shadow: 4px 4px 0px rgba(0,0,0,0.3);`).
- **Active Tab:** Highlighted pill with lemon background (`#fef08a`), bold dark text, and icon.
- **Inactive Tabs:** Dimmed white text and subtle icons with smooth press response.

---

## 5. Screen Layouts

### 5.1 Dashboard (Home)
1. **Header Banner:**
   - App title with Neobrutalist logo icon.
   - User profile level badge ("Level 1 Initiate").
   - Star XP chip ("★ 350 XP").
2. **Hero Progress Card (`Mastery & Momentum`):**
   - Lemon card (`#fef08a`) with 2.5px border and 4px shadow.
   - Radial level ring display with "LEVEL 1".
   - Linear XP progress bar ("350 / 1,000 XP").
3. **High-Leverage Moves (Quick Actions):**
   - **Log Water (`#dcfce7` Mint):** Quick tap to add 250ml water (+5 XP).
   - **Log Meal (`#fed7aa` Peach):** Quick tap to open food logger (+25 XP).
   - **Log Weight (`#f3e8ff` Lavender):** Quick tap to open weight log (+100 XP).
   - **Open Journal (`#fef9c3` Lemon):** Quick tap to write daily reflection (+20 XP).
4. **Daily Debrief (Master Overseer):**
   - Card container with `Live Intelligence` pill.
   - Synthesis of highlights, blind spots, and tomorrow's non-negotiable.
   - Tactile `Synthesize Now` trigger button.

### 5.2 AI Coaches (Chats)
- Coach cards named and styled with distinct avatars and specialties:
  - **Reeve** (Personal Trainer)
  - **Astor** (Mindset Coach)
  - **Sterling** (Financial Advisor)
  - **Ritz** (Career Coach)
  - **Bix** (Productivity Coach)
  - **Beau** (Communication Coach)
  - **Dapper** (Personal Stylist)
- Neobrutalist chat view with user speech bubbles in `#fef08a` Lemon and AI coach bubbles in `#ffffff` White with 2.5px dark borders.

### 5.3 Journal (Council of 7)
- Unified reflection feed with interactive entry composer.
- Quick reflection prompts: `What Went Right Today?`, `What Obstacle Tested Me?`, `Brutal Evening Audit`.
- Multi-agent live commentary displayed as distinct council feedback cards.
