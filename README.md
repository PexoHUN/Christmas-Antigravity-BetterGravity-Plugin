<div align="center">

# 🎄 Christmas Suite for Antigravity

**An all-in-one festive Christmas theme, interactive snowfall, chat-only pine garland, and customizable corner character plugin for Google Antigravity — powered by BetterGravity.**

<p>
  <img src="https://img.shields.io/badge/Version-3.7.0-e03146?style=for-the-badge&logo=sparkles&logoColor=white" alt="Version 3.7.0" />
  <img src="https://img.shields.io/badge/Antigravity-2.0%2B-21070d?style=for-the-badge&labelColor=47101e" alt="Antigravity 2.0+" />
  <img src="https://img.shields.io/badge/BetterGravity-3.0%2B-2e6b50?style=for-the-badge&labelColor=13261e" alt="BetterGravity 3.0+" />
  <img src="https://img.shields.io/badge/Themes-13%20Presets-d97938?style=for-the-badge&labelColor=271810" alt="13 Presets" />
</p>

<p>
  <a href="#-screenshots">Screenshots</a> •
  <a href="#-features">Features</a> •
  <a href="#-theme-presets">Theme Presets</a> •
  <a href="#-installation">Installation</a> •
  <a href="#-custom-images--css">Custom Assets</a> •
  <a href="#-troubleshooting">Troubleshooting</a>
</p>

</div>

---

## 📸 Screenshots

> [!TIP]
> Replace the placeholder image paths below with your own screenshots (for example inside a `screenshots/` folder) to showcase your setup on GitHub.

<div align="center">

<!-- Main full-window screenshot -->
<img src="screenshots/preview-main.png" alt="Christmas Suite Main View" width="95%" />
<br/>
<sub><em>Main workspace — Crimson Snow preset, chat pine garland, soft mouse-wind snowfall, and corner Marin</em></sub>

<br/><br/>

<table>
  <tr>
    <td align="center" width="50%">
      <img src="screenshots/preview-settings.png" alt="Plugin Settings with Live Sliders" width="100%" />
      <br/>
      <sub><em>Live two-way sliders & Reset-to-Defaults inside BetterGravity Settings</em></sub>
    </td>
    <td align="center" width="50%">
      <img src="screenshots/preview-presets.png" alt="Christmas Theme Presets" width="100%" />
      <br/>
      <sub><em>13 switchable Christmas color palettes (Crimson, Rudolph Blaze, Holly & Gold, Midnight Frost, and more)</em></sub>
    </td>
  </tr>
</table>

</div>

---

## ✨ Features

| Feature | Description |
| :--- | :--- |
| 🎨 **13 Hand-Crafted Christmas Themes** | Switch live between 7 festive reds, cozy evergreens, gingerbread, winter blues, aurora, and black & gold — plus custom `#hex` accent colors and a **Color Tint Strength** slider. |
| ❄️ **Interactive Mouse-Wind Snowfall** | Smooth 60 FPS feathered canvas snowfall that gently drifts with your mouse movement. Tune intensity, wind sensitivity, opacity, and flake size in real time. |
| ⛄ **Accumulating Snow Drifts (Type to Clear)** | Falling snow gradually piles up into soft, pillowy mounds along the bottom of the chat pane. Each character you type puffs away snow particles and melts the drifts down (~125 characters to clear). |
| 🌿 **Chat-Only Green Pine Garland** | A hanging pine garland mounted exclusively at the top of the active chat pane (stays pinned even when the sidebar is collapsed). |
| 🎅 **Customizable Corner Character** | Displays a transparent festive corner character (`character.png`) with live controls for corner position, width, height, X/Y offset, opacity, and horizontal flip. |
| 🎚️ **Live Sliders & One-Click Reset** | Automatically enhances BetterGravity's plugin settings panel with real-time range sliders and a **↺ Reset to Defaults** button. |
| 🧩 **Swappable Local Assets** | Drop your own `.png` / `.webp` / `.jpg` / `.gif` images or edit `theme.css` directly in the plugin folder and run `update-assets.bat`. |
| 🛡️ **Deep Antigravity UI Polish** | Auto-discovers Tailwind v4 host tokens (`@layer theme`), eliminates dark gray bleeds, harmonizes sidebar hover actions, and preserves translucent modal backdrops. |

---

## 🎨 Theme Presets

All **13 presets** are selectable directly from **Settings → BetterGravity → Plugins → Christmas Suite**:

| Preset | Style |
| :--- | :--- |
| **Crimson Snow** | Rich Christmas crimson with snowy white highlights |
| **Rudolph Blaze** *(Default)* | Vibrant, high-energy scarlet red with warm gold links |
| **Santa Velvet** | Deep classic Santa red with soft golden accents |
| **Ruby Ornament** | Jewel-toned ruby red paired with ornament gold |
| **Cherry Sleigh** | Bright cherry red with cool icy-white contrast |
| **Candy Cane** | Peppermint red & crisp snow-white borders |
| **Soft Wine** | Gentle, eye-friendly muted burgundy |
| **Evergreen Pine** | Cozy Christmas tree pine green & warm gold |
| **Holly & Gold** | Deep holly foliage with festive gold accents |
| **Gingerbread** | Warm cinnamon & spiced gingerbread browns |
| **Midnight Frost** | Deep winter navy with icy sky-blue highlights |
| **Aurora Borealis** | Dark arctic night with emerald & violet northern lights |
| **Champagne Noel** | Sleek festive black & champagne gold |

---

## 📋 Prerequisites

> [!IMPORTANT]
> **BetterGravity (v3.0+)** is required to load custom plugins in Google Antigravity 2.0.
>
> Make sure you have **BetterGravity** installed and active in your Antigravity desktop app before installing this plugin.

---

## 🚀 Installation

### Option A — Download ZIP
1. Click the green **`<> Code`** button on this repository and select **`Download ZIP`**.
2. Extract the archive into your BetterGravity plugins folder:
   - **Windows:**
     ```text
     %APPDATA%\BetterGravity\plugins\xmas-wind-snow\
     ```
     *(Full path example: `C:\Users\<YourUsername>\AppData\Roaming\BetterGravity\plugins\xmas-wind-snow\`)*

### Option B — Clone with Git
```powershell
cd "$env:APPDATA\BetterGravity\plugins"
git clone <YOUR_REPO_URL> xmas-wind-snow
```

### Enable the Plugin
1. Open **Antigravity**.
2. Go to **Settings → BetterGravity → Plugins**.
3. Toggle **Christmas Suite (Theme + Snow + Marin)** **ON**.
4. Press **`Ctrl + R`** to reload Antigravity.

---

## ⚙️ Configuration

Open **Settings → BetterGravity → Plugins → Christmas Suite** (click the gear icon ⚙️) to customize everything live without reloading:

- **Theme:** Enable/disable theme, choose from 13 presets, set a custom `#hex` accent color, adjust tint strength (`0–1.0`), toggle auto gray-bleed fix.
- **Snowfall & Drifts:** Enable/disable snow, adjust intensity, mouse wind sensitivity, opacity, flake size, bottom-of-chat snow drift accumulation, max drift height, accumulation speed, and characters-to-clear.
- **Chat Garland:** Enable/disable garland, choose local filename or image URL (`garland.png`), adjust height and opacity.
- **Corner Character:** Enable/disable character, choose local filename or URL (`character.png`), pick any of the 4 corners, adjust width/height/X-Y offset/opacity, or flip horizontally.
- **Reset:** Click **↺ Reset to Defaults** at the bottom of the plugin settings to restore all recommended defaults instantly.

---

## 🖼️ Custom Images & CSS

Want to use your own character, garland, or tweak the CSS?

1. Open the plugin folder:
   ```text
   %APPDATA%\BetterGravity\plugins\xmas-wind-snow\
   ```
2. Replace `character.png` or `garland.png` (or add a new `.png` / `.webp` / `.jpg` / `.gif` file), or edit `theme.css`.
3. Double-click **`update-assets.bat`** to bundle your updated images and CSS into `index.js`.
4. Press **`Ctrl + R`** in Antigravity!

> [!NOTE]
> BetterGravity enforces a **4096 KB (4 MB)** file size limit per plugin script (`index.js`). Keep custom PNGs reasonably compressed (under ~1.5 MB total) so the bundled `index.js` stays comfortably below the limit.

---

## 📁 Project Structure

```text
xmas-wind-snow/
├── plugin.json        # BetterGravity plugin manifest
├── index.js           # Core plugin logic, snow engine, live sliders & bundled assets
├── theme.css          # Editable Christmas stylesheet (parameterized with --xs-* tokens)
├── character.png      # Default transparent corner character image
├── garland.png        # Default transparent green pine garland image
├── update-assets.bat  # One-click asset bundler (embeds images & theme.css into index.js)
└── README.md          # Documentation
```

---

## 🛠️ Troubleshooting

- **Changes didn't appear after editing `theme.css` or replacing an image:**
  Run `update-assets.bat` first, then press **`Ctrl + R`** in Antigravity.
- **Plugin failed to load with `"File is ... KB, above the 4096 KB limit"`:**
  One of your custom images in the plugin folder is too large. Resize/compress the PNG (or convert to WebP) and re-run `update-assets.bat`.
- **Want to go back to the original settings:**
  Scroll to the bottom of the Christmas Suite settings panel and click **↺ Reset to Defaults**.

---

<div align="center">
  <sub>Made with ❄️ and ☕ for Google Antigravity + BetterGravity</sub>
</div>
