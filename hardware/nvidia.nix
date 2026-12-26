{ config, pkgs, ... }:

{
  nixpkgs.config.allowUnfree = true;

  # ── Драйвер ──
  hardware.graphics = {
    enable = true;
    enable32Bit = true; # для Steam и 32-битных игр
  };

  services.xserver.videoDrivers = [ "nvidia" ]; # нужно и для Wayland

  hardware.nvidia = {
    open = false; 
    modesetting.enable = true;
    powerManagement.enable = true; # чтобы не ломалась картинка после сна
    nvidiaSettings = true;
  };

 
  environment.sessionVariables = {
    LIBVA_DRIVER_NAME = "nvidia";
    __GLX_VENDOR_LIBRARY_NAME = "nvidia";
    NIXOS_OZONE_WL = "1"; 
  };

    # ── Локальный ИИ ──
  # Бинарный кэш CUDA, чтобы поменьше компилировать
  nix.settings = {
    substituters = [ "https://cache.nixos-cuda.org" ];
    trusted-public-keys = [
      "cache.nixos-cuda.org:74DUi4Ye579gUqzH4ziL9IyiJBlDpMRn9MBN8oNan9M="
    ];
  };

  services.ollama = {
    enable = true;
    package = pkgs.ollama-cuda;
  };

  environment.systemPackages = with pkgs; [
    nvtopPackages.nvidia # мониторинг GPU и VRAM
  ];
}
