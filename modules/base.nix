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

  i18n.defaultLocale = "en_US.UTF-8";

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

  programs.zsh.enable = true;

  users.users.sten = {
    isNormalUser = true;
    extraGroups = [ "wheel" ];
    shell = pkgs.zsh;
  };
}
