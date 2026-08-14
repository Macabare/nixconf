{ inputs, pkgs, ... }:

{
  home.packages = [
    inputs.pollymc.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];
}
