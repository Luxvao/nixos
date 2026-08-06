{ pkgs, ... }:

{
  programs.sway = {
    enable = true;
    package = pkgs.swayfx;    
  };
  
  programs.appimage = {
    enable = true;
    binfmt = true;
  };

  programs.steam = {
    enable = true;
    remotePlay.openFirewall = true;
    dedicatedServer.openFirewall = true;
    localNetworkGameTransfers.openFirewall = true;
  };

  programs.nix-ld.enable = true;

  programs.virt-manager.enable = true;
  
  environment.systemPackages = with pkgs; [
    vim
    wget
    grim
    slurp
    wl-clipboard
    via

    # Podman
    dive
    podman-tui
    podman-compose
  ];
}
