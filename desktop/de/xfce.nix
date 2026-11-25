{ config, lib, pkgs, ... }:
{
environment.systemPackages = with pkgs; [
    xfce.xfce4-whiskermenu-plugin
    xfce.xfce4-xkb-plugin
    elementary-xfce-icon-theme
    gnome-themes-extra
    mousepad
];
environment.xfce.excludePackages = with pkgs.xfce; [
    xfce4-taskmanager
    parole
];
 services.xserver = {
       enable = true;
       desktopManager = {
           xterm.enable = false;
           xfce.enable = true;
	};

   };
   

}
