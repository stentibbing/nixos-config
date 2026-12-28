{
  lib,
  pkgs,
  ...
}:

{
  imports = [
    ./home.nix
  ];

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.networkmanager.enable = true;

  time.timeZone = "Europe/Tallinn";

  i18n.defaultLocale = "en_US.UTF-8";

  console.keyMap = "et";
  console.packages = [ pkgs.terminus_font ];
  console.font = "ter-v32n";
  console.earlySetup = true;

  services.printing.enable = true;
  services.pulseaudio.enable = false;
  services.libinput.enable = true;

  services.desktopManager.plasma6.enable = true;
  services.displayManager.plasma-login-manager.enable = true;

  nixpkgs.config.allowUnfreePredicate =
    pkg:
    builtins.elem (lib.getName pkg) [
      "claude-code"
    ];

  environment.systemPackages = with pkgs; [
    vim
    wget
    git # flakes need git to read the config repo
  ];

  services.openssh.enable = true;

  programs.firefox.enable = true;
  programs.zsh.enable = true;

  users.users.sten = {
    isNormalUser = true;
    extraGroups = [
      "wheel"
      "networkmanager"
    ];
    shell = pkgs.zsh;
  };
}
