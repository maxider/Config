# Max' Home Manager profile. Import this one file; it pulls in the rest.
{ ... }:
{
  imports = [
    ./shell.nix
    ./dev.nix
    ./gui-apps.nix
    ./util.nix
    ./fun.nix
  ];

  # Release this profile was first installed with. Don't bump on upgrades.
  home.stateVersion = "26.11";
}
