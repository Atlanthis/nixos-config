{ config, pkgs, ...}:
{
  imports = [
    ./modules/core.nix
    ./modules/shell.nix
    ./modules/gui.nix
    ./modules/editors.nix
    ./modules/yazi.nix
    ./modules/services.nix
    ./modules/files.nix
    ./modules/git.nix
  ];
  home.username = "atlanthis";
  home.homeDirectory = "/home/atlanthis";
  home.stateVersion = "25.11";
  home.sessionVariables = {
    EDITOR = "vim";
    VISUAL = "vim";
  };

  programs.home-manager.enable = true;
}
