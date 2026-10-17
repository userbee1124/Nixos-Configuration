{config, ...}:
{
#### HostName
  networking.hostName = "fs"; 
#### NetworkManager
  networking.networkmanager.enable = true;
 
#### Avoid school net blocking websites
services.cloudflare-warp.enable = true;

services.syncthing = {
  enable = true;
  openDefaultPorts = true;
  systemService = false;
  guiAddress = "0.0.0.0:8384";
};
networking.firewall.allowedTCPPorts = [ 8384 ];
}
