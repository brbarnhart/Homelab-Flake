{
  modulesPath,
  lib,
  pkgs,
  inputs,
  ...
} @ args:
{
  imports = [
    (modulesPath + "/installer/scan/not-detected.nix")
    (modulesPath + "/profiles/qemu-guest.nix")
    ./disk-config.nix

    inputs.nix-minecraft.nixosModules.minecraft-servers
    ./modules/ssh.nix
    ./modules/minecraft_servers/servers.nix
    ./modules/ddns/ddns.nix
  ];

  nixpkgs.overlays = [ inputs.nix-minecraft.overlay ];
  nixpkgs.config.allowUnfree = true;

  boot.loader.grub = {
    # no need to set devices, disko will add all devices that have a EF02 partition to the list already
    # devices = [ ];
    efiSupport = true;
    efiInstallAsRemovable = true;
  };

  programs.neovim = {
    enable = true;
    defaultEditor = true;
  };
  programs.htop.enable = true;

  environment.systemPackages = map lib.lowPrio [
    pkgs.curl
    pkgs.gitMinimal
    pkgs.yazi
    pkgs.cron
  ];

  system.stateVersion = "24.05";
}
