{ pkgs, ... }:
{
  home.packages = [ pkgs.nerd-fonts.iosevka ];
  fonts.fontconfig.enable = true;

  programs.alacritty = {
    enable = true;
    settings = {
      window = {
        padding = { x = 10; y = 10; };
        dynamic_padding = true;
      };

      font.normal.family = "Iosevka Nerd Font";

      keyboard.bindings = [
        {
          key = "Return";
          mods = "Shift";
          # sends Escape then Enter
          chars = "\\u001B\\u000D";
        }
      ];

      colors = {
        primary = { background = "#1a1b26"; foreground = "#c0caf5"; };
        normal = {
          black = "#15161e";  red = "#f7768e";     green = "#9ece6a";
          yellow = "#e0af68"; blue = "#7aa2f7";    magenta = "#bb9af7";
          cyan = "#7dcfff";   white = "#a9b1d6";
        };
        bright = {
          black = "#414868";  red = "#ff899d";     green = "#9fe044";
          yellow = "#faba4a"; blue = "#8db0ff";    magenta = "#c7a9ff";
          cyan = "#a4daff";   white = "#c0caf5";
        };
      };
    };
  };
}
