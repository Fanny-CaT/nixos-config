{ config, pkgs, inputs, ... }:

{
  imports = [
    ./hardware-configuration.nix  # generated during install: nixos-generate-config --root /mnt
    ./performance.nix
  ];

  # Boot
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  # Zen kernel from chaotic-nyx (closest to CachyOS feel)
  boot.kernelPackages = pkgs.linuxPackages_zen;

  # Networking
  networking.hostName = "latitude5285";
  networking.networkmanager.enable = true;

  # Locale / time
  time.timeZone = "America/New_York"; # change to your timezone
  i18n.defaultLocale = "en_US.UTF-8";

  # Display / Wayland / Hyprland
  programs.hyprland = {
    enable = true;
    package = inputs.hyprland.packages.${pkgs.stdenv.hostPlatform.system}.hyprland;
    portalPackage = inputs.hyprland.packages.${pkgs.stdenv.hostPlatform.system}.xdg-desktop-portal-hyprland;
  };

  # XDG portals
  xdg.portal = {
    enable = true;
    extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
  };

  # Intel graphics (HD 620 / Kaby Lake)
  hardware.graphics = {
    enable = true;
    extraPackages = with pkgs; [
      intel-media-driver   # VA-API hardware decode
      vaapiVdpau
      libvdpau-va-gl
    ];
  };

  # Audio: PipeWire
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    jack.enable = true;
  };

  # Touchscreen / tablet support (Dell Latitude 5285 is a 2-in-1)
  services.libinput.enable = true;

  # Bluetooth
  hardware.bluetooth.enable = true;
  services.blueman.enable = true;

  # Power management
  services.thermald.enable = true;
  powerManagement.enable = true;

  # Firmware / wireless (Intel 8265)
  hardware.enableRedistributableFirmware = true;

  # User
  users.users.c7 = {
    isNormalUser = true;
    extraGroups = [ "wheel" "networkmanager" "video" "audio" "input" ];
    shell = pkgs.fish;
  };

  # System packages (minimal — rest goes in home-manager)
  environment.systemPackages = with pkgs; [
    git
    curl
    wget
    vim
    pciutils
    usbutils
  ];

  # Steam
  programs.steam = {
    enable = true;
    remotePlay.openFirewall = true;
    dedicatedServer.openFirewall = false;
    gamescopeSession.enable = true;
  };
  hardware.graphics.enable32Bit = true;   # required for Steam + 32-bit games

  # Fish shell system-wide init
  programs.fish.enable = true;

  # Polkit (needed for Hyprland)
  security.polkit.enable = true;

  # Chaotic-nyx settings
  chaotic.nyx.cache.enable = true;

  system.stateVersion = "25.05";
}
