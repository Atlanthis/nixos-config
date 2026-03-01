{ pkgs, ... }: {
  programs.yazi = {
    enable = true;
    shellWrapperName = "y";
    settings = {
      opener = {
        edit = [
          { run = "vim \"$@\""; block = true; desc = "Edit with Vim"; }
        ];
        office = [
          { run = "${pkgs.onlyoffice-desktopeditors}/bin/onlyoffice-desktopeditors \"$@\""; orphan = true; }
        ];
      };
      open.rules = [
        { url = "*.nix"; use = "edit"; }
        { url = "*.xlsx"; use = "office"; }
        { mime = "text/*"; use = "edit"; }
        { url = "*.docx"; use = "office"; }
      ];
    }; # Вот эта точка с запятой часто теряется
  };
}
