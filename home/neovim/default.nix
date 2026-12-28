{
  config,
  lib,
  pkgs,
  ...
}:
{
  home.packages = with pkgs; [
    neovim
  ];

  # Lua files are managed by Nix (read-only). The folder itself stays
  # writable so vim.pack can update its lockfile.
  xdg.configFile."nvim/init.lua".source = ./config/init.lua;
  xdg.configFile."nvim/lua".source = ./config/lua;

  # copy the plugin lockfile once, without overwriting later updates
  home.activation.nvimPackLock = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    if [ ! -e "${config.xdg.configHome}/nvim/nvim-pack-lock.json" ]; then
      run install -Dm644 ${./config/nvim-pack-lock.json} "${config.xdg.configHome}/nvim/nvim-pack-lock.json"
    fi
  '';
}
