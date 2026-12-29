{ inputs, ... }:
{
  imports = [ inputs.home-manager.nixosModules.home-manager ];

  home-manager.useGlobalPkgs = true;
  home-manager.useUserPackages = true;
  home-manager.backupFileExtension = "backup";

  home-manager.users.sten = { pkgs, ... }: {
    home.packages = with pkgs; [
      # fonts
      nerd-fonts.iosevka
      # cli utilities
      magic-wormhole
      ripgrep
      fd
      tree-sitter
      curl
      wget
      wl-clipboard
      # secrets
      bitwarden-cli
      bitwarden-desktop
      # media
      vlc
      # mail
      thunderbird
      # compilers
      gcc
      go
      #language servers
      bash-language-server
      clang-tools
      gopls
      lua-language-server
      svelte-language-server
      vscode-langservers-extracted
      typescript-language-server
      lemminx
      nixd
      # formatters
      nixfmt
      prettierd
      libxml2
    ];

    imports = [
      ../home/zsh
      ../home/tmux
      ../home/alacritty
      ../home/neovim
    ];

    programs.starship = {
      enable = true;
      enableZshIntegration = true;
    };

    programs.zoxide = {
      enable = true;
      enableZshIntegration = true;
    };

    programs.npm = {
      enable = true;
      package = pkgs.nodejs_22;
    };

    programs.git = {
      enable = true;
      settings.user = {
        name = "Sten Tibbing";
        email = "sten.tibbing@gmail.com";
      };
    };

    # Bitwarden desktop acts as the SSH agent (enable it in the app: Settings > SSH agent)
    programs.ssh = {
      enable = true;
      enableDefaultConfig = false;
      # Private hosts live outside the repo (restored from a Bitwarden secure note)
      includes = [ "~/.ssh/config.hosts" ];
      settings."Host *".IdentityAgent = "~/.bitwarden-ssh-agent.sock";
    };

    programs.bat.enable = true;
    programs.yazi.enable = true;
    programs.claude-code.enable = true;

    fonts.fontconfig.enable = true;

    # Disable the KDE splash screen shown between login and desktop
    xdg.configFile."ksplashrc".text = ''
      [KSplash]
      Engine=none
      Theme=None
    '';

    home.stateVersion = "26.11";
  };
}
