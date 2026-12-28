{ pkgs, ... }:
{
  # provides wl-copy for the copy bindings
  home.packages = [ pkgs.wl-clipboard ];

  programs.tmux = {
    enable = true;
    terminal = "tmux-256color";
    escapeTime = 10;
    historyLimit = 50000;
    extraConfig = builtins.readFile ./tmux.conf + builtins.readFile ./theme.conf;
  };
}
