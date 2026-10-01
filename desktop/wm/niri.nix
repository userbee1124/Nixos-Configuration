{ config, pkgs, serpantinum, ... }:
{

  xdg.portal = {
    enable = true;
    wlr.enable = true;
    extraPortals = [
      pkgs.xdg-desktop-portal-gtk
    ];
  };

  programs.niri.enable = true;
  programs.serpantinum.enable = true;
 
  programs.thunar.enable = true;
  programs.xfconf.enable = true;
  services.tumbler.enable = true;
  services.gvfs.enable = true;

  environment.systemPackages = with pkgs; [
   serpantinum.packages.${pkgs.stdenv.hostPlatform.system}.default
   grim
   slurp
   foot
   wl-clipboard
   nwg-look
   brightnessctl
   imv
  ];


} 
