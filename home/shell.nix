# Home Manager has to manage the shell for the direnv, fzf and zoxide
# hooks to load. This makes ~/.config/fish/config.fish generated.
# Making fish the login shell is a system setting, so it lives in your
# host config: `programs.fish.enable = true;` and `users.users.<name>.shell = pkgs.fish;`
{ ... }:
{
  programs.fish = {
    enable = true;
    interactiveShellInit = "set -g fish_greeting"; # no welcome message
    shellAliases = {
      g = "git";
      lg = "lazygit";
      ll = "eza -la --git";
    };
  };

  # Each of these hooks into fish automatically when programs.fish is enabled.
  programs.fzf.enable = true; # Ctrl-R history, Ctrl-T files
  programs.zoxide.enable = true; # `z foo` jumps to a frequently used directory

  home.sessionVariables.EDITOR = "nvim";
}
