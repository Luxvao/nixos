{ ... }:

{
  users.users.bor = {
    isNormalUser = true;
    extraGroups = [ "wheel" "docker" "input" "libvirtd" "incus-admin" ];
    packages = [];
  };
}
