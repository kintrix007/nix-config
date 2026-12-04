# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ pkgs, ... }:

{
  imports = [
    # Include the results of the hardware scan.
    <nixos-hardware/hp/probook/460G11>
  ];

  ############################
  #                          #
  #   DEFINE YOUR HOSTNAME   #
  #                          #
  ############################
  networking.hostName = "goomba";

  environment.systemPackages = with pkgs; [
    vscodium
    # jetbrains.rider
    firefox-devedition
    dbeaver-bin

    nvitop # NVidia power monitor (like htop)

    keepassxc
    wireguard-tools

    unstable.dbvisualizer

    bruno
    bruno-cli
    hoppscotch
    # yaak
  ];

  nixpkgs.config.permittedInsecurePackages = [
    # (lib.trace "Temporarily allowing 'dotnet-sdk-wrapped-7.0.410' for Jetbrains Rider. Remove this as soon as possible." "dotnet-sdk-wrapped-7.0.410")
  ];

  # For using Nvidia GPU from containers
  hardware.graphics.enable = true;
  services.xserver.videoDrivers = [ "nvidia" ];
  hardware.nvidia.open = true;
  hardware.nvidia-container-toolkit.enable = true;

  programs = {
    _1password.enable = true;
    _1password-gui = {
      enable = true;
      polkitPolicyOwners = [ "boldi" ];
    };

    obs-studio = {
      enable = true;
      # plugins = with pkgs.obs-studio-plugins; [
      #   input-overlay
      #   obs-pipewire-audio-capture
      # ];
    };
  };

  services = {
    udev.extraRules = # udev
      ''
        SUBSYSTEM=="usb", GROUP="spice", MODE="4775"
        SUBSYSTEM=="usb_device", GROUP="spice", MODE="4775"
      '';
  };
}
