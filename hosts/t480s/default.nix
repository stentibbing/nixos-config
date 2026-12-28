{ ... }:
{
  imports = [
    ./hardware-configuration.nix
    ./disk.nix
    ../../modules/secureboot.nix
  ];

  # DO NOT CHANGE: release this machine was first installed with
  system.stateVersion = "26.11";
}
