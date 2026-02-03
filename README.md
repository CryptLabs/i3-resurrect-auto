# 🔄 i3-resurrect-auto

Automatically save and restore i3 workspaces, layouts, and applications using [i3-resurrect](https://github.com/JonnyHaystack/i3-resurrect).

## ✨ Features

- 💾 **Automatic saving** on shutdown, reboot, and logout via rofi power menu integration
- 🚀 **Automatic restoration** on i3 startup
- 📁 **Named profiles** for organised workspace management
- 🎯 **Rofi menus** for manual save/restore/delete operations

## 📋 Prerequisites

- [i3wm](https://i3wm.org/)
- [i3-resurrect](https://github.com/JonnyHaystack/i3-resurrect)
- [rofi](https://github.com/davatorium/rofi) (optional, for menus)
- bash

### 📦 Installing i3-resurrect

**Arch Linux (AUR):**

```bash
yay -S i3-resurrect
```

**pip:**

```bash
pip install i3-resurrect
```

## 🛠️ Installation

### Arch Linux (AUR)

```bash
yay -S i3-resurrect-auto
```

### Manual Installation

```bash
git clone https://github.com/CryptLabs/i3-resurrect-auto.git
cd i3-resurrect-auto
chmod +x install.sh
./install.sh
```

## ⚙️ Configuration

After installation, edit your config at `~/.config/i3-resurrect-auto/config.sh`:

```bash
declare -A workspace_map=(
    ["1"]="Workspace1"
    ["2"]="Workspace2"
    ["3"]="Workspace3"
    # Add more mappings as needed
)
```

Check your actual workspace names with:

```bash
i3-msg -t get_workspaces | jq '.[].name'
```

## 🚀 Usage

### ⚡ Commands

| Command | Description |
|---------|-------------|
| `i3-resurrect-save` | Save all workspaces |
| `i3-resurrect-restore` | Restore all workspaces |
| `i3-resurrect-rofi` | Rofi menu (full, with Save All/Restore All) |
| `i3-resurrect-rofi-simple` | Rofi menu (simple) |

### 🔧 i3 Config Setup

Add to `~/.config/i3/config`:

```
# Restore workspaces on startup
exec --no-startup-id i3-resurrect-restore

# Optional: keybinding for rofi menu
bindsym $mod+Shift+r exec --no-startup-id i3-resurrect-rofi
```

### 🔌 Power Menu Integration

Add `i3-resurrect-save` before shutdown/reboot/logout in your power menu script:

```bash
# Before reboot
i3-resurrect-save
systemctl reboot

# Before shutdown
i3-resurrect-save
systemctl poweroff

# Before logout
i3-resurrect-save
i3-msg exit
```

### ⚡ Automatic Operation

Once configured:

- 🟢 **On startup:** Workspaces are automatically restored
- 🔴 **On shutdown/reboot/logout:** Workspaces are automatically saved (if integrated with power menu)

### 🎯 Rofi Menu Scripts

#### 📋 `i3-resurrect-rofi` (Full Menu)

| Action | Description |
|--------|-------------|
| 💾 **Save All** | Saves all workspaces defined in config |
| 🚀 **Restore All** | Restores all workspaces defined in config |
| 💾 **Save** | Save a single profile |
| 🔄 **Restore** | Restore a single profile |
| 🗑️ **Delete** | Delete a saved profile |

#### 📋 `i3-resurrect-rofi-simple` (Simple Menu)

| Action | Description |
|--------|-------------|
| 💾 **Save** | Save a single profile |
| 🔄 **Restore** | Restore a single profile |
| 🗑️ **Delete** | Delete a saved profile |

### 📂 Saved Files Location

Profiles are saved to `~/.i3/i3-resurrect/profiles/`

## 🔧 Troubleshooting

### ❌ Workspaces not saving

Check your workspace names match i3's actual workspace identifiers:

```bash
i3-msg -t get_workspaces | jq '.[].name'
```

### ❌ Layout files are empty

This usually means the workspace name in your config doesn't match what i3 reports.

### ❌ Applications not restoring correctly

Some applications may need custom swallow criteria. Check the `*_layout.json` files in `~/.i3/i3-resurrect/profiles/`.

## 📁 File Structure

```
~/.config/i3-resurrect-auto/
└── config.sh                    # Your workspace mapping

~/.i3/i3-resurrect/profiles/
├── Workspace1_layout.json
├── Workspace1_programs.json
└── ...
```

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## 📜 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgements

- [i3-resurrect](https://github.com/JonnyHaystack/i3-resurrect) by JonnyHaystack
- [i3wm](https://i3wm.org/)
- [rofi](https://github.com/davatorium/rofi)

---

<p align="center">
  Made with ❤️ using
  <br><br>
  <img src="https://raw.githubusercontent.com/devicons/devicon/master/icons/linux/linux-original.svg" alt="Linux" width="50" height="50"/>
  &nbsp;&nbsp;&nbsp;
  <img src="https://raw.githubusercontent.com/devicons/devicon/master/icons/vim/vim-original.svg" alt="Vim" width="50" height="50"/>
  <br><br>
  🐧 Linux &nbsp;&nbsp;|&nbsp;&nbsp; 📝 Vim
</p>
