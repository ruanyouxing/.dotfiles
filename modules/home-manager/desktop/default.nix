{pkgs, ...}: let
in {
  home.packages = with pkgs; [
    slurp
    grim
    mpvpaper
    awww
    wtype
    wl-clipboard
    cliphist
  ];
  services.dunst.enable = true;
  services.gammastep = {
    enable = true;
    provider = "manual";
    latitude = 12.0;
    longitude = 107.0;
  };
  xdg.configFile."hypr" = {
    source = ./hyprland;
    recursive = true;
  };
  wayland.windowManager.hyprland = {
    enable = true;
    package = null;
    portalPackage = null;
    configType = "lua";
    systemd.enable = false;
    # plugins = [];
  };
}
