# c7's NixOS Config — Dell Latitude 5285

## Structure

```
nixos-config/
├── flake.nix                          # inputs + outputs
├── hosts/
│   └── latitude5285/
│       ├── configuration.nix          # system config
│       └── hardware-configuration.nix # generated during install
└── home/
    └── c7/
        ├── default.nix                # home-manager root
        └── modules/
            ├── packages.nix           # all user packages
            ├── fonts.nix              # fonts
            ├── hyprland.nix           # hyprland config
            ├── ghostty.nix            # terminal
            └── fish.nix               # shell + tools
```

## Installation steps

### 1. Boot NixOS ISO
Download: https://nixos.org/download (minimal ISO recommended)
Flash with: `dd if=nixos-minimal.iso of=/dev/sdX bs=4M status=progress`

### 2. Partition (UEFI)
```bash
gdisk /dev/nvme0n1
# GPT: 512MB EFI (type EF00) + rest as Linux (type 8300)

mkfs.fat -F32 /dev/nvme0n1p1
mkfs.ext4 /dev/nvme0n1p2   # or btrfs if you prefer snapshots

mount /dev/nvme0n1p2 /mnt
mkdir -p /mnt/boot
mount /dev/nvme0n1p1 /mnt/boot
```

### 3. Generate hardware config
```bash
nixos-generate-config --root /mnt
# This creates /mnt/etc/nixos/hardware-configuration.nix
```

### 4. Clone this repo
```bash
nix-shell -p git
git clone <your-repo-url> /mnt/etc/nixos/nixos-config
cp /mnt/etc/nixos/hardware-configuration.nix /mnt/etc/nixos/nixos-config/hosts/latitude5285/
```

### 5. Update timezone
Edit `hosts/latitude5285/configuration.nix` and set your actual timezone.

### 6. Install
```bash
nixos-install --flake /mnt/etc/nixos/nixos-config#latitude5285
reboot
```

### 7. After first boot
```bash
# Set password
passwd c7

# Pull dotfiles backup and restore what you want
# Your Hyprland/Caelestia configs from the backup can be dropped into ~/.config/
```

## Equicord

Equicord isn't in nixpkgs. Options:
1. **Vesktop** (included as placeholder) — similar Discord mod client, in nixpkgs
2. **Custom derivation**: Add an overlay to `flake.nix` to build it from source
3. **Flatpak**: `flatpak install equicord` after enabling Flatpak

To enable Flatpak, add to `configuration.nix`:
```nix
services.flatpak.enable = true;
```

## Updating the system
```bash
nix flake update           # update all inputs
sudo nixos-rebuild switch --flake .#latitude5285
```

## Rollback
```bash
sudo nixos-rebuild switch --rollback
# or pick from boot menu (all generations are kept)
```
