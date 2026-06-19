{ inputs, pkgs, ... }:

{
  home.packages = with pkgs; [
    # Browser
    inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default

    # Terminal tools
    eza
    zoxide
    direnv
    starship
    lazygit
    btop
    fastfetch
    micro
    ripgrep
    fd
    fzf
    jq
    unzip
    zip

    # Wayland / desktop
    waybar
    fuzzel          # app launcher (your current setup)
    dunst           # notifications
    clipse          # clipboard manager
    wl-clipboard
    grim            # screenshots
    slurp
    swww            # wallpaper
    brightnessctl
    playerctl

    # Media
    mpv
    mpd
    ncmpcpp
    cava

    # Gaming
    prismlauncher   # Minecraft launcher
    gamemode

    # File manager
    nautilus

    # Fonts (extras beyond the fonts module)
    noto-fonts-emoji

    # Equicord: NOT in nixpkgs — see home/c7/modules/equicord-overlay.nix
    # For now use Vesktop as a placeholder: vesktop
    vesktop

    # Dev tools
    nodejs_22
    python3
    gh                # GitHub CLI
  ];
}
