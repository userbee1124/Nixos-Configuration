{ config, pkgs, inputs, ... }:
{

  xdg.portal = {
    enable = true;
    wlr.enable = true;
    extraPortals = [
      pkgs.xdg-desktop-portal-gtk
    ];
  };
  services.gnome.gnome-keyring.enable = true;
  programs.thunar.enable = true;
  programs.xfconf.enable = true;
  services.tumbler.enable = true;
  services.gvfs.enable = true;  
 
  programs.sway = {
    enable = true;
    wrapperFeatures.gtk = true;
  };

  environment.systemPackages = with pkgs; [
   grim
   slurp
   foot
   wl-clipboard
   nwg-look
   brightnessctl
   imv
   waybar
   swaybg
   wmenu  
  ];


} 
