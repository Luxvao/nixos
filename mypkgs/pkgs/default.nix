{ pkgs }:

{
  sway-ugpu-session = pkgs.callPackage ./sway-ugpu-session/default.nix {};
  swaybar-script = pkgs.callPackage ./swaybar-script/default.nix {};
  nm-cli = pkgs.callPackage ./nm-cli/default.nix {};
  nord-nixos-wallpaper = pkgs.callPackage ./nord-nixos-wallpaper/default.nix {};
}
