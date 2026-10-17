{config, pkgs, ...}:
{
  xdg.portal = {
    enable = true;
    wlr.enable = true;
    extraPortals = [
      pkgs.xdg-desktop-portal-gtk
    ];
  };

 programs.thunar.enable = true;
  programs.xfconf.enable = true;
  services.tumbler.enable = true;
  services.gvfs.enable = true; 
  services.xserver.windowManager.oxwm.enable = true;
environment.systemPackages = with pkgs; [
   alacritty
   xclip
   picom
   lxappearance
   feh
   brightnessctl
   flameshot
  ];
}
