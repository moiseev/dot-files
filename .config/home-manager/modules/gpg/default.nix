{ pkgs, ... }:

{
  home.packages = [ pkgs.yubikey-manager ];

  programs.gpg.enable = true;

  services.gpg-agent = {
    enable = true;
    pinentry.package = pkgs.pinentry_mac;
  };
}
