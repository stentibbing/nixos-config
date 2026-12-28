{
  boot.initrd.luks.devices.cryptroot = {
    crypttabExtraOpts = [ "tpm2-device=auto" ];
    allowDiscards = true;
  };

  fileSystems."/".options = [
    "compress=zstd"
    "noatime"
  ];
  fileSystems."/home".options = [
    "compress=zstd"
    "noatime"
  ];
  fileSystems."/nix".options = [
    "compress=zstd"
    "noatime"
  ];
  fileSystems."/var/log" = {
    options = [
      "compress=zstd"
      "noatime"
    ];
    neededForBoot = true;
  };

  swapDevices = [ { device = "/swap/swapfile"; } ];
  services.btrfs.autoScrub.enable = true;
}
