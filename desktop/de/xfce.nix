{ config, lib, pkgs, ... }:
{
environment.systemPackages = with pkgs; [
    xfce.xfce4-whiskermenu-plugin
    elementary-xfce-icon-theme
    gnome-themes-extra
    
];
environment.xfce.excludePackages = with pkgs.xfce; [
    mousepad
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
  services.displayManager.sddm.enable = true;

}
