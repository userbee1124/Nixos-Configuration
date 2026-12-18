{ pkgs, ... }:
{
  programs.mango.enable = true;

  programs.noctalia = {
    enable = true;
    recommendedServices.enable = true; # NetworkManager, Bluetooth, UPower, power-profiles
  };

  programs.thunar.enable = true;
  programs.xfconf.enable = true;
  services.tumbler.enable = true;
  services.gvfs.enable = true;
  programs.dconf.enable = true;

  xdg.portal = {
  enable = true;
  wlr.enable = true;
  config.common.default = "wlr";
};
xdg.portal.wlr.settings.screencast = {
  chooser_type = "none";
  output_name = "eDP-1"; 
};	
  environment.systemPackages = with pkgs; [
    grim
    slurp
    foot
    wl-clipboard
    nwg-look
    brightnessctl
    imv
    pywalfox-native
    papirus-icon-theme
  ];
}
