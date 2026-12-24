{ pkgs, ... }:
{
  home.packages = with pkgs; [
    asciiquarium
    astroterm # night sky
    cava # audio visualizer in the terminal
    cbonsai
    cmatrix
    fastfetch
    genact # pretends to be busy
    pipes # runs as pipes.sh
  ];
}
