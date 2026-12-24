# Config

My Home Manager profile and dotfiles.

```
flake.nix     exports homeManagerModules.default
home/         Home Manager modules: which packages and programs are installed
dotfiles/     config files, linked into ~ with GNU stow
```

Nix installs things; the dotfiles configure them. The Neovim and tmux configs are plain files, so edits take effect without a rebuild.

## Home Manager modules

| Module | Contents |
|---|---|
| `shell.nix` | fish with aliases, fzf, zoxide, `EDITOR=nvim` |
| `dev.nix` | git, direnv + nix-direnv, CLI tools, language servers and formatters for Zed and Neovim |
| `gui-apps.nix` | Alacritty, Firefox, Chromium, Zed, JetBrains Mono Nerd Font |
| `util.nix` | Neovim, tmux, stow, ripgrep, fd, bat, eza, glow and other CLI utilities |
| `fun.nix` | cava, cmatrix, fastfetch, asciiquarium, astroterm, cbonsai, genact, pipes |

Project toolchains (Python, Node, Rust, including rust-analyzer and rustfmt) belong in each project's `flake.nix` and load through direnv.

### Using it

This repo has no host configs. Import it from your own (private) flake:

```nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    home-manager.url = "github:nix-community/home-manager";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";
    config.url = "github:maxider/Config";
    config.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs = { nixpkgs, home-manager, config, ... }: {
    nixosConfigurations.my-host = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules = [
        ./configuration.nix
        home-manager.nixosModules.home-manager
        {
          programs.fish.enable = true; # fish as login shell needs these two
          users.users.max.shell = nixpkgs.legacyPackages.x86_64-linux.fish;
          home-manager.useGlobalPkgs = true;
          home-manager.users.max = config.homeManagerModules.default;
        }
      ];
    };
  };
}
```

## Dotfiles

| Package | Docs |
|---|---|
| `nvim` | [dotfiles/nvim/README.md](dotfiles/nvim/README.md) |
| `tmux` | [dotfiles/tmux/README.md](dotfiles/tmux/README.md) |

Link them into your home folder from the repo root:

```
stow -d dotfiles -t ~ nvim tmux
```

Remove the links with `stow -d dotfiles -t ~ -D nvim tmux`.
