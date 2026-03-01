{ config, ... }: {
  xdg.configFile = {
    "niri".source = config.lib.file.mkOutOfStoreSymlink "/home/atlanthis/dotfiles/niri";
    "foot".source = config.lib.file.mkOutOfStoreSymlink "/home/atlanthis/dotfiles/foot";
    "waybar".source = config.lib.file.mkOutOfStoreSymlink "/home/atlanthis/dotfiles/waybar";
  };
  home.file.".config/rclone/rclone.conf".source = config.lib.file.mkOutOfStoreSymlink "/home/atlanthis/dotfiles/config/rclone/rclone.conf";
}
