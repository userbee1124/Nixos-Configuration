{pkgs, inputs,...}:
{

programs.steam.enable = true;
nixpkgs.config.allowUnfree = true;
services.flatpak.enable = true;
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
    woomer
    mpd
    mpc
    rmpc
#### Gui
    firefox-esr   
    transmission_4-gtk
    nicotine-plus
		#  flameshot
    discord
    obsidian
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
 maple-mono.NF-unhinted

  
];

}
