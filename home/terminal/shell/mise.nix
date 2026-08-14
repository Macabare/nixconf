{ ... }:

{
  programs.mise = {
    enable = true;
    enableZshIntegration = true;
  };

  xdg.configFile."mise/config.toml".text = ''
    [settings]
    idiomatic_version_file_enable_tools = ["node"]
    all_compile = false

    [tools]
    bun = "1"
    node = "24"
  '';

  programs.zsh.shellAliases = {
    mr = "mise run";
    mt = "mise tasks";
  };
}
