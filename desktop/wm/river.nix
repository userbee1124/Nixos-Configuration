
{ pkgs, ... }:
{
  programs.river-classic.enable = true;

  programs.noctalia = {
    enable = true;
    recommendedServices.enable = true;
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
    extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
  };

  xdg.portal.wlr.settings.screencast = {
    chooser_type = "none";
    output_name = "eDP-1";
  };

  security.polkit.enable = true;

  environment.systemPackages = with pkgs; [
    grim
    slurp
    foot
    wl-clipboard
    nwg-look
    brightnessctl
    imv
    pywalfox-native
    
  ];
}

