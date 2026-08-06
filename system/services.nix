{ pkgs, config, ... }:

{
  services.greetd = {
    enable = true;
    settings = {
      default_session = {
        command = "${pkgs.tuigreet}/bin/tuigreet --sessions ${config.services.displayManager.sessionData.desktops}/share/wayland-sessions --remember-session";
        user = "greeter";
      };
    };
  };

  services.udev.packages = with pkgs; [ via ];

  services.gnome.gnome-keyring.enable = true;
  
  services.blueman.enable = true;

  services.printing.enable = true;

  services.flatpak.enable = true;

  services.pipewire = {
    enable = true;
    pulse.enable = true;
  };

  # Disable getty@tty4 to give it to sunshine
  systemd.tmpfiles.rules = [
    "L+ /run/systemd/system/getty@tty4.service - - - - /dev/null"
    "L+ /run/systemd/system/autovt@tty4.service - - - - /dev/null"
  ];

  # Sidestore
  services.usbmuxd.enable = true;

  # Tailscale
  services.tailscale.enable = true;
  systemd.services.tailscaled.environment = { TS_DEBUG_FIREWALL_MODE = "nftables"; };

  # SSH
  services.openssh = {
    enable = true;
    openFirewall = true;

    settings = {
      PasswordAuthentication = true;
      PermitRootLogin = "no";
    };
  };
}
