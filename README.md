# Personal Nix Home Manager Setup

A reproducible, cross-platform user environment configuration managed via **Nix Flakes** and **Home Manager**. 

Works across Linux distributions (Linux Mint, Ubuntu, Arch, Fedora) and macOS (Apple Silicon) without polluting system-wide packages.

---

## Configuration Overview

Each configuration is a set of modules listed in `flake.nix`:

| Configuration | Modules | Contents |
|---|---|---|
| `linux-personal` | `home.nix`, `gui.nix`, `linux.nix`, `gaming.nix` | CLI tools + GUI apps + rofi + MangoHud |
| `linux-work` | `home.nix`, `gui.nix`, `linux.nix` | CLI tools + GUI apps + rofi |
| `mac-work` | `home.nix`, `gui.nix`, `mac.nix` | CLI tools + GUI apps |

- **`home.nix`:** CLI tools, Fish, Starship and Zoxide, shared by every configuration.
- **`gui.nix`:** VSCodium, Obsidian, Kitty and Spotify.
- **`linux.nix`:** Linux-only settings, rofi and desktop entries.
- **`mac.nix`:** macOS-only settings, including copying apps to `~/Applications/Home Manager Apps` so Spotlight can find them.
- **`gaming.nix`:** MangoHud.

---

## Prerequisites

1. **Install Nix:**

Run the install script (Linux only) - it installs Nix and packages not included in `home.nix` via your system package manager (apt, dnf, or pacman):
```bash
./install_missing_nix_packages_with_system_package_manager.sh
```


Or install Nix manually for your distribution:

* **Debian/Ubuntu/Mint:** `sudo apt install nix-bin`
* **Fedora:** `sudo dnf install nix`
* **Arch:** `sudo pacman -S nix`
* **macOS:** https://nixos.org/download/

2. **Enable Flakes** (if not enabled globally):

```shell
mkdir -p ~/.config/nix/ && echo "experimental-features = nix-command flakes" >> ~/.config/nix/nix.conf
```

---

## Initial Installation

Apply the initial configuration for your platform and chosen configuration. Run the command from this repository directory.

### Linux (x86_64)

```bash
# Personal
nix run github:nix-community/home-manager -- switch --flake .#linux-personal

# Work
nix run github:nix-community/home-manager -- switch --flake .#linux-work
```

### macOS (Apple Silicon - M1/M2/M3/M4)

```bash
nix run github:nix-community/home-manager -- switch --flake .#mac-work
```

On the first run macOS asks for the **App Management** permission for your terminal. Grant it, otherwise the switch is aborted. Run the first switch from a terminal on the desktop: over SSH it requires Full Disk Access instead.

---

## Daily Usage

### Switching Configurations / Applying Config Changes

Run the command for the configuration you want from this repository directory:

```bash
# Linux: Personal
home-manager switch --flake .#linux-personal

# Linux: Work
home-manager switch --flake .#linux-work

# macOS
home-manager switch --flake .#mac-work
```

### Updating Package Versions

To update all packages to the latest available versions on `nixos-unstable`:

```bash
nix flake update
```

Then run the `home-manager switch` command for your configuration again.

### GUI Apps on macOS

GUI apps are copied to `~/Applications/Home Manager Apps` and can be opened from Spotlight or Launchpad, or dragged to the Dock. They are updated only by running `home-manager switch` again.

---

## System Package Manager Integration (Linux Only)

Some programs are not included in the Nix configuration due to platform pain points or rendering dependencies:

```bash
./install_missing_nix_packages_with_system_package_manager.sh
```

---

## Post-Install Tips

### Set Fish as Default Shell

To change your default shell to Fish installed via Nix:

```bash
echo "$(which fish)" | sudo tee -a /etc/shells
chsh -s "$(which fish)"
```
