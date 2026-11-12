let
  sources = import ../../npins;
  nvimpkgs = import sources.neovim { };
  nvim-nightly = nvimpkgs.neovim-unwrapped.overrideAttrs {
    version = "0.13.0-nightly";
    doCheck = false;
    doInstallCheck = false;
    # installPhase wants to remove share/applications/nvim.desktop, but fails
    postBuild = ''
      mkdir -p $out/share/applications/
      touch $out/share/applications/nvim.desktop
    '';
    src = nvimpkgs.fetchFromGitHub {
      owner = "neovim";
      repo = "neovim";
      rev = "d9a842e291ae481a0fc281aaac08e89aaba432d4";
      hash = "sha256-Yn4v5GqZubIGGLVRupm1H2GcJvRYDvJDdm6hp78BQ4c=";
    };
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

      vim-fugitive
      comment-nvim

      dressing-nvim
      telescope-nvim
      # Needed for telescope
      plenary-nvim
      undotree

      # nvim-treesitter.withAllGrammars
      (nvim-treesitter.withPlugins (p: import ./ts-grammars.nix p))
      nvim-treesitter-context
      nvim-treesitter-endwise
      # nvim-treesitter-refactor

      # Edit filesystem in a buffer
      oil-nvim

      nvim-lint
      nvim-dap
      nvim-dap-python

      # Text alignment commands and motions
      mini-align

      indent-blankline-nvim
      vim-surround
      nvim-autopairs
      nvim-ts-autotag

      lualine-nvim
      # Needed for lualine
      nvim-web-devicons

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

  environment.systemPackages = with nvimpkgs; [
    neovide
  ];
}
