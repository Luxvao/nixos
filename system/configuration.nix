{ ... }:

{
  imports =
    [
      ./hardware-configuration.nix
      ./startup.nix
      ./graphics.nix
      ./security.nix
      ./network.nix
      ./bluetooth.nix
      ./locale.nix
      ./users.nix
      ./virtualisation.nix
      ./programs.nix
      ./services.nix
      ./nixconf.nix
      ./keyboard.nix
      ./libinput.nix
      # ./containers/sunshine.nix
    ];
}

