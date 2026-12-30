# Linux desktop: Plasma plus GUI apps (not for WSL)
{ pkgs, ... }:

{
  networking.networkmanager.enable = true;
  users.users.sten.extraGroups = [ "networkmanager" ];

  services.printing.enable = true;
  services.pulseaudio.enable = false;
  services.libinput.enable = true;

  services.desktopManager.plasma6.enable = true;
  services.displayManager.plasma-login-manager.enable = true;

  # not using these KDE apps
  environment.plasma6.excludePackages = with pkgs.kdePackages; [
    elisa
    kate
    khelpcenter
    konsole
    discover
  ];

  # don't want KDE mail, calendar etc.
  programs.kde-pim.enable = false;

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

    # Disable the KDE splash screen shown between login and desktop
    xdg.configFile."ksplashrc".text = ''
      [KSplash]
      Engine=none
      Theme=None
    '';
  };
}
