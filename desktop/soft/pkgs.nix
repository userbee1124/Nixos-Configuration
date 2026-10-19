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
    mpd
    mpc
    rmpc
#### Gui
    firefox    
    transmission_4-gtk
    nicotine-plus
    localsend
    obsidian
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
