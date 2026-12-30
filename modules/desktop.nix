# Linux desktop: GUI apps and services (Plasma itself lives in plasma.nix; not for WSL)
{ pkgs, ... }:

{
  imports = [ ./plasma.nix ];

  networking.networkmanager.enable = true;
  users.users.sten.extraGroups = [ "networkmanager" ];

  services.printing.enable = true;
  services.pulseaudio.enable = false;
  services.libinput.enable = true;

  programs.firefox.enable = true;
  programs.firefox.nativeMessagingHosts.packages = [ pkgs.web-eid-app ];

  # Estonian ID card
  services.pcscd.enable = true;
  environment.systemPackages = with pkgs; [
    qdigidoc
    web-eid-app
    opensc
  ];

  home-manager.users.sten = { pkgs, ... }: {
    imports = [ ../home/alacritty ];

    home.packages = with pkgs; [
      nerd-fonts.iosevka
      wl-clipboard
      bitwarden-desktop
      vlc
      thunderbird
      spotify
      libreoffice-qt
    ];

    fonts.fontconfig.enable = true;

    # Bitwarden desktop acts as the SSH agent (enable it in the app: Settings > SSH agent)
    programs.ssh.settings."Host *".IdentityAgent = "~/.bitwarden-ssh-agent.sock";
  };
}
