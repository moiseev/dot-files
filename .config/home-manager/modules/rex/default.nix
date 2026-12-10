{
  config,
  lib,
  pkgs,
  ...
}:

{
  # Rex is installed outside nix; this only manages config.
  home.file.".config/rex/init.lua".source = ./files/init.lua;
}
