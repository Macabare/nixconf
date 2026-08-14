{ config, pkgs, ... }:

let
  mise = config.programs.mise.package;

  miseTaskPicker = pkgs.writeShellScript "mise-task-picker" ''
    task=$(
      ${mise}/bin/mise tasks ls --name-only |
        ${pkgs.fzf}/bin/fzf --prompt="Mise task > "
    ) || exit 0

    [ -n "$task" ] || exit 0

    exec ${mise}/bin/mise run "$task"
  '';
in
{
  programs.zed-editor = {
    enable = true;

    extensions = [
      "catppuccin"
      "catppuccin-icons"

      "nix"
      "csharp"
      "angular"
      "html"
      "scss"
      "sql"
      "toml"
      "xml"
      "dockerfile"
      "emmet"
    ];

    extraPackages = with pkgs; [
      nixd
      nixfmt
    ];

    userSettings = {
      theme = "Catppuccin Mocha";

      base_keymap = "VSCode";

      buffer_font_family = "JetBrainsMono Nerd Font Mono";

      tab_size = 2;
      format_on_save = "on";

      minimap.show = "never";

      telemetry = {
        diagnostics = false;
        metrics = false;
      };

      terminal = {
        font_family = "JetBrainsMono Nerd Font Mono";
      };

      languages = {
        Nix = {
          language_servers = [ "nixd" ];

          formatter.external = {
            command = "${pkgs.nixfmt}/bin/nixfmt";
          };
        };
      };

      lsp = {
        nixd.binary.path = "${pkgs.nixd}/bin/nixd";
      };
    };

    userTasks = [
      {
        label = "Mise: Run task";
        command = "${miseTaskPicker}";
        cwd = "$ZED_WORKTREE_ROOT";
        reveal = "always";
      }
    ];
  };
}
