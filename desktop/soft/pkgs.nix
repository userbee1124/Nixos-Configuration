{pkgs, inputs,...}:
{

programs.steam.enable = true;
nixpkgs.config.allowUnfree = true;
environment.systemPackages = with pkgs; [
#### Cli    
    wget
    curl
    git
    unrar
    unzip
    cloudflare-warp
    fastfetch
    btop 
    appimage-run
    p7zip
    dust
    tree
    picom
#### Gui
    firefox-esr   
    transmission_4-gtk
    nicotine-plus
    strawberry
		#  flameshot
    vesktop
    obs-studio
    telegram-desktop
#### Mpv
    mpv
    yt-dlp
    ffmpeg
#### Games
    wineWow64Packages.stable
    winetricks
    lutris
    
   ];
#### Fonts
fonts.packages = with pkgs; [
 
  
];

}
