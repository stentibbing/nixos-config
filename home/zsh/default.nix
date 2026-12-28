{ config, ... }:
{
  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    autocd = true;
    defaultKeymap = "viins"; # bindkey -v

    history = {
      path = "${config.home.homeDirectory}/.local/.histfile";
      size = 20000;
      save = 20000;
    };

    shellAliases = {
      ls = "ls --color=auto";
      l = "ls -la --color=auto";
      grep = "grep --color=auto";
      vi = "nvim";
      y = "yazi";
      ai = "claude";
      rebuild = "sudo nixos-rebuild switch --flake ~/nixos-config";
      check = "nix flake check ~/nixos-config";
    };

    initContent = ''
      unsetopt beep
    '';
  };

  home.sessionPath = [
    "$HOME/.local/bin"
    "$HOME/go/bin"
    "$HOME/.cargo/bin"
    "$HOME/.config/composer/vendor/bin"
  ];

  home.sessionVariables = {
    EDITOR = "nvim";
    PHP_CS_FIXER_IGNORE_ENV = "1";
    SSH_AUTH_SOCK = "$HOME/.bitwarden-ssh-agent.sock";
  };
}
