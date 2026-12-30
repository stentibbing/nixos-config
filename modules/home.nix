{ inputs, ... }:
{
  imports = [ inputs.home-manager.nixosModules.home-manager ];

  home-manager.useGlobalPkgs = true;
  home-manager.useUserPackages = true;
  home-manager.backupFileExtension = "backup";

  home-manager.users.sten = { pkgs, ... }: {
    home.packages = with pkgs; [
      # utilities
      magic-wormhole
      ripgrep
      fd
      curl
      wget
      jq
      httpie
      # secrets
      bitwarden-cli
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
      # formattersp
      tree-sitter
      nixfmt
      prettierd
      libxml2
    ];

    imports = [
      ../home/zsh
      ../home/tmux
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

    programs.ssh = {
      enable = true;
      enableDefaultConfig = false;
      # Private hosts live outside the repo
      includes = [ "~/.ssh/config.hosts" ];
    };

    programs.bat.enable = true;
    programs.yazi.enable = true;
    programs.claude-code.enable = true;

    home.stateVersion = "26.11";
  };
}
