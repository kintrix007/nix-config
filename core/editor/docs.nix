{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    texliveBasic
    pandoc
    # quarto # Has nicer default formatting than pandoc

    typst
    tinymist
    typstyle # Typst formatter
  ];
}
