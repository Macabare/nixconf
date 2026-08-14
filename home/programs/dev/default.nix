{ pkgs, ... }:
{
  home.packages = with pkgs; [
    gcc
    gnumake
    pkg-config
    libpcap
    just
    libcap
    gnupg
  ];

  home.sessionVariables = {
    CGO_ENABLED = "1";
    CGO_CFLAGS = "-I${pkgs.libpcap}/include";
    CGO_LDFLAGS = "-L${pkgs.libpcap}/lib -lpcap";
  };
}
