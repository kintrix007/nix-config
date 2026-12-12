{ pkgs, ... }:

let
  sources = import ../../npins;
  nvimpkgs = import sources.nvimpkgs { };
  nvim-nightly = nvimpkgs.neovim-unwrapped.overrideAttrs {
    version = "0.13.0-nightly";
    doCheck = false;
    doInstallCheck = false;
    # installPhase wants to remove share/applications/nvim.desktop, but fails
    postBuild = ''
      mkdir -p $out/share/applications/
      touch $out/share/applications/nvim.desktop
    '';
    src = sources.neovim;
  };

  themes = with nvimpkgs.vimPlugins; [
    sonokai
    kanagawa-nvim
    catppuccin-nvim
    onedarkpro-nvim
  ];

  plugins =
    with nvimpkgs.vimPlugins;
    [
      nvim-lspconfig

      # For Git Integration
      vim-fugitive
      # For comment-uncomment actions
      comment-nvim

      # * It is now deprecated upstream. Look into alternatives.
      # * <https://github.com/stevearc/dressing.nvim/issues/190>
      # For the beautiful input windows
      dressing-nvim

      # File name and file content search
      telescope-nvim
      # Needed for telescope
      plenary-nvim

      # Linear undo history is a relic of the past
      undotree

      # nvim-treesitter.withAllGrammars
      (nvim-treesitter.withPlugins (p: import ./ts-grammars.nix p))
      nvim-treesitter-context
      nvim-treesitter-endwise
      # nvim-treesitter-refactor

      # Edit filesystem in a buffer
      oil-nvim

      # Linter output as diagnostics
      nvim-lint

      # Support for the Debug Adapter Protocol
      nvim-dap
      nvim-dap-python

      # Text alignment commands and motions
      mini-align

      # To view images using the Kitty Graphics Protocol
      image-nvim

      # ????
      indent-blankline-nvim

      # Actions to add, change and remove surrounding characters, like brackets
      vim-surround

      # Auto-closing delimiters
      nvim-autopairs
      nvim-ts-autotag # Including XML tags

      # Fur the beautiful bottom bar
      lualine-nvim
      nvim-web-devicons # Needed for lualine

      # For the KMonad configuration language
      kmonad-vim
    ]
    ++ themes;
in

{
  programs.neovim = {
    enable = true;
    # package = nvimpkgs.neovim-unwrapped; # Use the Neovim from nvimpkgs
    package = nvim-nightly;
    defaultEditor = true;
    viAlias = false;
    vimAlias = true;
    withNodeJs = true;
    withPython3 = true;

    configure = {
      packages.myVimPackage = {
        start = plugins;
        # opt = plugins;
      };
      customRC = ''
        source ~/.config/nvim/init.lua
      '';
    };
  };

  environment.systemPackages = [
    # Do not pin neovide to nvimpkgs
    pkgs.neovide

    pkgs.imagemagick # For image rendering support
    pkgs.ghostscript # For PDF rendering support
    pkgs.ueberzugpp # Utility to draw images "in" terminals
  ];
}
