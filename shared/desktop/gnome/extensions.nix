{ pkgs, ... }:

let
  # Fix bug of resizing window when yanking to system clipboard with neovim.
  # Issue: https://github.com/pop-os/shell/issues/1819
  pop-shell-patched = pkgs.gnomeExtensions.pop-shell.overrideAttrs (old: {
    patches = (old.patches or [ ]) ++ [
      # Patch from <https://github.com/pop-os/shell/pull/1821/changes/6f8694fe9b48b825e6a77151a516358762eecc7f>
      ./patches/pop-shell-wl-clipboard.patch
    ];
  });
in
{
  environment.systemPackages = with pkgs.gnomeExtensions; [
    appindicator
    bluetooth-battery-meter
    blur-my-shell
    color-picker
    kmonad-toggle
    pop-shell-patched

    # Used to be default
    pkgs.gnome-shell-extensions

    pano
    pkgs.libgda6
    pkgs.gsound
  ];

  programs.kdeconnect = {
    enable = true;
    package = pkgs.gnomeExtensions.gsconnect;
  };
}
