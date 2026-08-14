{ ... }:

{
  xdg.mimeApps = {
    enable = true;

    defaultApplications = {
      "application/zip" = "xarchiver.desktop";
      "application/vnd.rar" = "xarchiver.desktop";
      "application/x-rar" = "xarchiver.desktop";
      "application/x-7z-compressed" = "xarchiver.desktop";

      "application/x-tar" = "xarchiver.desktop";
      "application/x-compressed-tar" = "xarchiver.desktop";
      "application/x-bzip-compressed-tar" = "xarchiver.desktop";
      "application/x-xz-compressed-tar" = "xarchiver.desktop";
      "application/x-zstd-compressed-tar" = "xarchiver.desktop";

      "application/gzip" = "xarchiver.desktop";
      "application/x-bzip" = "xarchiver.desktop";
      "application/x-xz" = "xarchiver.desktop";
      "application/zstd" = "xarchiver.desktop";
    };
  };
}
