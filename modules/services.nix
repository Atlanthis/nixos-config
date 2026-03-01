{ pkgs, ... }: {
  systemd.user.services.rclone-onedrive-mount = {
    Unit = {
      Description = "Mount OneDrive via rclone";
      After = [ "network-online.target" ];
    };
    Service = {
      Type = "simple";
      ExecStart = "${pkgs.rclone}/bin/rclone mount onedrive: /home/atlanthis/OneDrive --vfs-cache-mode writes --vfs-cache-max-size 10G";
      ExecStop = "/run/current-system/sw/bin/fusermount -u /home/atlanthis/OneDrive";
      Restart = "on-failure";
      RestartSec = "10s";
    };
    Install = {
      WantedBy = [ "default.target" ];
    };
  };
}
