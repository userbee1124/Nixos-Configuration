{ ... }:
{
	imports = [
		./hardware-configuration.nix
		./hardware/laptop.nix
		./hardware/boot.nix
		./modules/net.nix
		./modules/user.nix
		./modules/conf.nix
		./desktop/soft/pkgs.nix
		./desktop/soft/pipewire.nix
		./desktop/soft/nixvim.nix
		./desktop/wm/mango.nix
		./modules/virt.nix
		./modules/login.nix
	];
       
	system.stateVersion = "26.05";
}
