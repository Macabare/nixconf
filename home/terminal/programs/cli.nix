{ pkgs, config, ... }:
{
  home.packages = with pkgs; [
    curl
    xh
    httpie

    fzf

    ripgrep
    fd
    bat

    lazygit

    unzip
    unrar
    p7zip
    zip

    libnotify
    jq
  ];

  programs = {
    eza.enable = true;
  };
}
