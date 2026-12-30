# Vishwash Hyper System ⚡

MacBook ka Caps Lock ab superpower hai. Caps Lock dabaye rakho aur ek key dabao — apps, subject folders, Study Mode, focus timer, sab ek second mein.

Student coders ke liye banaya gaya hai. Bilkul FREE.

## Shortcuts

| Shortcut | Kya hoga |
|---|---|
| Caps + J | Java folder VS Code mein |
| Caps + P | Python folder VS Code mein |
| Caps + H | HTML folder VS Code mein |
| Caps + C | CSS folder VS Code mein |
| Caps + ; | JavaScript folder VS Code mein |
| Caps + S | Study Mode (VS Code + video side by side) |
| Caps + 9 | 50 minute focus timer |
| Caps + V | VS Code |
| Caps + B | Browser |
| Caps + T | Terminal |
| Caps + F | Finder |
| Caps + W | WhatsApp |
| Caps + A | Calendar |
| Caps + ← → ↑ ↓ | Window left / right / full / center |
| Caps + L | Screen lock |
| Caps + K | Mac ko jaagta rakho (keep awake) |
| Caps + 0 | Mic mute / unmute |
| Caps + 4 | Screenshot (area) |
| Caps + R | Config reload |
| Caps + / | Shortcut list |
| Caps akela | Escape |

## Install (10 minute)

### 1. Homebrew lagao (agar nahi hai)
Terminal mein:
```
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

### 2. Karabiner-Elements aur Hammerspoon lagao
```
brew install --cask karabiner-elements hammerspoon
```

### 3. Apne subject folders banao
```
mkdir -p ~/Study/Java ~/Study/Python ~/Study/Web ~/Study/JavaScript
```
Apna code in folders mein rakho, ya `init.lua` mein apne folder ke path badal do.

### 4. Config files copy karo
Is folder ko Downloads mein rakho, phir:
```
mkdir -p ~/.hammerspoon ~/.config/karabiner/assets/complex_modifications
cp ~/Downloads/vishwash-hyper-system/init.lua ~/.hammerspoon/
cp ~/Downloads/vishwash-hyper-system/hyper-key.json ~/.config/karabiner/assets/complex_modifications/
```

### 5. Permissions do
- **Karabiner-Elements** kholo, jo permission maange sab do (Driver Extension + Input Monitoring)
- Karabiner mein **Complex Modifications → Add rule → "Caps Lock = Hyper key"** enable karo
- Keyboard type poochhe toh **ANSI** chuno
- **Hammerspoon** kholo, Accessibility permission do, "Launch at login" tick karo

### 6. Test karo
**Caps + /** dabao — shortcut list dikhni chahiye. Ho gaya! 🎉

## Problem aaye toh
- Shortcut kaam na kare: Hammerspoon chal raha hai ya nahi dekho, phir Caps+R dabao
- Caps Lock ki light jalti hai: Karabiner → Devices → apne keyboard pe "Modify events" ON karo
- Folder galat khulta hai: `init.lua` mein path apne folder se badal do

---
Made by Vishwash. Apne liye banaya tha, ab sabke liye free hai.
