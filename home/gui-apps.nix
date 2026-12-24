# Packages only: the Zed and Alacritty configs stay in the dotfiles repo.
{ pkgs, ... }:
{
  home.packages = with pkgs; [
    alacritty
    chromium # second browser engine for frontend testing
    firefox
    nerd-fonts.jetbrains-mono
    zed-editor
  ];

  fonts.fontconfig.enable = true; # makes fonts from home.packages visible
}
