let
  sources = import ../../npins;
  pkgs = import sources.aseprite { config.allowUnfree = true; };
in
{
  environment.systemPackages = with pkgs; [
    aseprite
    libresprite
  ];

  # nixpkgs.config.permittedInsecurePackages = [
  #   "python-2.7.18.6"
  # ];
}
