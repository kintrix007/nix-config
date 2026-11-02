let
  sources = import ../../npins;
  home-manager = import sources.home-manager {};
in
{
  imports = [
    home-manager.nixos
  ];

  home-manager.useUserPackages = true;
  home-manager.useGlobalPkgs = true;
}
