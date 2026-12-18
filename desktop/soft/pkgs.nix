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
#### Gui
    firefox-esr 
    transmission_4-qt
    nicotine-plus
    discord
    obsidian
    telegram-desktop
    krita
    strawberry
    localsend
#### Mpv
    mpv
    yt-dlp
    ffmpeg
#### Games
    wineWow64Packages.stable
    wineWow64Packages.stagingFull
    winetricks
    gamescope
    protonup-qt
   (lutris.override {
    extraPkgs = p: with p.gst_all_1; [
      gstreamer gst-plugins-base gst-plugins-good
      gst-plugins-bad gst-plugins-ugly gst-libav
    ];
  })
   ];
#### Fonts
fonts.packages = with pkgs; [
 maple-mono.NF-unhinted

  
];

}
