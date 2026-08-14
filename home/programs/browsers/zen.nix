{ inputs, pkgs, ... }:

{
  imports = [
    inputs.zen-browser.homeModules.beta
  ];

  programs.zen-browser = {
    enable = true;

    policies = {
      DisableTelemetry = true;
      DisablePocket = true;
      DisableFirefoxStudies = true;

      ExtensionSettings = {
        "{446900e4-71c2-419f-a6a7-df9c091e268b}" = {
          install_url = "https://addons.mozilla.org/firefox/downloads/latest/bitwarden-password-manager/latest.xpi";
          installation_mode = "force_installed";
          default_area = "navbar";
        };

        "firefox@betterttv.net" = {
          install_url = "https://addons.mozilla.org/firefox/downloads/latest/betterttv/latest.xpi";
          installation_mode = "force_installed";
          default_area = "navbar";
        };
      };
    };

    profiles.default = {
      extensions.packages = with inputs.firefox-addons.packages.${pkgs.stdenv.hostPlatform.system}; [
        bitwarden
        sponsorblock
        dearrow
        clearurls
        auto-reject-cookies
        auto-tab-discard
        seventv
      ];

      mods = [
        "72f8f48d-86b9-4487-acea-eb4977b18f21"
        "a6335949-4465-4b71-926c-4a52d34bc9c0"
        "c01d3e22-1cee-45c1-a25e-53c0f180eea8"
        "a5f6a231-e3c8-4ce8-8a8e-3e93efd6adec"
      ];

      spaces = {
        "Personal" = {
          position = 1000;
          icon = "🏠";

          theme = {
            type = "gradient";
            colors = [
              {
                red = 70;
                green = 100;
                blue = 180;
                algorithm = "floating";
                type = "explicit-lightness";
                lightness = 50;
              }
            ];
            opacity = 0.8;
            texture = 0.4;
          };
        };

        "Work" = {
          position = 2000;
          icon = "💼";

          theme = {
            type = "gradient";
            colors = [
              {
                red = 110;
                green = 70;
                blue = 170;
                algorithm = "floating";
                type = "explicit-lightness";
                lightness = 50;
              }
            ];
            opacity = 0.8;
            texture = 0.4;
          };
        };

        "Other" = {
          position = 3000;
          icon = "🌿";
        };
      };
    };
  };
}
