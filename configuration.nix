# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ config, pkgs, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
    ];
  boot.kernelParams = [ 
    "usbcore.autosuspend=-1" 
    "usbcore.old_scheme_first=1"
  ];

  # Bootloader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  boot.consoleLogLevel = 3;
  
  networking.hostName = "nixos"; # Define your hostname.
  networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Enable networking
  networking.networkmanager.enable = true;

  # Set your time zone.
  time.timeZone = "Europe/Madrid";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "ru_RU.UTF-8";
    LC_IDENTIFICATION = "ru_RU.UTF-8";
    LC_MEASUREMENT = "ru_RU.UTF-8";
    LC_MONETARY = "ru_RU.UTF-8";
    LC_NAME = "ru_RU.UTF-8";
    LC_NUMERIC = "ru_RU.UTF-8";
    LC_PAPER = "ru_RU.UTF-8";
    LC_TELEPHONE = "ru_RU.UTF-8";
    LC_TIME = "ru_RU.UTF-8";
  };
  security.rtkit.enable = true;
    services.pipewire = {
      enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;
      jack.enable = true;
  };

  services.dbus.enable = true;

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.atlanthis = {
    isNormalUser = true;
    description = "atlanthis";
    extraGroups = [ "networkmanager" "wheel" ];
    packages = with pkgs; [];
  };

  nixpkgs.config.allowUnfree = true;
  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = with pkgs; [
  firefoxpwa
  libsForQt5.qt5.qtgraphicaleffects
  libsForQt5.qt5.qtquickcontrols2 # Рекомендуется для тем Sugar
  libsForQt5.qt5.qtsvg
  ];
  fonts.packages = with pkgs; [
  	fira-code
  	fira-code-symbols
  	nerd-fonts.fira-code
  ];
  programs.fuse.userAllowOther = true;
  programs.steam = {
    enable = true;
    remotePlay.openFirewall = true; # Для Steam Remote Play
    dedicatedServer.openFirewall = true; # Для Source-серверов
  };

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  # List services that you want to enable:

  # Enable the OpenSSH daemon.
  # services.openssh.enable = true;

  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "25.11"; # Did you read the comment?

 hardware.graphics = {
   enable = true;
   enable32Bit = true; # Критично для Steam
 };
 services.xserver.videoDrivers = [ "nvidia" ];

 boot.initrd.kernelModules = ["nvidia" "nvidia_modeset" "nvidia_uvm" "nvidia_drm"];
 
 hardware.nvidia = {
 	modesetting.enable = true;
 	powerManagement.enable = false;
 	powerManagement.finegrained = false;

 	open = false;

 	nvidiaSettings = true;

 	package = config.boot.kernelPackages.nvidiaPackages.stable;

 	prime = {
 		offload = {
 			enable = true;
 			enableOffloadCmd = true;
 		};
		intelBusId = "PCI:0:2:0";
		nvidiaBusId = "PCI:1:0:0"; 		
 		};
 	};
 xdg.portal = {
   enable = true;
   # Важно для Niri и Noctalia
   extraPortals = [ 
     pkgs.xdg-desktop-portal-gnome 
     pkgs.xdg-desktop-portal-wlr
   ];
   config.common.default = "*";
 };
 # 1. Оболочка Fish
     programs.fish.enable = true;
     programs.dconf.enable = true;
     users.users.atlanthis.shell = pkgs.fish;
   
     # 2. Greetd + ReGreet
     services.greetd = {
       enable = true;
       settings = {
         default_session = {
           # Используем tuigreet или regreet. Для regreet команда верна:
           command = "${pkgs.tuigreet}/bin/tuigreet --time --remember --cmd 'dbus-run-session niri'";
           user = "greeter";
         };
       };
     };
   
     # ReGreet требует включения через специальную опцию программы
   
     # 3. Клавиатура (глобально)
     # Это сработает и для консоли, и для Greetd
     services.xserver.xkb = {
       layout = "us,ru";
       options = "grp:win_space_toggle";
     };
     programs.niri.enable = true;
     programs.xwayland.enable = true;

     services.udisks2.enable = true; # Служба управления дисками
     services.gvfs.enable = true;    # Виртуальная файловая система для Thunar

     nix.gc = {
       automatic = true;
       dates = "weekly";
       options = "--delete-older-than 30d";
     };
}

