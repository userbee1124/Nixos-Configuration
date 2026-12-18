{config, pkgs, lib, ...}:
{
   services = {
    desktopManager.plasma6.enable = true;
    displayManager.plasma-login-manager.enable = true;
  };
  environment.plasma6.excludePackages = with pkgs.kdePackages; [
    elisa
    plasma-workspace-wallpapers
    okular
    kate
    ktexteditor
    khelpcenter
    krdp
    baloo-widgets
    
  ];
  
}
