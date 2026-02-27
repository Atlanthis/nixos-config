{ config, pkgs, ...}:
{
	home.username = "atlanthis";
	home.homeDirectory = "/home/atlanthis";
	home.stateVersion = "25.11";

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
		fastfetch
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
	];

	xdg.configFile."niri".source = config.lib.file.mkOutOfStoreSymlink "/home/atlanthis/dotfiles/niri";
	xdg.configFile."foot".source = config.lib.file.mkOutOfStoreSymlink "/home/atlanthis/dotfiles/foot";
	xdg.configFile."waybar".source = config.lib.file.mkOutOfStoreSymlink "/home/atlanthis/dotfiles/waybar";

	home.file.".config/rclone/rclone.conf".source = config.lib.file.mkOutOfStoreSymlink "/home/atlanthis/dotfiles/config/rclone/rclone.conf";

	programs.home-manager.enable = true;
	systemd.user.services.rclone-onedrive-mount = {
	    Unit = {
	      Description = "Mount OneDrive via rclone";
	      After = [ "network-online.target" ];
	    };
	    Service = {
	      Type = "simple";
	      # --vfs-cache-mode writes нужен, чтобы файлы можно было открывать и редактировать напрямую
	      ExecStart = "${pkgs.rclone}/bin/rclone mount onedrive: /home/atlanthis/OneDrive --vfs-cache-mode writes --vfs-cache-max-size 10G";
	      ExecStop = "/run/current-system/sw/bin/fusermount -u /home/atlanthis/OneDrive";
	      Restart = "on-failure";
	      RestartSec = "10s";
	    };
	    Install = {
	      WantedBy = [ "default.target" ];
	    };
	  };
	programs.fish = {
	    enable = true;
	    shellAliases = {
	      # Твой новый алиас для быстрой сборки
		  hms = "home-manager switch --flake .#atlanthis";
	      nrs = "cd ~/nixos-config && sudo nixos-rebuild switch --flake .#nixos";
	      cleanup = "sudo nix-env --profile /nix/var/nix/profiles/system --delete-generations +10 && nix-env --delete-generations +10 && sudo nix-collect-garbage -d";
	      # Можно добавить еще пару полезных для удобства
	      conf = "micro ~/nixos-config/configuration.nix";
	      hconf = "micro ~/nixos-config/home.nix";
	      gitsync = "cd ~/nixos-config && git add . && git commit -m \"Update: $(date '+%Y-%m-%d %H:%M:%S')\" && git push origin main";
	      # Отдельная команда для обновления системы (когда есть время подождать закачку)
	      gitup = "nix flake update && git add flake.lock && git commit -m 'Update flake.lock' && git push origin main";
	    };
	  };
	programs.firefox = {
	  enable = true;
	  # Пакет из нестабильного канала, как требует инструкция
	  package = pkgs.firefox; 
	  nativeMessagingHosts = [
	    pkgs.firefoxpwa
	  ];
	};
	gtk = {
	  enable = true;
	  iconTheme = {
	    name = "Papirus-Dark"; # Или любая другая установленная тема
	    package = pkgs.papirus-icon-theme;
	  };
	};
	
	# Для Qt-приложений (чтобы они не игнорировали тему)
	qt = {
	  enable = true;
	  platformTheme.name = "gtk";
	  style.name = "adwaita-dark";
	};
	programs.mpv = {
	  enable = true;
	  scripts = [ pkgs.mpvScripts.sponsorblock ]; # Автоматически пропускает интеграции внутри видео
	};
	programs.git = {
	  enable = true;
	  userName = "Atlanthis";
	  userEmail = "anp.sorokin@gmail.com";
	  extraConfig = {
	    init.defaultBranch = "main";
	    safe.directory = "/home/atlanthis/nixos-config"; # Чтобы избежать проблем с правами в NixOS
	  };
	};
}
