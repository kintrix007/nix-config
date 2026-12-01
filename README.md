# Kintrix's NixOS Configuration

## Pipe into nix-output-monitor

Make sure to use `./rebuild.sh` instead of `nixos-rebuild`.

## URGENT TODO

Upgrade home-manager to 26.11

## Npins

It uses `npins` now! yay!

## Setup

```sh
sudo nix-channel --add https://github.com/NixOS/nixos-hardware/archive/master.tar.gz nixos-hardware
sudo nix-channel --add https://channels.nixos.org/nixpkgs-unstable nixpkgs-unstable
```

## Switch to This Config

Run the following, with the appropriate privileges (may require `sudo`):

```sh
git clone https://git.sr.ht/~kintrix/nixos-config ~/nixos-config
mv /etc/nixos /etc/nixos.bak
ln -s ~/nixos-config /etx/nixos
nixos-generate-config
cd ~/nixos-config
cp configuration.nix.skel configuration.nix
vim configuration.nix  # Set host
./rebuild.sh switch --upgrade
```

## NOTES

- Fix stuck key in low FPS setting on GNOME:
  <https://github.com/ValveSoftware/Proton/issues/5294#issuecomment-1236124959>
  (GNOME 😩)

## TODO

Look into tuned-ppd

Setup nix-sops to encrypt vpn connection -- would make it trivial to publish the
entire config without having to ignore the vpn .conf files!!

`typos` for code spell-checking

`reuse` for REUSE compliance-checking
