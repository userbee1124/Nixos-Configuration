{ config, lib, pkgs, ... }:
{
environment.systemPackages = with pkgs; [
    xfce.xfce4-whiskermenu-plugin
    elementary-xfce-icon-theme
    gnome-themes-extra
    alacritty
    flameshot
];
environment.xfce.excludePackages = with pkgs.xfce; [
    mousepad
    xfce4-terminal 
    xfce4-taskmanager
    xfce4-screenshooter
    xfce4-notifyd
    parole
];
 services.xserver = {
       enable = true;
       desktopManager = {
           xterm.enable = false;
           xfce.enable = true;
	};

   };
  services.displayManager.sddm.enable = true;

}
