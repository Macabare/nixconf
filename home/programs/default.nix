{ pkgs, inputs, ... }:
{
  imports = [
    ./browsers/zen.nix
    ./hyprland
    ./quickshell
    ./vicinae
    ./gtk.nix
    ./mime.nix
  ];

  home.packages = with pkgs; [
    awww
    vesktop

    telegram-desktop
    rusty-path-of-building
  ];
}
