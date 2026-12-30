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

  time.timeZone = "Europe/Tallinn";

  # English UI, Estonian formats (24h clock, EUR, decimal comma, metric, A4)
  i18n.defaultLocale = "en_US.UTF-8";
  i18n.extraLocaleSettings = {
    LC_TIME = "et_EE.UTF-8";
    LC_MONETARY = "et_EE.UTF-8";
    LC_NUMERIC = "et_EE.UTF-8";
    LC_PAPER = "et_EE.UTF-8";
    LC_MEASUREMENT = "et_EE.UTF-8";
    LC_ADDRESS = "et_EE.UTF-8";
    LC_TELEPHONE = "et_EE.UTF-8";
    LC_NAME = "et_EE.UTF-8";
    LC_COLLATE = "et_EE.UTF-8";
  };

  nixpkgs.config.allowUnfreePredicate =
    pkg:
    builtins.elem (lib.getName pkg) [
      "claude-code"
      "spotify"
    ];

  environment.systemPackages = with pkgs; [
    vim
    wget
    git
  ];

  services.openssh.enable = true;

  programs.zsh.enable = true;

  users.users.sten = {
    isNormalUser = true;
    extraGroups = [ "wheel" ];
    shell = pkgs.zsh;
  };
}
