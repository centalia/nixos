{ config, lib, pkgs, ... }:

{

  home.packages = with pkgs; [ 
    swww
    hyprpanel
    hyprland-per-window-layout
    hyprland-monitor-attached
  ];

#  home.pointerCursor = {
#    gtk.enable = true;
#    # x11.enable = true;
#    package = "makise-kursor";
#    name = "makise-kursor";
#    size = 16;
#  };

  wayland.windowManager.hyprland = {
    enable = true;
    systemdIntegration = true;
    extraConfig =
    ''
      	${builtins.readFile ./hyprland.conf}
    '';
  };
}
