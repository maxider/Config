# Personal dev tools. Toolchains (Python, Node, Rust versions) belong in
# each project's flake.nix and load through direnv.
{ pkgs, ... }:
{
  programs.git = {
    enable = true;
    lfs.enable = true;
    settings = {
      user.name = "Max Weilandt";
      # user.email = "..."; # TODO: work address
      init.defaultBranch = "main";
      pull.rebase = true;
      push.autoSetupRemote = true;
    };
  };

  # `use flake` in a project's .envrc loads its dev shell on cd.
  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
  };

  home.packages = with pkgs; [
    glab # GitLab CLI: `glab mr create`
    just
    lazygit
    uv

    # Language servers and formatters for Zed and Neovim
    basedpyright
    ruff
    vtsls
    tailwindcss-language-server
    vscode-langservers-extracted # eslint, json, css, html
    nixd
    nixfmt

    # Neovim only (see dotfiles nvim/README.md)
    lua-language-server
    stylua
    typescript-language-server # nvim uses ts_ls; Zed uses vtsls
    prettierd

    # nvim-treesitter (main branch) builds parsers with these
    tree-sitter
    gcc
  ];
}
