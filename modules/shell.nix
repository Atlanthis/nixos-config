{ pkgs, ... }: {
  programs.fish = {
    enable = true;
    shellAliases = {
      hms = "home-manager switch --flake .#atlanthis";
      nrs = "cd ~/nixos-config && sudo nixos-rebuild switch --flake .#nixos";
      cleanup = "sudo nix-env --profile /nix/var/nix/profiles/system --delete-generations +10 && nix-env --delete-generations +10 && sudo nix-collect-garbage -d";
      upd = "cd ~/nixos-config && nix flake update && git add . && sudo nixos-rebuild switch --flake .#nixos";   
      conf = "vim ~/nixos-config/configuration.nix";
      hconf = "vim ~/nixos-config/home.nix";
      gitsync = "cd ~/nixos-config && git add . && git commit -m \"Update: $(date '+%Y-%m-%d %H:%M:%S')\" && git push origin main";
      gitup = "nix flake update && git add flake.lock && git commit -m 'Update flake.lock' && git push origin main";
 # ... остальные твои алиасы
    };
  };

  programs.fastfetch = {
    enable = true;
    settings = {
      logo = {
        source = "nixos";
        padding = {
          right = 4;
        };
      };
      display = {
        size = {
          binaryPrefix = "jedec";
        };
        color = "magenta";
      };
      modules = [
        "title"
        "separator"
        {
          type = "os";
          key = " OS";
        }
        {
          type = "kernel";
          key = " Kernel";
        }
        {
          type = "packages";
          key = "󰏖 PKGs";
        }
        {
          type = "shell";
          key = " Shell";
        }
        {
          type = "wm";
          key = " WM";
        }
        {
          type = "terminal";
          key = " Term";
        }
        {
          type = "cpu";
          key = " CPU";
        }
        {
          type = "gpu";
          key = "󰢮 GPU";
        }
        {
          type = "memory";
          key = "󰍛 RAM";
        }
        "break"
        "colors"
      ];
    };
  };
}
