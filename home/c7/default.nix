{ inputs, pkgs, ... }:

{
  imports = [
    ./modules/hyprland.nix
    ./modules/ghostty.nix
    ./modules/fish.nix
    ./modules/packages.nix
    ./modules/fonts.nix
  ];

  home.username = "c7";
  home.homeDirectory = "/home/c7";
  home.stateVersion = "25.05";

  # Let home-manager manage itself
  programs.home-manager.enable = true;

  # GTK theming
  gtk = {
    enable = true;
    theme = {
      name = "adw-gtk3-dark";
      package = pkgs.adw-gtk3;
    };
    iconTheme = {
      name = "Papirus-Dark";
      package = pkgs.papirus-icon-theme;
    };
  };

  # Env vars
  home.sessionVariables = {
    BROWSER = "zen-browser";
    EDITOR = "micro";
    NIXOS_OZONE_WL = "1";
    WLR_NO_HARDWARE_CURSORS = "1";
    MOZ_ENABLE_WAYLAND = "1";
    XDG_CURRENT_DESKTOP = "Hyprland";
    XDG_SESSION_TYPE = "wayland";
  };
}
