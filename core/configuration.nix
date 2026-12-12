# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ lib, pkgs, ... }:

let
  sources = import ../npins;
  sourcesPublicAttrs = (lib.filterAttrs (k: v: !(lib.strings.hasPrefix "__" k))) sources;
  oldpkgs = import sources.oldpkgs { };
  pkgs-unstable = import sources.nixos-unstable { };
in
{
  imports = [
    ./nix

    ./editor
    ./media
    ./postgres.nix
    ./system
    ./terminal
  ];

  # Turn system npins pins too lookup paths: e.g. <nixpkgs>
  nix.channel.enable = false;
  nix.nixPath = lib.mapAttrsToList (k: v: "${k}=${v}") sourcesPublicAttrs;

  # Turn system npins pins into entries in the flake registry
  nix.registry = lib.mapAttrs (_: path: {
    to = {
      type = "path";
      inherit path;
    };
  }) sourcesPublicAttrs;

  # Nix settings
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
    "pipe-operators"
  ];
  nixpkgs.config.allowUnfree = true;

  security.sudo.execWheelOnly = true;

  time.timeZone = lib.mkDefault "Europe/Amsterdam";

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Enable networking
  networking.networkmanager.enable = true;

  environment.wordlist.enable = true;

  environment.systemPackages =
    with pkgs;
    let
      essentials = [
        bc
        btop
        busybox
        calc
        coreutils
        curl
        dos2unix
        exiftool # To extract EXIF data from images
        file
        gnumake
        gparted
        htop
        imagemagick
        jq
        libxml2
        nano
        fastfetch
        nmap # For ncat
        openssl
        parted
        patchelf
        poppler-utils # e.g. pdfunite
        rename
        ripgrep
        tree
        unzip
        usbutils
        util-linux
        websocat
        wget
        yj # Tool to convert between YAML, JSON, and TOML
        zip

        # kdePackages.konsole # Ligatures are broken on the QT 6 version
        oldpkgs.libsForQt5.konsole # use old konsole because it is not broken.
        ghostty # Supports ligatures! And don't need to use old version...
        foot
      ];
    in

    essentials
    ++ [
      httrack # Web crawler to download websites
      cifs-utils
      cowsay
      exfat
      fd
      gvfs
      moreutils
      ntfs3g
      pwgen
      sl
      sshfs
      tldr
      wl-clipboard

      # Mail client
      aerc

      # Some file managers
      ranger
      # A fancy ranger alternative that uses the kitty-image-protocol for file
      # previews! It's pretty cool.
      superfile
      mc

      # Git tools
      lazygit # For when I feel like it
      meld # A Git mergetool
      kdiff3 # Another (praised-by-reddit) Git mergetool
      # p4merge # Praised even more by reddit, but not in nixpkgs
      git-absorb # Automagically figure out what commits to fixup???

      # Tools for managing references in .bib files
      jabref
      # zotero

      kdePackages.plasma-sdk # For `iconexplorer`
      pkgs-unstable.ladybird

      authenticator
      diffpdf
      kdePackages.filelight
      libdecor
      zenity
      # tzclock # Analog clock
      w3m # A nice text-based browser
    ];

  services = {
    # avahi = {
    #   enable = true;
    #   nssmdns4 = true;
    # };

    # Firmware updater
    fwupd.enable = true;

    # tlp.enable = true;

    # Enable the OpenSSH daemon.
    openssh = {
      enable = false;
      # require public key authentication for better security
      settings.PasswordAuthentication = false;
      settings.KbdInteractiveAuthentication = false;
    };

    flatpak.enable = true;
  };

  # For flatpak
  # NOTE: Instead enable it where you enable your desktop!
  # xdg.portal.enable = true;

  # NOTE: Instead enable it where you enable your desktop!
  xdg.terminal-exec = {
    enable = true;
    settings = {
      default = [ "konsole.desktop" ];
    };
  };

  programs = {
    firefox.enable = true;
    java.enable = true;
    dconf.enable = true;
    ydotool.enable = true;

    localsend = {
      enable = true;
      openFirewall = true;
    };

    git = {
      enable = true;
      package = pkgs.gitFull;
      config = {
        pull.rebase = true;
        core.autocrlf = "input";

        alias = {
          unstage = "restore --staged";
          tree = "log --graph --oneline --abbrev-commit --decorate";
        };
      };
    };

    ssh = {
      extraConfig = ''
        Host git.boldi.dev
          HostName git.boldi.dev
          User git
          Port 443
      '';
    };

    appimage = {
      enable = true;
      binfmt = true;
    };
  };

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  # Open ports in the firewall.
  networking.firewall.allowedTCPPorts = (lib.range 16500 16700) ++ [ ];
  networking.firewall.allowedUDPPorts = (lib.range 16500 16700) ++ [ ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

  # This option defines the first version of NixOS you have installed on this particular machine,
  # and is used to maintain compatibility with application data (e.g. databases) created on older NixOS versions.
  #
  # Most users should NEVER change this value after the initial install, for any reason,
  # even if you've upgraded your system to a new NixOS release.
  #
  # This value does NOT affect the Nixpkgs version your packages and OS are pulled from,
  # so changing it will NOT upgrade your system - see https://nixos.org/manual/nixos/stable/#sec-upgrading for how
  # to actually do that.
  #
  # This value being lower than the current NixOS release does NOT mean your system is
  # out of date, out of support, or vulnerable.
  #
  # Do NOT change this value unless you have manually inspected all the changes it would make to your configuration,
  # and migrated your data accordingly.
  #
  # For more information, see `man configuration.nix` or https://nixos.org/manual/nixos/stable/options#opt-system.stateVersion .
  system.stateVersion = "23.05"; # Did you read the comment?
}
