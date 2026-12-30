# KDE Plasma desktop: system services, app exclusions and user settings
{ pkgs, inputs, ... }:

{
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

  home-manager.sharedModules = [ inputs.plasma-manager.homeModules.plasma-manager ];

  home-manager.users.sten = {
    # Dark mode (Breeze Dark look-and-feel: colors, Plasma theme, icons)
    programs.plasma = {
      enable = true;
      workspace.lookAndFeel = "org.kde.breezedark.desktop";

      # Bottom panel, same layout as the Plasma default plus our pinned apps
      panels = [
        {
          location = "bottom";
          height = 44;
          widgets = [
            "org.kde.plasma.kickoff"
            "org.kde.plasma.pager"
            {
              iconTasks.launchers = [
                "preferred://filemanager"
                "preferred://browser"
                "applications:thunderbird.desktop"
                "applications:Alacritty.desktop"
                "applications:spotify.desktop"
              ];
            }
            "org.kde.plasma.marginsseparator"
            {
              systemTray.items = {
                # Always show display configuration in the tray bar (not the popup)
                shown = [ "org.kde.kscreen" ];
                # Tray entries currently enabled on this desktop
                extra = [
                  "org.kde.plasma.cameraindicator"
                  "org.kde.plasma.clipboard"
                  "org.kde.plasma.devicenotifier"
                  "org.kde.plasma.manage-inputmethod"
                  "org.kde.plasma.mediacontroller"
                  "org.kde.plasma.notifications"
                  "org.kde.kscreen"
                  "org.kde.plasma.battery"
                  "org.kde.plasma.brightness"
                  "org.kde.plasma.dwellclicker"
                  "org.kde.plasma.keyboardindicator"
                  "org.kde.plasma.keyboardlayout"
                  "org.kde.plasma.networkmanagement"
                  "org.kde.plasma.printmanager"
                  "org.kde.plasma.volume"
                  "org.kde.plasma.weather"
                  "org.kde.plasma.bluetooth"
                ];
              };
            }
            "org.kde.plasma.digitalclock"
            "org.kde.plasma.showdesktop"
          ];
        }
      ];
    };

    # Pin Plasma's Region & Language formats (GUI changes won't persist)
    xdg.configFile."plasma-localerc".text = ''
      [Formats]
      LANG=en_US.UTF-8
      LC_TIME=et_EE.UTF-8
      LC_MONETARY=et_EE.UTF-8
      LC_NUMERIC=et_EE.UTF-8
      LC_MEASUREMENT=et_EE.UTF-8
      LC_PAPER=et_EE.UTF-8
    '';

    # Disable the KDE splash screen shown between login and desktop
    xdg.configFile."ksplashrc".text = ''
      [KSplash]
      Engine=none
      Theme=None
    '';
  };
}
