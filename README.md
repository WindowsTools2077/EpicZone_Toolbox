<p align="center">
  <img src="assets/logo.png" width="110" alt="EpicZone Toolbox logo">
</p>

<h1 align="center">EPICZONE TOOLBOX &lt;3</h1>

<p align="center">
  <b>Windows tweaks, debloat, driver checks, app installs and handy tools &mdash; in one dark, fast app.</b>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Windows-10%20%7C%2011-0078D6?logo=windows&logoColor=white" alt="Windows 10 | 11">
  <img src="https://img.shields.io/badge/PowerShell-5.1-5391FE?logo=powershell&logoColor=white" alt="PowerShell 5.1">
  <img src="https://img.shields.io/badge/Runs%20as-Administrator-9b59ff" alt="Runs as administrator">
  <img src="https://img.shields.io/badge/Installer-.exe-ffd24f" alt="Installer exe">
</p>

---

## 🚀 Quick start

Open **PowerShell** and paste one line:

```powershell
irm "https://raw.githubusercontent.com/WindowsTools2077/EpicZone_Toolbox/main/run.ps1" | iex
```
OR

```powershell
irm "https://tinyurl.com/EpiczoneTool" | iex
```

It downloads the newest version, asks for administrator rights once and opens the toolbox on top of all windows.

### 💿 Or install it like a normal app

1. Download **`EpicZoneToolbox_Setup.exe`** from the [Releases](../../releases) page.
2. Run it, **type or pick the install folder** (default `C:\Program Files\EpicZoneToolbox`), press **INSTALL**.
3. It adds a **Start Menu** and a **Desktop** shortcut.
4. The app is a real **`EpicZoneToolbox.exe`**, so it shows its own icon on the taskbar and you can **pin it**.
5. **Uninstall** removes the app *and* everything the toolbox put on the PC (uploaders, Genshin skipper, download cache, right-click and startup entries).

> Windows SmartScreen may warn about a new unsigned file: click **More info → Run anyway**.

### 📄 Or run the script by hand

Download `EpicZoneToolbox.ps1`, right-click it → **Run with PowerShell**.

---

## ✨ What is inside

| | Tab | What it does |
|:--:|---|---|
| 🏠 | **HOME** | Live dashboard: CPU, RAM, disk and temperature |
| 🌐 | **NETWORK** | Network tweaks with a one-click **reset to stock**, **random hardware address** switch, **saved Wi-Fi passwords** viewer |
| 🖱️ | **MOUSE** | Mouse tweaks |
| ⌨️ | **KEYBOARD** | Keyboard tweaks (sticky keys / filter keys popups and more) |
| 🪟 | **WINDOWS** | Gaming, processor, background, Windows Update, security, theme and Explorer tweaks, **Debloat**, **Edge remover**, NVIDIA profile import |
| 🤖 | **AI TWEAKER** | **Epic Playbook** (one click full setup) and **QCM** (quick questions, applies only what fits you) |
| 🚦 | **STARTUP** | Startup apps and scheduled tasks with instant on/off checkboxes |
| 🎁 | **TWITCH** | Giveaway: read chat names (anonymous, read-only) |
| 📦 | **DOWNLOAD** | Install apps with a queue, **live MB/s**, parallel direct downloads, update check, GPU driver checks (NVIDIA / Intel / AMD), live search |
| 🗑️ | **UNINSTALL** | Remove normal programs and Windows (UWP) apps, **RECOMMENDED** button for bloat, Norton / McAfee and OEM trial software |
| 🎮 | **GPU ASSIGN** | Choose which graphics card each app uses |
| 🧰 | **TOOLS** | Right-click helpers, Arabic paste, Genshin skipper, external scripts |

<details>
<summary><b>🤖 AI TWEAKER in detail</b></summary>

<br>

- **EPIC PLAYBOOK**: applies the Recommended tweaks, strict privacy, Start-menu clean-up, instant switches, classic mouse / keyboard tweaks, black theme, NVIDIA no-VRR profile (NVIDIA GPUs only) and removes bloat apps. A progress window shows the percentage, Explorer restarts at the end and you can reboot (10 s countdown) or do it later.
- **QCM**: a few fast yes / no questions in random order (night work, big text, OLED, old Windows 10 look, photo / video work, smooth feel, clean Explorer). **Nothing is applied until the last answer.**
- Not everything is undoable in one click: save your work first.

</details>

<details>
<summary><b>🪟 WINDOWS tab in detail</b></summary>

<br>

- **Tick-box tweaks** &rarr; apply with **RUN SELECTED**, revert with **UNDO SELECTED**
- **Instant switches** (applied the moment you click), grouped by topic:
  - 🎮 **Gaming**: Game Mode, Xbox Game Bar, Fullscreen Optimizations, windowed-game optimizations, Variable Refresh Rate, Hardware GPU Scheduling (HAGS), MPO, GPU priority
  - ⚙️ **Processor**: System responsiveness, CPU priority for gaming, Ultimate Performance plan
  - 🔔 **Background**: toast notifications, background apps, Fast Startup, Security & Maintenance notifications
  - 🔄 **Windows Update**: block driver installs, pause updates until 2050
  - 🔒 **Security**: UAC level, Defender real-time protection
  - 🎨 **Theme / Explorer**: black theme, smooth visuals, show file extensions, **New file** entries (.bat / .ps1 / .vbs), enhanced pointer precision, taskbar search, "Learn about this picture" icon
- 🧹 **Debloat** in three levels (**Standard / Strict / Advanced**). A **restore point is created first**.
- 🟦 **Microsoft Edge remover**
- 🟩 **NVIDIA GPU profile**: imports a `.nip` profile with NVIDIA Profile Inspector.

</details>

<details>
<summary><b>🧰 TOOLS tab in detail</b></summary>

<br>

- 🪟 **Window Transparency**: pick which programs get see-through windows
- 🚀 **Easy Upload** (right-click any file): BuzzHeavier, Gofile, ZeroFS. The fast pop-up opens instantly; **several files open in one compact window** with a pause button each. Window size **100% / 125% / 150%**.
- 📁 **Add to a folder** (right-click): select files, type a name, they are moved into a new folder. The popup opens instantly.
- 📋 **Pastebin uploader**: right-click a text file → instant popup (background host). Optional account login, API key and password boxes with a show / hide eye.
- 🔤 **Arabic Paste**: for old apps that cannot shape Arabic text (old Photoshop...). Copy, press the shortcut, paste.
- ⚔️ **Genshin Story Skipper**: press the trigger key in Genshin Impact, put the cursor on the dialogue choices and it auto-clicks. Stop with the same key, left/right click, Shift or Alt. Gets its own tray icon and a desktop shortcut.
- 🔗 **External scripts** (open in their own PowerShell window, hover a button to see what it does):
  - **CTT Tweaks** and **CTT Experimental** (WinUtil)
  - **Win11Debloat**
  - **Scoop** (runs as normal user, not admin)
  - **Microsoft Activation Scripts**

</details>

<details>
<summary><b>🎛️ App features</b></summary>

<br>

- 🎨 Themes (Original, AMOLED and more) and a sidebar with colored icons, a **sliding indicator bar** and an option to shrink to icons only
- 📌 **Pin on top** of all windows, app **scale**, tray icon and *minimize to tray*
- 🔄 **Update check** with a fast pop-up, version label in the corner
- 🌀 Instant splash screen and smooth scrolling
- 🧵 Heavy work runs in the background, so the window never freezes
- ✅ Downloads are checked with **SHA-256** and saved in a locked-down folder

</details>

---

## 📋 Requirements

- 🪟 Windows **10 or 11**
- 🟦 **Windows PowerShell 5.1** (already built into Windows)
- 🔑 **Administrator** rights (the app asks by itself)
- 🌍 Internet only for downloads, driver checks and the one-line start

---

## 🛡️ Good to know

- Many tweaks change Windows settings. **Read what you tick**, and keep the restore point option on before a debloat.
- Tweaks from the tick-box list can be reverted with **UNDO SELECTED**.
- The external scripts in **TOOLS** (and the Edge remover) are third-party projects that run straight from the internet. Only run what you trust.
- Use everything at your own risk.

---

## 🗂️ Files in this repo

| File | Purpose |
|---|---|
| `EpicZoneToolbox.ps1` | The app itself |
| `run.ps1` | The one-line launcher used by `irm ... \| iex` |
| `EpicZoneToolbox.exe` | Launcher that runs the app as its own taskbar app |
| `EpicZoneToolbox_Setup.exe` | Installer (choose folder + shortcuts + uninstall entry) |
| `assets/` | Logo and profile picture |

---

## 🗑️ Uninstall

**Settings → Apps → Installed apps → EPICZONE TOOLBOX &lt;3 → Uninstall**, or run the setup again and press **UNINSTALL**.

---

## ❤️ Credits

Third-party tools launched from **TOOLS**:
[Chris Titus WinUtil](https://christitus.com) · [Win11Debloat](https://github.com/Raphire/Win11Debloat) · [Scoop](https://scoop.sh) · [Microsoft Activation Scripts](https://github.com/massgravel/Microsoft-Activation-Scripts) · [EdgeRemover](https://github.com/he3als/EdgeRemover)

---


<h3 align="center">Made by EpicZone</h3>

<p align="center">If the toolbox helped you, a ⭐ on the repo means a lot. Want to support it?</p>

<p align="center">
  <a href="https://www.paypal.com/paypalme/epiczone3"><img src="https://img.shields.io/badge/Donate-PayPal-00457C?logo=paypal&logoColor=white" alt="Donate with PayPal"></a>
</p>

<p align="center"><b>Solana (SOL)</b><br><code>38p1ndE7ScoZmDj66iPVFH5aL6A367uCgpRhzcnqJkqm</code></p>

<p align="center"><sub>EPICZONE TOOLBOX &lt;3 &mdash; thank you &lt;3</sub></p>
