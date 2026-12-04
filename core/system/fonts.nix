{ pkgs, ... }:

{
  fonts.packages = with pkgs; [
    fira
    fira-code
    fira-code-symbols
    nerd-fonts.fira-code
    nerd-fonts.space-mono
    jetbrains-mono
    nerd-fonts.jetbrains-mono
    comic-mono
    noto-fonts-cjk-sans
    cantarell-fonts
    source-code-pro
    dejavu_fonts
    carlito
    roboto
    # helvetica-neue-lt-std # Basically open version of Helvetica?

    # Nix pixel font
    fixedsys-excelsior

    # Minecraft fonts
    monocraft
    miracode # Vectorized

    nasin-nanpa # For sitelen pona

    # For JP, apparently?
    ipafont
    kochi-substitute
    ttf-bitstream-vera
  ];

  fonts.fontconfig = {
    enable = true;
    defaultFonts = {
      monospace = [
        "FiraCode Nerd Font"
        "Fira Code"
        "Source Code Pro"
        "IPAGothic"
      ];
      sansSerif = [
        "Cantarell"
        "IPAPGothic"
      ];
      serif = [
        "DejaVu Serif"
        "IPAPMincho"
      ];
    };
  };
}
