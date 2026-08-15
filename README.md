<div align="center">
  <img src="https://nixos.org/logo/nixos-logo-only-hires.png" alt="NixOS Logo" width="120" />
  <h1>❄️ NixOS Configuration</h1>
  <p><strong>Declarative, reproducible system configuration for Dell Latitude 5285.</strong></p>

  [![NixOS](https://img.shields.io/badge/NixOS-5277C3?style=for-the-badge&logo=nixos&logoColor=white)]()
  [![Flakes](https://img.shields.io/badge/Flakes-Enabled-success?style=for-the-badge)]()
  [![Hyprland](https://img.shields.io/badge/Hyprland-Wayland-00a89d?style=for-the-badge)]()
</div>

<br />

## 🌟 Architecture Overview

A meticulously structured, Flake-driven NixOS setup utilizing `home-manager`. Engineered for a minimal footprint and a highly customized Wayland/Hyprland environment on a Dell Latitude 5285.

### 📂 Directory Structure

```text
nixos-config/
├── flake.nix                          # Core inputs & system outputs
├── hosts/
│   └── latitude5285/
│       ├── configuration.nix          # Base system config
│       └── hardware-configuration.nix # Generated hardware traits
└── home/
    └── c7/
        ├── default.nix                # home-manager entrypoint
        └── modules/
            ├── packages.nix           # User-space applications
            ├── fonts.nix              # Typography and icon fonts
            ├── hyprland.nix           # Tiling window manager config
            ├── ghostty.nix            # Terminal emulator config
            └── fish.nix               # Shell environment & aliases
```

## 🚀 Bare-Metal Installation

<details>
<summary><b>1. Prepare the Drive (UEFI)</b></summary>

Boot a NixOS minimal ISO, then partition your NVMe drive:
```bash
gdisk /dev/nvme0n1
# Create: 512MB EFI (EF00) + Linux Filesystem (8300)

mkfs.fat -F32 /dev/nvme0n1p1
mkfs.ext4 /dev/nvme0n1p2   # btrfs works well for snapshots

mount /dev/nvme0n1p2 /mnt
mkdir -p /mnt/boot
mount /dev/nvme0n1p1 /mnt/boot
```
</details>

<details>
<summary><b>2. Generate & Clone Configuration</b></summary>

```bash
nixos-generate-config --root /mnt
nix-shell -p git

# Clone repo directly into /mnt/etc/nixos
git clone <your-repo-url> /mnt/etc/nixos/nixos-config
cp /mnt/etc/nixos/hardware-configuration.nix /mnt/etc/nixos/nixos-config/hosts/latitude5285/
```
*Don't forget to update the timezone inside `hosts/latitude5285/configuration.nix`.*
</details>

<details>
<summary><b>3. Install & Reboot</b></summary>

```bash
nixos-install --flake /mnt/etc/nixos/nixos-config#latitude5285
reboot
```
Upon reboot, run `passwd c7` to set your user credentials.
</details>

## 💬 Equicord (Discord Client)

As Equicord is absent from standard `nixpkgs`, here are the integrated workarounds:
- **Vesktop**: Provided as an out-of-the-box fallback inside the flake.
- **Flatpak Method**: Ensure `services.flatpak.enable = true;` is present, then simply run `flatpak install equicord`.
- **Custom Derivation**: An overlay can be manually configured in `flake.nix` to compile it from source.

## 🔄 System Maintenance

**Update all flake inputs & switch:**
```bash
nix flake update
sudo nixos-rebuild switch --flake .#latitude5285
```

**Oh no, it broke! (Rollback):**
```bash
sudo nixos-rebuild switch --rollback
```
*(Alternatively, simply pick the previous working generation directly from the systemd-boot menu).*

---
<div align="center">
  <i>Stay declarative. Stay reproducible.</i>
</div>
