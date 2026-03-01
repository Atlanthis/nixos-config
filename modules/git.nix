{ pkgs, ... }: 
{
  programs.git = {
    enable = true;

    # Твои данные из прошлой версии home.nix
    userName = "Atlanthis";
    userEmail = "anp.sorokin@gmail.com";

    # Дополнительные настройки (согласно твоему конфигу)
    extraConfig = {
      init = {
        defaultBranch = "main";
      };
      safe = {
        directory = "/home/atlanthis/nixos-config";
      };
    };
  };
}
