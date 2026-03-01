{ pkgs, ... }: {
  # Список всех твоих пользовательских приложений
  home.packages = with pkgs; [
    waybar
    foot
    micro
    remmina
    onlyoffice-desktopeditors
    rclone
    noctalia-shell
    thunar
    teams-for-linux
    telegram-desktop
    zapzap
    brave
    ncdu
    steam
    pulsemixer # Крутой консольный микшер
    pavucontrol # Графический микшер (если нужно визуально)
    pamixer # Нужен для биндов громкости
    spotify
    xwayland-satellite
    yt-dlp  # Извлекает видеопоток без рекламы
    ytfzf   # TUI-интерфейс для поиска
    git
    wl-clipboard
    xclip
    btop
    bottom
    wmenu
    grim
    slurp
    swaybg
 ];

  # Настройки Firefox
  programs.firefox = {
    enable = true;
    nativeMessagingHosts = [ pkgs.firefoxpwa ];
  };

  # Настройки видеоплеера
  programs.mpv = {
    enable = true;
    scripts = [ pkgs.mpvScripts.sponsorblock ];
  };

  # Темы оформления (GTK, QT и Курсор)
  home.pointerCursor = {
    gtk.enable = true;
    x11.enable = true;
    package = pkgs.adwaita-icon-theme;
    name = "Adwaita";
    size = 16;
  };

  gtk = {
    enable = true;
    iconTheme = {
      name = "Papirus-Dark";
      package = pkgs.papirus-icon-theme;
    };
    cursorTheme = {
      package = pkgs.adwaita-icon-theme;
      name = "Adwaita";
      };
    };

    qt = {
      enable = true;
      platformTheme.name = "gtk";
      style.name = "adwaita-dark";
    };
  }
