{
  config,
  lib,
  pkgs,
  ...
}:
{
  home.shell.enableZshIntegration = true;
  programs.zsh = {
    enable = true;
    autocd = true;
    enableCompletion = true;

    dotDir = "${config.xdg.configHome}/zsh";

    history = {
      expireDuplicatesFirst = true;
      path = "${config.xdg.dataHome}/zsh_history";
      ignoreDups = true;
      share = true;
      save = 10000;
      size = 10000;
    };

    antidote = {
      enable = true;

      plugins = [
        "zsh-users/zsh-autosuggestions"
        "zsh-users/zsh-completions"
        "zsh-users/zsh-history-substring-search"
        "zdharma-continuum/fast-syntax-highlighting kind:defer"
        "ohmyzsh/ohmyzsh path:plugins/git"
        "ohmyzsh/ohmyzsh path:plugins/extract"
        "Aloxaf/fzf-tab"
      ];
    };

    initContent = ''
      bindkey -e

      bindkey '^I' fzf-tab-complete
      bindkey '\e[1;5D' backward-word
      bindkey '\e[1;5C' forward-word

      bindkey '\e[1;6D' select-backward-word
      bindkey '\e[1;6C' select-forward-word

      bindkey '^H' backward-kill-word
    '';

    shellAliases = {
      ".." = "cd ..";

      cat = "bat";
      ccat = "bat --paging=never";
      catn = "bat --style=numbers";
      catp = "bat --plain";
      catt = "bat --style=header,grid";
      catnp = "bat --style=numbers --paging=never";

      grep = "grep --color";
      ip = "ip --color";
      l = "eza -l";
      la = "eza -la";
      ls = "la";
      tree = "eza -Tla --git-ignore";
      ff = "fd -t f | fzf";

      us = "systemctl --user"; # mnemonic for user systemctl
      rs = "sudo systemctl"; # mnemonic for root systemctl
    }
    // lib.optionalAttrs config.programs.bat.enable { cat = "bat"; };
    shellGlobalAliases = {
      eza = "eza --icons --git";
    };
  };
}
