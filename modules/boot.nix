# Bare-metal boot setup (not for WSL)
{ pkgs, ... }:

{
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # Boot splash (the initrd is systemd-based by default, so the LUKS prompt shows in Plymouth)
  boot.plymouth = {
    enable = true;
    theme = "bgrt"; # firmware/OEM logo
  };
  boot.consoleLogLevel = 3;
  boot.kernelParams = [
    "quiet"
    "splash"
    "udev.log_priority=3"
    "rd.systemd.show_status=auto"
  ];
  boot.loader.timeout = 0; # hold Space at boot to show the menu

  console.keyMap = "et";
  console.packages = [ pkgs.terminus_font ];
  console.font = "ter-v32n";
  console.earlySetup = true;
}
