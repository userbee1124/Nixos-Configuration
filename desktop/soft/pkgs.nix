{pkgs, ...}:
{
nixpkgs.config.allowUnfree = true;
environment.systemPackages = with pkgs; [
#### Cli    
    wget
    curl
    git
    unrar
    unzip
    cloudflare-warp
    pfetch
    btop 
    appimage-run
    p7zip
    dust
    tree 
    mpd
    mpc
    rmpc
#### Gui
    firefox-esr    
    transmission_4-gtk
    nicotine-plus
    telegram-desktop
#### Mpv
    mpv
    yt-dlp
    ffmpeg
#### Games
    wineWow64Packages.stable
    winetricks
    lutris
    pcsx2
   ];
#### Fonts
fonts.packages = with pkgs; [
  nerd-fonts.iosevka
  
];

}
