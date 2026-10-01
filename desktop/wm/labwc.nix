{ config, pkgs, inputs, ... }:

{
  programs.labwc.enable = true;
  programs.thunar.enable = true;
  programs.xfconf.enable = true;
  services.tumbler.enable = true;
  services.gvfs.enable = true;  
  programs.xwayland.enable = true;
  programs.noctalia = {
		enable = true;

		recommendedServices.enable = true;

		systemd.enable = true;
		};
  environment.systemPackages = with pkgs; [
    labwc
    wl-clipboard
    foot
    grim
    slurp
    nwg-look
    brightnessctl
    imv
    pywalfox-native
  ];

  xdg.portal = {
    enable = true;

    extraPortals = with pkgs; [
      xdg-desktop-portal-wlr
      xdg-desktop-portal-gtk
    ];

    config = {
      common = {
        default = [
          "wlr"
          "gtk"
        ];
      };
    };
  };


  environment.variables = {
    XDG_CURRENT_DESKTOP = "labwc:wlroots";
    XDG_SESSION_TYPE = "wayland";

    MOZ_ENABLE_WAYLAND = "1";
    NIXOS_OZONE_WL = "1";

    QT_QPA_PLATFORM = "wayland";
    SDL_VIDEODRIVER = "wayland";
  };
}
