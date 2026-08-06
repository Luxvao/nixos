{ ... }:

{
  containers.sunshine = {
    autoStart = true;
    privateNetwork = false;

    bindMounts."/dev/dri/card1".isReadOnly = false;
    bindMounts."/dev/dri/renderD128".isReadOnly = false;
    bindMounts."/dev/tty4".isReadOnly = false;

    allowedDevices = [
      { node = "/dev/dri/card1"; modifier = "rw"; }
      { node = "/dev/dri/renderD128"; modifier = "rw"; }
      { node = "/dev/tty4"; modifier = "rw"; }
    ];
    
    config = { config, pkgs, ... }: {
      services.sunshine = {
        enable = true;
        autoStart = true;
        capSysAdmin = true;
        openFirewall = true;
      };

      programs.sway = {
        enable = true;
        wrapperFeatures.gtk = true;
      };

      nixpkgs.config.allowUnfree = true;
      nix.settings.experimental-features = [ "nix-command" "flakes" ];

      environment.systemPackages = [ pkgs.steam ];

      systemd.services."getty@tty4" = {
        enable = true;
        wantedBy = [ "multi-user.target" ];
      };

      users.users."sunshine" = {
        isNormalUser = true;
        extraGroups = [ "video" "render" "input" "wheel" ];
        initialPassword = "sunshine";
      };

      services.pipewire = {
        enable = true;

        alsa.enable = true;
        alsa.support32Bit = true;

        pulse.enable = true;

        jack.enable = true;
      };

      system.stateVersion = config.system.nixos.release;
    };
  };
}
