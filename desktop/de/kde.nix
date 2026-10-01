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
    ark
    kate
    kwin-x11
    ktexteditor
    khelpcenter
    dolphin-plugins
    krdp
    baloo-widgets
    konsole
  ];
  environment.systemPackages = with pkgs; [
    foot
  ];
}
