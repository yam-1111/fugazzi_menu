# Fugazzi Menu

**Fugazzi Menu** is a Finder-inspired global menu bar for KDE Plasma 6. It provides a clean, elegant aesthetic that dynamically adapts to your workflow.

![Fugazzi Menu Screenshot](assets/screenshots/1.png) *Placeholder for screenshot*

## ✨ Features

- **Finder-Inspired Design**: A sleek, premium-feeling menu bar that mirrors the classic macOS Finder aesthetic.
- **Dynamic Faux Menu**: Intelligently switches between a placeholder "Faux Menu" (File, Edit, View, Go, Window, Help) and the actual application's global menu based on active window status.
- **Interactive Actions**:
  - **File**: Quick access to Dolphin and Desktop folder creation.
  - **Edit**: Standard Cut, Copy, Paste actions (powered by `xdotool`).
  - **View**: One-click to recent files.
  - **Go**: Instant access to KRunner.
  - **Window**: Easy access to Window Overview and "Minimize All".
  - **Help**: Quick link to System Settings.
- **Highly Configurable**: Easily enable/disable specific menus and adjust the menu bar width through the standard Plasmoid configuration interface.

## 🛠️ Prerequisites

To enjoy the full functionality of Fugazzi Menu, ensure you have the following installed:

- **KDE Plasma 6**: Designed specifically for the latest Plasma environment.
- **xdotool**: Required for the menu-based keyboard shortcuts (Cut, Copy, Paste).
  ```bash
  # On Arch Linux
  sudo pacman -S xdotool
  # On Ubuntu/Debian
  sudo apt install xdotool
  # On Fedora
  sudo dnf install xdotool
  ```

## 🚀 Installation

### Using the Install Script
1. Clone the repository:
   ```bash
   git clone https://github.com/yam-1111/kde_fugazzi.git
   cd kde_fugazzi
   ```
2. Installation (Manual):
   Zip the `org.yam1111.fugazzimenu` folder and install it via the Plasma Widget Explorer, or manually copy it:
   ```bash
   mkdir -p ~/.local/share/plasma/plasmoids/
   cp -r org.yam1111.fugazzimenu ~/.local/share/plasma/plasmoids/
   ```

## ⚙️ Configuration

Right-click on the Fugazzi Menu in your panel and select **Configure Fugazzi Menu...** to:
- Toggle individual menu visibility (File, Edit, etc.).
- Adjust the preferred width of the menu bar.

## 📄 License

This project is licensed under the **GPL-2.0+** License - see the [metadata.json](org.yam1111.fugazzimenu/metadata.json) for details.


