{ ... }:
{
  imports = [
    ./hardware-configuration.nix
    ./disk.nix
    ../../modules/boot.nix
    ../../modules/desktop.nix
    ../../modules/secureboot.nix
  ];

  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
  };

  # DO NOT CHANGE: release this machine was first installed with
  system.stateVersion = "26.11";
}
