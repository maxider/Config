{ pkgs, ... }:
{
  home.packages = with pkgs; [
    bat
    btop
    dust
    eza
    fd
    glow # render Markdown in the terminal
    jq
    neovim # config stays in the dotfiles repo
    ripgrep
    stow # dotfile symlinks
    tmux # config stays in the dotfiles repo
    tree
    unzip
    wl-clipboard # clipboard for Neovim and tmux on Wayland
    zip
  ];
}
