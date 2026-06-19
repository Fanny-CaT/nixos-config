{ pkgs, ... }:

{
  programs.ghostty = {
    enable = true;
    package = pkgs.ghostty;
    settings = {
      font-family = "JetBrainsMono Nerd Font";
      font-size = 13;
      theme = "dark:Catppuccin Mocha,light:Catppuccin Latte";
      background-opacity = 0.95;
      background-blur-radius = 20;
      window-decoration = false;
      window-padding-x = 8;
      window-padding-y = 8;
      shell-integration = "fish";
      gtk-single-instance = true;
      confirm-close-surface = false;
      cursor-style = "bar";
      cursor-style-blink = true;
      scrollback-limit = 10000;
      copy-on-select = true;
      quick-terminal-position = "top";
      quick-terminal-screen = "main";
      quick-terminal-animation-duration = 0.2;
    };
  };
}
