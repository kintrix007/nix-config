let
  sources = import ../../npins;
  pkgs = import sources.neovim {};
  themes = with pkgs.vimPlugins; [
    sonokai
    kanagawa-nvim
    catppuccin-nvim
    onedarkpro-nvim
  ];
  plugins =
    with pkgs.vimPlugins;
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
    package = pkgs.neovim-unwrapped;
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

  environment.systemPackages = with pkgs; [
    neovide
  ];
}
