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
    vesktop

    telegram-desktop
    rusty-path-of-building
  ];
}
