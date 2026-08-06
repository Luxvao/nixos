{ config, ... }:

{
  networking.hostName = "nixos";
  networking.networkmanager.enable = true;

  # Incus/tailscale stuff
  networking.nftables.enable = true;
  networking.firewall.trustedInterfaces = [ "incusbr0" "virbr0" config.services.tailscale.interfaceName ];

  networking.firewall.allowedTCPPorts = [ 8000 ];
  networking.firewall.allowedUDPPorts = [ config.services.tailscale.port ];
}
