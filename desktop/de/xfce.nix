{ config, lib, pkgs, ... }:
{
environment.systemPackages = with pkgs; [
    xfce.xfce4-whiskermenu-plugin
    elementary-xfce-icon-theme
    gnome-themes-extra
    alacritty
];
environment.xfce.excludePackages = with pkgs.xfce; [
    mousepad
    xfce4-taskmanager
    xfce4-terminal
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
