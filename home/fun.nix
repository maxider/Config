{ pkgs, ... }:
{
  home.packages = with pkgs; [
    cava # audio visualizer in the terminal
    cmatrix
    fastfetch
  ];
}
